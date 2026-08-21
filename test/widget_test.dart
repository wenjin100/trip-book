import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:trip_book/main.dart';

void main() {
  testWidgets('计数器初始为 0，点击后加 1', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // 初始显示 0
    expect(find.text('0'), findsOneWidget);

    // 点击加号按钮
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // 点击后显示 1
    expect(find.text('1'), findsOneWidget);
  });
}
