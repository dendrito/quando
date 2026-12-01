package com.gdelataillade.alarm.services

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.media.MediaPlayer
import android.media.RingtoneManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import com.gdelataillade.alarm.models.VolumeFadeStep
import java.util.concurrent.ConcurrentHashMap
import java.util.Timer
import java.util.TimerTask
import io.flutter.Log
import kotlin.time.Duration
import kotlin.time.Duration.Companion.milliseconds

class AudioService(private val context: Context) {
    companion object {
        private const val TAG = "AudioService"
        private const val STREAM_TIMEOUT_MS = 12_000L
    }

    private val mediaPlayers = ConcurrentHashMap<Int, MediaPlayer>()
    private val mutedPlayers = ConcurrentHashMap.newKeySet<MediaPlayer>()
    private val timers = ConcurrentHashMap<Int, Timer>()
    private val onAudioCompleteListeners = ConcurrentHashMap<Int, () -> Unit>()

    // Quando: online radio. Streams still connecting count as ringing, and
    // fall back to the phone's alarm sound if they don't start in time.
    private val connecting = ConcurrentHashMap.newKeySet<Int>()
    private val mainHandler = Handler(Looper.getMainLooper())

    fun setOnAudioCompleteListener(id: Int, listener: () -> Unit) {
        onAudioCompleteListeners[id] = listener
    }

    fun muteBackup(id: Int, muted: Boolean): Boolean {
        val player = mediaPlayers[id] ?: return false
        return runCatching {
            synchronized(player) {
                if (muted) mutedPlayers.add(player) else mutedPlayers.remove(player)
                timers.remove(id)?.cancel()
                val volume = if (muted) 0f else 1f
                player.setVolume(volume, volume)
            }
            true
        }.getOrDefault(false)
    }

    fun getPlayingMediaPlayersIds(): List<Int> {
        // isPlaying throws on a released player.
        return mediaPlayers.filter { (id, mediaPlayer) ->
            connecting.contains(id) || runCatching { mediaPlayer.isPlaying }.getOrDefault(false)
        }.keys.toList()
    }

    fun playAudio(
        id: Int,
        filePath: String?,
        loopAudio: Boolean,
        fadeDuration: Duration?,
        fadeSteps: List<VolumeFadeStep>,
        preferConnectedAudioDevice: Boolean
    ) {
        releaseMediaPlayer(id) // Stop and release any existing MediaPlayer and Timer for this ID

        if (filePath != null && (filePath.startsWith("http://") || filePath.startsWith("https://"))) {
            playStream(id, filePath, fadeDuration, fadeSteps, preferConnectedAudioDevice)
            return
        }

        val mediaPlayer = MediaPlayer()
        try {
            if (filePath == null) {
                // Use the device's default alarm sound
                val defaultAlarmUri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM)
                    ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION)
                    ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_RINGTONE)
                    ?: throw IllegalStateException("No default alarm sound available on this device")

                mediaPlayer.setDataSource(context, defaultAlarmUri)
                Log.d(TAG, "Using device default alarm sound: $defaultAlarmUri")
            } else {
                val baseAppFlutterPath = context.filesDir.parent?.plus("/app_flutter/")
                val adjustedFilePath = when {
                    filePath.startsWith("assets/") -> "flutter_assets/$filePath"
                    !filePath.startsWith("/") -> baseAppFlutterPath + filePath
                    else -> filePath
                }

                if (adjustedFilePath.startsWith("flutter_assets/")) {
                    // It's an asset file. Close the descriptor once the data
                    // source is set to avoid leaking a file descriptor per ring.
                    context.assets.openFd(adjustedFilePath).use { descriptor ->
                        mediaPlayer.setDataSource(
                            descriptor.fileDescriptor,
                            descriptor.startOffset,
                            descriptor.length
                        )
                    }
                } else {
                    // Handle local files and adjusted paths
                    mediaPlayer.setDataSource(adjustedFilePath)
                }
            }

            applyAttributes(mediaPlayer, preferConnectedAudioDevice, AudioAttributes.CONTENT_TYPE_SONIFICATION)

            mediaPlayer.prepare()
            mediaPlayer.isLooping = loopAudio
            mediaPlayer.start()

            mediaPlayer.setOnCompletionListener {
                if (!loopAudio) {
                    onAudioCompleteListeners[id]?.invoke()
                }
            }

            mediaPlayers[id] = mediaPlayer

            if (fadeSteps.isNotEmpty()) {
                val timer = Timer(true)
                timers[id] = timer
                startStaircaseFadeIn(mediaPlayer, fadeSteps, timer)
            } else if (fadeDuration != null) {
                val timer = Timer(true)
                timers[id] = timer
                startFadeIn(mediaPlayer, fadeDuration, timer)
            }
        } catch (e: Exception) {
            // Never leak the MediaPlayer when setup fails.
            mediaPlayers.remove(id)
            runCatching { mediaPlayer.release() }
            Log.e(TAG, "Error playing audio for alarm $id", e)
        }
    }

    /**
     * Quando: alarms always use the alarm stream, so they ring with the phone on
     * mute. [preferConnectedAudioDevice] only picks where: true sends the sound to a
     * connected Bluetooth device alone (the phone itself when none is connected);
     * false leaves the system's own alarm routing, the phone speaker and any
     * connected device together.
     */
    private fun applyAttributes(
        mediaPlayer: MediaPlayer,
        preferConnectedAudioDevice: Boolean,
        contentType: Int = AudioAttributes.CONTENT_TYPE_MUSIC
    ) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
            mediaPlayer.setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_ALARM)
                    .setContentType(contentType)
                    .build()
            )
        } else {
            @Suppress("DEPRECATION")
            mediaPlayer.setAudioStreamType(AudioManager.STREAM_ALARM)
        }
        if (preferConnectedAudioDevice && Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            connectedBluetooth()?.let { runCatching { mediaPlayer.setPreferredDevice(it) } }
        }
    }

    /** A Bluetooth audio device that is connected right now, if any. */
    private fun connectedBluetooth(): AudioDeviceInfo? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return null
        val manager = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
        return runCatching {
            manager.getDevices(AudioManager.GET_DEVICES_OUTPUTS).firstOrNull { isBluetooth(it.type) }
        }.getOrNull()
    }

    private fun isBluetooth(type: Int): Boolean =
        type == AudioDeviceInfo.TYPE_BLUETOOTH_A2DP ||
            type == AudioDeviceInfo.TYPE_BLUETOOTH_SCO ||
            type == AudioDeviceInfo.TYPE_HEARING_AID ||
            (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
                (type == AudioDeviceInfo.TYPE_BLE_HEADSET || type == AudioDeviceInfo.TYPE_BLE_SPEAKER))

    /**
     * Quando: plays an online radio stream. If it hasn't started after
     * [STREAM_TIMEOUT_MS], or fails or ends at any point, the phone's own
     * alarm sound takes over, so an alarm always rings.
     */
    private fun playStream(
        id: Int,
        url: String,
        fadeDuration: Duration?,
        fadeSteps: List<VolumeFadeStep>,
        preferConnectedAudioDevice: Boolean
    ) {
        val mediaPlayer = MediaPlayer()
        mediaPlayers[id] = mediaPlayer
        connecting.add(id)

        fun fallBack(why: String) {
            mainHandler.post {
                if (mediaPlayers[id] !== mediaPlayer) return@post
                Log.w(TAG, "Radio for alarm $id: $why. Using the alarm sound.")
                connecting.remove(id)
                playAudio(id, null, true, fadeDuration, fadeSteps, preferConnectedAudioDevice)
            }
        }

        try {
            applyAttributes(mediaPlayer, preferConnectedAudioDevice)
            mediaPlayer.setWakeMode(context, PowerManager.PARTIAL_WAKE_LOCK)
            mediaPlayer.setDataSource(url)
            mediaPlayer.setOnPreparedListener {
                if (mediaPlayers[id] !== mediaPlayer) return@setOnPreparedListener
                connecting.remove(id)
                it.start()
                if (fadeSteps.isNotEmpty()) {
                    val timer = Timer(true)
                    timers[id] = timer
                    startStaircaseFadeIn(it, fadeSteps, timer)
                } else if (fadeDuration != null) {
                    val timer = Timer(true)
                    timers[id] = timer
                    startFadeIn(it, fadeDuration, timer)
                }
            }
            mediaPlayer.setOnErrorListener { _, what, extra ->
                fallBack("error $what/$extra")
                true
            }
            mediaPlayer.setOnCompletionListener { fallBack("stream ended") }
            mediaPlayer.prepareAsync()
            mainHandler.postDelayed({
                if (connecting.contains(id)) fallBack("no answer in time")
            }, STREAM_TIMEOUT_MS)
        } catch (e: Exception) {
            Log.e(TAG, "Radio for alarm $id failed to start", e)
            fallBack("could not start")
        }
    }

    fun stopAudio(id: Int) {
        onAudioCompleteListeners.remove(id)
        releaseMediaPlayer(id)
    }

    // Releases the MediaPlayer and Timer for this ID without touching the
    // completion listener, so playAudio can clean up a previous player after
    // the listener for the new ring has already been registered.
    private fun releaseMediaPlayer(id: Int) {
        connecting.remove(id)
        timers[id]?.cancel()
        timers.remove(id)

        mediaPlayers[id]?.apply {
            mutedPlayers.remove(this)
            if (isPlaying) {
                stop()
            }
            reset()
            release()
        }
        mediaPlayers.remove(id)
    }

    private fun startFadeIn(mediaPlayer: MediaPlayer, duration: Duration, timer: Timer) {
        val maxVolume = 1.0f
        val fadeDuration = duration.inWholeMilliseconds
        val fadeInterval = 100L
        // Clamp to at least one step so fades shorter than the interval
        // don't divide by zero.
        val numberOfSteps = (fadeDuration / fadeInterval).coerceAtLeast(1L)
        val deltaVolume = maxVolume / numberOfSteps
        var volume = 0.0f

        timer.schedule(object : TimerTask() {
            override fun run() {
                if (!mediaPlayer.isPlaying) {
                    cancel()
                    return
                }

                synchronized(mediaPlayer) {
                    if (!mutedPlayers.contains(mediaPlayer)) mediaPlayer.setVolume(volume, volume)
                }
                volume += deltaVolume

                if (volume >= maxVolume) {
                    synchronized(mediaPlayer) {
                        if (!mutedPlayers.contains(mediaPlayer)) mediaPlayer.setVolume(maxVolume, maxVolume)
                    }
                    cancel()
                }
            }
        }, 0, fadeInterval)
    }

    private fun startStaircaseFadeIn(
        mediaPlayer: MediaPlayer,
        steps: List<VolumeFadeStep>,
        timer: Timer
    ) {
        val fadeIntervalMillis = 100L
        var currentStep = 0

        timer.schedule(object : TimerTask() {
            override fun run() {
                if (!mediaPlayer.isPlaying) {
                    cancel()
                    return
                }

                val currentTime = (currentStep * fadeIntervalMillis).milliseconds
                val nextIndex = steps.indexOfFirst { it.time >= currentTime }

                if (nextIndex < 0) {
                    cancel()
                    return
                }

                val nextVolume = steps[nextIndex].volume
                var currentVolume = nextVolume

                if (nextIndex > 0) {
                    val prevTime = steps[nextIndex - 1].time
                    val nextTime = steps[nextIndex].time
                    val nextRatio = (currentTime - prevTime) / (nextTime - prevTime)

                    val prevVolume = steps[nextIndex - 1].volume
                    currentVolume = nextVolume * nextRatio + prevVolume * (1 - nextRatio)
                }

                synchronized(mediaPlayer) {
                    if (!mutedPlayers.contains(mediaPlayer)) {
                        mediaPlayer.setVolume(currentVolume.toFloat(), currentVolume.toFloat())
                    }
                }
                currentStep++
            }
        }, 0, fadeIntervalMillis)
    }

    fun cleanUp() {
        onAudioCompleteListeners.clear()

        timers.values.forEach(Timer::cancel)
        timers.clear()
        mutedPlayers.clear()

        mediaPlayers.values.forEach { mediaPlayer ->
            if (mediaPlayer.isPlaying) {
                mediaPlayer.stop()
            }
            mediaPlayer.reset()
            mediaPlayer.release()
        }
        mediaPlayers.clear()
    }
}
