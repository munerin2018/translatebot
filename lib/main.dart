// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、チャット画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'bot/chat_screen.dart';

void main() {
  runApp(const TranslateBotApp());
}

class TranslateBotApp extends StatelessWidget {
  const TranslateBotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '翻訳bot',
      debugShowCheckedModeBanner: false, // 右上のDEBUG帯を消す
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const ChatScreen(),
    );
  }
}
