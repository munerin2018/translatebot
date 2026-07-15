// 翻訳ロジック（Translator）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:translatebot/bot/translator.dart';

void main() {
  final t = Translator();

  group('自動判定', () {
    test('日本語は英語に訳す', () {
      expect(t.translate('こんにちは', Direction.auto), 'hello');
    });
    test('英語は日本語に訳す', () {
      expect(t.translate('hello', Direction.auto), 'こんにちは');
    });
  });

  group('日本語→英語', () {
    test('長いフレーズを優先（ありがとうございます）', () {
      expect(t.translate('ありがとうございます', Direction.jaToEn), 'thank you');
    });
  });

  group('英語→日本語', () {
    test('フレーズ thank you → ありがとう', () {
      expect(t.translate('thank you', Direction.enToJa), 'ありがとう');
    });
    test('大文字小文字を無視（Hello）', () {
      expect(t.translate('Hello', Direction.enToJa), 'こんにちは');
    });
    test('辞書にない単語はそのまま残る', () {
      expect(t.translate('xyz', Direction.enToJa), 'xyz');
    });
  });

  group('追加した語彙', () {
    test('日→英：家族・自然・動詞など', () {
      expect(t.translate('猫', Direction.jaToEn), 'cat');
      expect(t.translate('海', Direction.jaToEn), 'sea');
      expect(t.translate('走る', Direction.jaToEn), 'run');
      expect(t.translate('美しい', Direction.jaToEn), 'beautiful');
    });
    test('英→日：単語', () {
      expect(t.translate('mountain', Direction.enToJa), '山');
      expect(t.translate('study', Direction.enToJa), '勉強');
      expect(t.translate('three', Direction.enToJa), '三');
    });
    test('英→日：フレーズ nice to meet you', () {
      expect(t.translate('nice to meet you', Direction.enToJa), 'はじめまして');
    });
  });

  test('空文字は空を返す', () {
    expect(t.translate('   ', Direction.auto), '');
  });
}
