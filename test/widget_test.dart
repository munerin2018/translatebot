// 入力→送信で翻訳結果が表示されることを確認する簡単なテストです。

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:translatebot/main.dart';

void main() {
  testWidgets('「こんにちは」を送ると hello が返る', (WidgetTester tester) async {
    await tester.pumpWidget(const TranslateBotApp());

    await tester.enterText(find.byType(TextField), 'こんにちは');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pumpAndSettle();

    // 入力（こんにちは）とbotの返信（hello）が両方見える
    expect(find.text('こんにちは'), findsOneWidget);
    expect(find.text('hello'), findsOneWidget);
  });
}
