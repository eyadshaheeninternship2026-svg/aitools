import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';

import 'package:eyad_shaheen_chatbot/main.dart';

void main() {
  testWidgets('app shows chatbot title', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const EyadShaheeenChatbotApp());
    await tester.pump(const Duration(milliseconds: 700));

    expect(find.text('Eyad Shaheen AI'), findsWidgets);
  });
}
