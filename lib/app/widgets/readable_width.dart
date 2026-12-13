import 'package:flutter/widgets.dart';

/// The widest a list of rows gets on an iPad or Mac, so a switch stays
/// near its title.
const readableWidth = 640.0;

/// [base], plus equal margins on wide screens that keep the content at
/// [readableWidth] and centred. Phones get [base] unchanged.
EdgeInsets readablePadding(BuildContext context, EdgeInsets base) {
  final extra = (MediaQuery.sizeOf(context).width - base.horizontal - readableWidth) / 2;
  return extra <= 0 ? base : base + EdgeInsets.symmetric(horizontal: extra);
}
