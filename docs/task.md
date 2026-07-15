## 完了

* Flutter（Web）プロジェクトの初期化（パッケージ名 `translatebot`）
* 翻訳ロジック（内蔵辞書での日⇔英・自動判定・フレーズ優先）
* チャットUI（向き切替・会話履歴・吹き出し・Enter送信・履歴クリア）
* `flutter analyze` クリア / テスト合格（widget＋翻訳ロジック）/ Webビルド成功

## 作業中

* 動作確認・調整（語彙の拡充など）

## 未着手

### Phase 4: ブラッシュアップ
* [ ] 本格的な翻訳API連携（要：外部ライブラリ／APIキー。要相談）
* [ ] 辞書の大幅拡充・活用形への対応
* [ ] 音声読み上げ／コピー機能
* [ ] 翻訳できなかった語のハイライト
* [ ] Web版としての最適化

## メモ
* 起動: `run.bat` をダブルクリック（または `flutter run -d chrome`）
* 制限: 外部APIを使わない方針のため、内蔵辞書による簡易翻訳です
  （辞書にない語はそのまま残ります）
* 主要コード:
  * `lib/main.dart` … 入口・テーマ
  * `lib/bot/translator.dart` … 翻訳処理・辞書（純粋ロジック）
  * `lib/bot/chat_screen.dart` … チャット画面（向き切替・履歴・入力）
* テスト:
  * `test/widget_test.dart` … 送信→返信の表示
  * `test/translator_test.dart` … 翻訳ロジック
