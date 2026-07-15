// =============================================================
// translator.dart
// 翻訳の「処理」だけを集めたファイルです（純粋ロジック）。
// 外部APIは使わず、内蔵の辞書で日本語⇔英語の基本的な単語・あいさつを
// 置き換える「簡易翻訳」を行います。画面には触れません。
//
// ※ あくまで学習用のデモです。辞書にない語はそのまま残ります。
//   語彙を増やしたいときは、下の3つの Map に項目を足してください。
// =============================================================

// 翻訳の向き
enum Direction {
  auto, // 自動判定（日本語が含まれれば日→英、なければ英→日）
  jaToEn, // 日本語 → 英語
  enToJa, // 英語 → 日本語
}

// 画面の選択肢に出すラベル
String directionLabel(Direction d) {
  switch (d) {
    case Direction.auto:
      return '自動判定';
    case Direction.jaToEn:
      return '日本語 → English';
    case Direction.enToJa:
      return 'English → 日本語';
  }
}

class Translator {
  // -----------------------------------------------------------
  // 辞書（日本語 → 英語）。長い語から先に置き換えたいので、
  // 使うときに「キーの長さが長い順」に並べ替えます。
  // -----------------------------------------------------------
  static const Map<String, String> _jaToEn = {
    // あいさつ・定型句
    'はじめまして': 'nice to meet you',
    'おはようございます': 'good morning',
    'ありがとうございました': 'thank you',
    'ありがとうございます': 'thank you',
    'おめでとうございます': 'congratulations',
    'お元気ですか': 'how are you',
    'ごちそうさま': 'thanks for the meal',
    'いってきます': "I'm leaving",
    'おなかすいた': "I'm hungry",
    'だいじょうぶ': "it's okay",
    'こんにちは': 'hello',
    'こんばんは': 'good evening',
    'おはよう': 'good morning',
    'ありがとう': 'thank you',
    'さようなら': 'goodbye',
    'おめでとう': 'congratulations',
    'いただきます': "let's eat",
    'すみません': 'excuse me',
    'ごめんなさい': 'sorry',
    'おやすみ': 'good night',
    'がんばって': 'good luck',
    'ただいま': "I'm home",
    'おかえり': 'welcome back',
    'もしもし': 'hello',
    // 人・代名詞
    'わたし': 'I',
    'ぼく': 'I',
    '私': 'I',
    'あなた': 'you',
    '彼女': 'she',
    '彼': 'he',
    '友達': 'friend',
    '家族': 'family',
    '母': 'mother',
    '父': 'father',
    '兄': 'older brother',
    '姉': 'older sister',
    '弟': 'younger brother',
    '妹': 'younger sister',
    '子供': 'child',
    '男': 'man',
    '女': 'woman',
    '先生': 'teacher',
    '学生': 'student',
    // 自然・もの
    '日本語': 'Japanese',
    '英語': 'English',
    '日本': 'Japan',
    '学校': 'school',
    '名前': 'name',
    '電車': 'train',
    '太陽': 'sun',
    '時間': 'time',
    '食べ物': 'food',
    'コーヒー': 'coffee',
    'お金': 'money',
    'お茶': 'tea',
    'ご飯': 'rice',
    'りんご': 'apple',
    'パン': 'bread',
    '家': 'house',
    '車': 'car',
    '駅': 'station',
    '空': 'sky',
    '海': 'sea',
    '山': 'mountain',
    '川': 'river',
    '花': 'flower',
    '木': 'tree',
    '月': 'moon',
    '星': 'star',
    '雨': 'rain',
    '雪': 'snow',
    '風': 'wind',
    '魚': 'fish',
    '肉': 'meat',
    '水': 'water',
    '本': 'book',
    '手': 'hand',
    '目': 'eye',
    '口': 'mouth',
    '頭': 'head',
    '心': 'heart',
    '猫': 'cat',
    'ねこ': 'cat',
    '犬': 'dog',
    'いぬ': 'dog',
    // 時
    '今日': 'today',
    '明日': 'tomorrow',
    '昨日': 'yesterday',
    '朝': 'morning',
    '昼': 'noon',
    '夜': 'night',
    // 動詞
    '勉強': 'study',
    '食べる': 'eat',
    '飲む': 'drink',
    '話す': 'speak',
    '読む': 'read',
    '書く': 'write',
    '聞く': 'listen',
    '歩く': 'walk',
    '走る': 'run',
    '泳ぐ': 'swim',
    '寝る': 'sleep',
    '起きる': 'wake up',
    '買う': 'buy',
    '売る': 'sell',
    '作る': 'make',
    '使う': 'use',
    '待つ': 'wait',
    '遊ぶ': 'play',
    '働く': 'work',
    '考える': 'think',
    '知る': 'know',
    'わかる': 'understand',
    '好き': 'like',
    '行く': 'go',
    '来る': 'come',
    '見る': 'see',
    // 形容詞・様子
    '新しい': 'new',
    '古い': 'old',
    '高い': 'high',
    '安い': 'cheap',
    '熱い': 'hot',
    '暑い': 'hot',
    '寒い': 'cold',
    '長い': 'long',
    '短い': 'short',
    '楽しい': 'fun',
    '面白い': 'interesting',
    '美しい': 'beautiful',
    'かわいい': 'cute',
    '強い': 'strong',
    '弱い': 'weak',
    '大きい': 'big',
    '小さい': 'small',
    '良い': 'good',
    '悪い': 'bad',
    'おいしい': 'delicious',
    '元気': 'fine',
    'すごい': 'amazing',
    'とても': 'very',
    // 疑問詞・指示
    'これ': 'this',
    'それ': 'that',
    'ここ': 'here',
    'そこ': 'there',
    '何': 'what',
    '誰': 'who',
    'どこ': 'where',
    'いつ': 'when',
    'なぜ': 'why',
    // 色
    '赤': 'red',
    '青': 'blue',
    '白': 'white',
    '黒': 'black',
    '緑': 'green',
    '黄色': 'yellow',
    // はい・いいえ
    'はい': 'yes',
    'いいえ': 'no',
  };

  // 英語のフレーズ（複数単語）→ 日本語。単語より先に処理します。
  static const Map<String, String> _enPhraseToJa = {
    'nice to meet you': 'はじめまして',
    'thank you very much': 'ありがとうございます',
    'good morning': 'おはよう',
    'good evening': 'こんばんは',
    'good night': 'おやすみ',
    'good luck': 'がんばって',
    'thank you': 'ありがとう',
    'how are you': 'お元気ですか',
    'excuse me': 'すみません',
    'wake up': '起きる',
  };

  // 英語の単語 → 日本語
  static const Map<String, String> _enWordToJa = {
    // あいさつ
    'hello': 'こんにちは',
    'hi': 'やあ',
    'goodbye': 'さようなら',
    'bye': 'さようなら',
    'thanks': 'ありがとう',
    'sorry': 'ごめんなさい',
    'congratulations': 'おめでとう',
    'yes': 'はい',
    'no': 'いいえ',
    // 人・代名詞
    'i': '私',
    'you': 'あなた',
    'he': '彼',
    'she': '彼女',
    'friend': '友達',
    'family': '家族',
    'mother': '母',
    'father': '父',
    'child': '子供',
    'man': '男',
    'woman': '女',
    'teacher': '先生',
    'student': '学生',
    // もの・自然
    'water': '水',
    'cat': '猫',
    'dog': '犬',
    'book': '本',
    'school': '学校',
    'name': '名前',
    'house': '家',
    'car': '車',
    'train': '電車',
    'station': '駅',
    'sky': '空',
    'sea': '海',
    'mountain': '山',
    'river': '川',
    'flower': '花',
    'tree': '木',
    'sun': '太陽',
    'moon': '月',
    'star': '星',
    'rain': '雨',
    'snow': '雪',
    'wind': '風',
    'time': '時間',
    'money': 'お金',
    'food': '食べ物',
    'tea': 'お茶',
    'coffee': 'コーヒー',
    'rice': 'ご飯',
    'fish': '魚',
    'meat': '肉',
    'apple': 'りんご',
    'bread': 'パン',
    'hand': '手',
    'eye': '目',
    'mouth': '口',
    'head': '頭',
    'heart': '心',
    // 時
    'today': '今日',
    'tomorrow': '明日',
    'yesterday': '昨日',
    'morning': '朝',
    'noon': '昼',
    'night': '夜',
    // 動詞
    'study': '勉強',
    'eat': '食べる',
    'drink': '飲む',
    'speak': '話す',
    'read': '読む',
    'write': '書く',
    'listen': '聞く',
    'walk': '歩く',
    'run': '走る',
    'swim': '泳ぐ',
    'sleep': '寝る',
    'buy': '買う',
    'sell': '売る',
    'make': '作る',
    'use': '使う',
    'wait': '待つ',
    'play': '遊ぶ',
    'work': '働く',
    'think': '考える',
    'know': '知る',
    'understand': 'わかる',
    'like': '好き',
    'go': '行く',
    'come': '来る',
    'see': '見る',
    // 形容詞・様子
    'new': '新しい',
    'old': '古い',
    'cheap': '安い',
    'hot': '熱い',
    'cold': '寒い',
    'long': '長い',
    'short': '短い',
    'fun': '楽しい',
    'interesting': '面白い',
    'beautiful': '美しい',
    'cute': 'かわいい',
    'strong': '強い',
    'weak': '弱い',
    'big': '大きい',
    'small': '小さい',
    'good': '良い',
    'bad': '悪い',
    'delicious': 'おいしい',
    'fine': '元気',
    'amazing': 'すごい',
    'very': 'とても',
    // 疑問詞・指示
    'this': 'これ',
    'that': 'それ',
    'here': 'ここ',
    'there': 'そこ',
    'what': '何',
    'who': '誰',
    'where': 'どこ',
    'when': 'いつ',
    'why': 'なぜ',
    // 色
    'red': '赤',
    'blue': '青',
    'white': '白',
    'black': '黒',
    'green': '緑',
    'yellow': '黄色',
    // 言語・国
    'japan': '日本',
    'english': '英語',
    'japanese': '日本語',
    // 数字
    'one': '一',
    'two': '二',
    'three': '三',
    'four': '四',
    'five': '五',
    'six': '六',
    'seven': '七',
    'eight': '八',
    'nine': '九',
    'ten': '十',
  };

  // 日本語の文字（ひらがな・カタカナ・漢字）が含まれるか
  static final RegExp _japanese = RegExp('[぀-ヿ一-龯]');

  // -----------------------------------------------------------
  // 翻訳の入口
  // -----------------------------------------------------------
  String translate(String input, Direction direction) {
    final text = input.trim();
    if (text.isEmpty) return '';

    // 自動判定：日本語が含まれていれば日→英、なければ英→日
    Direction dir = direction;
    if (dir == Direction.auto) {
      dir = _japanese.hasMatch(text) ? Direction.jaToEn : Direction.enToJa;
    }

    return dir == Direction.jaToEn ? _translateJaToEn(text) : _translateEnToJa(text);
  }

  // 日本語 → 英語
  // 日本語は単語の区切りが無いため、辞書の語を「長い順」に置き換えます。
  String _translateJaToEn(String input) {
    final keys = _jaToEn.keys.toList()
      ..sort((a, b) => b.length.compareTo(a.length)); // 長い語を優先

    String result = input;
    for (final key in keys) {
      result = result.replaceAll(key, ' ${_jaToEn[key]} ');
    }
    // 余分な空白を整理
    return result.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  // 英語 → 日本語
  // まず複数単語のフレーズを置き換え、その後に単語を1つずつ置き換えます。
  String _translateEnToJa(String input) {
    String result = input;

    // フレーズ（長い順）。単語境界(\b)で大文字小文字を無視して置換。
    final phrases = _enPhraseToJa.keys.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    for (final phrase in phrases) {
      final re = RegExp(r'\b' + phrase + r'\b', caseSensitive: false);
      result = result.replaceAll(re, _enPhraseToJa[phrase]!);
    }

    // 単語（アルファベットのまとまり）を辞書で置換
    result = result.replaceAllMapped(RegExp(r"[a-zA-Z']+"), (m) {
      final word = m[0]!.toLowerCase();
      return _enWordToJa[word] ?? m[0]!; // 無ければそのまま
    });

    return result.trim();
  }
}
