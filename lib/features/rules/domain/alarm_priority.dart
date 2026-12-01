/// How hard an alarm or reminder tries to get your attention.
enum AlarmPriority {
  /// A silent notification.
  quiet,

  /// A notification with a sound.
  normal,

  /// A full-screen alarm that rings through Do Not Disturb, other audio and the
  /// mute switch. In Meu Quando? it plays on a connected Bluetooth device only.
  loud,

  /// Like [loud], but on the phone as well as any connected Bluetooth device.
  /// Only Meu Quando? offers it.
  everywhere,

  /// Like [everywhere], and keeps ringing until you stop it.
  critical;

  /// Whether the sound also plays on the phone when a Bluetooth device is connected.
  bool get onPhoneToo => index >= everywhere.index;

  static AlarmPriority? parse(Object? name) => AlarmPriority.values.where((p) => p.name == name).firstOrNull;

  /// How long a critical alarm may ring before the phone gives up.
  static const criticalSeconds = 3600;
}
