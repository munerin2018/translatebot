// =============================================================
// chat_screen.dart
// 翻訳botのチャット画面です。
//   ・上部：翻訳の向き（自動／日→英／英→日）を選ぶ
//   ・中央：会話の履歴（あなたの入力＝右、botの訳＝左）
//   ・下部：入力欄＋送信ボタン（Enterでも送信）
// 翻訳の処理は translator.dart に分けています。
// =============================================================

import 'package:flutter/material.dart';

import 'translator.dart';

// チャットの1メッセージ
class _Message {
  final String text;
  final bool isUser; // true=あなた / false=bot
  _Message(this.text, this.isUser);
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final Translator _translator = Translator();
  final TextEditingController _input = TextEditingController();
  final ScrollController _scroll = ScrollController();

  final List<_Message> _messages = [];
  Direction _direction = Direction.auto;

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  // -----------------------------------------------------------
  // 送信：入力を履歴に追加し、翻訳結果を返す
  // -----------------------------------------------------------
  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;

    final translated = _translator.translate(text, _direction);

    setState(() {
      _messages.add(_Message(text, true)); // あなたの入力
      _messages.add(_Message(
        translated.isEmpty ? '(翻訳できませんでした)' : translated,
        false,
      )); // botの返信
      _input.clear();
    });
    _scrollToBottom();
  }

  void _clearHistory() {
    setState(_messages.clear);
  }

  // 一番下までスクロール（メッセージ追加後に呼ぶ）
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // ===========================================================
  // 画面の組み立て
  // ===========================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('翻訳bot'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: '履歴を消す',
            onPressed: _messages.isEmpty ? null : _clearHistory,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildDirectionBar(),
          Expanded(child: _buildHistory()),
          _buildInputBar(),
        ],
      ),
    );
  }

  // 翻訳の向きを選ぶバー
  Widget _buildDirectionBar() {
    return Container(
      width: double.infinity,
      color: Colors.indigo.shade50,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.translate, size: 18, color: Colors.indigo),
          const SizedBox(width: 8),
          const Text('翻訳の向き：'),
          const SizedBox(width: 8),
          DropdownButton<Direction>(
            value: _direction,
            onChanged: (d) {
              if (d != null) setState(() => _direction = d);
            },
            items: [
              for (final d in Direction.values)
                DropdownMenuItem(value: d, child: Text(directionLabel(d))),
            ],
          ),
        ],
      ),
    );
  }

  // 会話の履歴
  Widget _buildHistory() {
    if (_messages.isEmpty) {
      return const Center(
        child: Text(
          '下の入力欄に文章を入れて送信してください\n例）こんにちは / hello / thank you',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black54),
        ),
      );
    }
    return ListView.builder(
      controller: _scroll,
      padding: const EdgeInsets.all(12),
      itemCount: _messages.length,
      itemBuilder: (context, i) => _bubble(_messages[i]),
    );
  }

  // 吹き出し（あなた＝右・青／bot＝左・グレー）
  Widget _bubble(_Message m) {
    final align = m.isUser ? Alignment.centerRight : Alignment.centerLeft;
    final color = m.isUser ? Colors.indigo : Colors.grey.shade200;
    final textColor = m.isUser ? Colors.white : Colors.black87;

    return Align(
      alignment: align,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: const BoxConstraints(maxWidth: 320),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(m.text, style: TextStyle(color: textColor, fontSize: 16)),
      ),
    );
  }

  // 入力欄＋送信ボタン
  Widget _buildInputBar() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _input,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _send(), // Enterで送信
                decoration: InputDecoration(
                  hintText: '翻訳したい文章を入力',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                ),
              ),
            ),
            const SizedBox(width: 8),
            FloatingActionButton(
              onPressed: _send,
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              child: const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}
