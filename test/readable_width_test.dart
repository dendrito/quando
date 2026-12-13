import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quando/app/widgets/readable_width.dart';

void main() {
  Future<EdgeInsets> paddingAt(WidgetTester tester, double width) async {
    late EdgeInsets out;
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(size: Size(width, 800)),
        child: Builder(
          builder: (context) {
            out = readablePadding(context, const EdgeInsets.fromLTRB(20, 4, 20, 40));
            return const SizedBox();
          },
        ),
      ),
    );
    return out;
  }

  testWidgets('a phone keeps its padding; an iPad centres the rows at a readable width', (tester) async {
    expect(await paddingAt(tester, 390), const EdgeInsets.fromLTRB(20, 4, 20, 40));
    final wide = await paddingAt(tester, 1024);
    expect(1024 - wide.horizontal, readableWidth);
    expect(wide.left, wide.right);
    expect(wide.top, 4);
  });
}
