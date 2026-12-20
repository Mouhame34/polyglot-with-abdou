import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MultiLangApp());
}

class LangInfo {
  final String code;
  final String label;
  final bool rtl;
  const LangInfo(this.code, this.label, {this.rtl = false});
}

const List<LangInfo> kLanguages = [
  LangInfo('ar', 'العربية', rtl: true),
  LangInfo('en', 'English'),
  LangInfo('fr', 'Français'),
  LangInfo('es', 'Español'),
  LangInfo('de', 'Deutsch'),
  LangInfo('it', 'Italiano'),
  LangInfo('tr', 'Türkçe'),
  LangInfo('ru', 'Русский'),
  LangInfo('pt', 'Português'),
  LangInfo('zh', '中文'),
  LangInfo('ja', '日本語'),
  LangInfo('ko', '한국어'),
];

class WordEntry {
  final String category;
  final Map<String, String> translations;
  const WordEntry({required this.category, required this.translations});
}

const List<WordEntry> kWords = [
  // الفواكه والخضار
  WordEntry(
    category: 'الفواكه والخضار',
    translations: {
      'ar': 'تفاحة', 'en': 'Apple', 'fr': 'Pomme', 'es': 'Manzana',
      'de': 'Apfel', 'it': 'Mela', 'tr': 'Elma', 'ru': 'Яблоко',
      'pt': 'Maçã', 'zh': '苹果', 'ja': 'リンゴ', 'ko': '사과',
    },
  ),
  WordEntry(
    category: 'الفواكه والخضار',
    translations: {
      'ar': 'طماطم', 'en': 'Tomato', 'fr': 'Tomate', 'es': 'Tomate',
      'de': 'Tomate', 'it': 'Pomodoro', 'tr': 'Domates', 'ru': 'Помидор',
      'pt': 'Tomate', 'zh': '番茄', 'ja': 'トマト', 'ko': '토마토',
    },
  ),
  // الملابس والأقمشة
  WordEntry(
    category: 'الملابس والأقمشة',
    translations: {
      'ar': 'قميص', 'en': 'Shirt', 'fr': 'Chemise', 'es': 'Camisa',
      'de': 'Hemd', 'it': 'Camicia', 'tr': 'Gömlek', 'ru': 'Рубашка',
      'pt': 'Camisa', 'zh': '衬衫', 'ja': 'シャツ', 'ko': '셔츠',
    },
  ),
  // جسم الإنسان
  WordEntry(
    category: 'جسم الإنسان',
    translations: {
      'ar': 'قلب', 'en': 'Heart', 'fr': 'Cœur', 'es': 'Corazón',
      'de': 'Herz', 'it': 'Cuore', 'tr': 'Kalp', 'ru': 'Сердце',
      'pt': 'Coração', 'zh': '心脏', 'ja': '心臓', 'ko': '심장',
    },
  ),
  // الطب والصحة
  WordEntry(
    category: 'الطب والصحة',
    translations: {
      'ar': 'طبيب', 'en': 'Doctor', 'fr': 'Médecin', 'es': 'Médico',
      'de': 'Arzt', 'it': 'Medico', 'tr': 'Doktor', 'ru': 'Врач',
      'pt': 'Médico', 'zh': '医生', 'ja': '医者', 'ko': '의사',
    },
  ),
  // الحيوانات
  WordEntry(
    category: 'الحيوانات',
    translations: {
      'ar': 'أسد', 'en': 'Lion', 'fr': 'Lion', 'es': 'León',
      'de': 'Löwe', 'it': 'Leone', 'tr': 'Aslan', 'ru': 'Лев',
      'pt': 'Leão', 'zh': '狮子', 'ja': 'ライオン', 'ko': '사자',
    },
  ),
  // الطيور
  WordEntry(
    category: 'الطيور',
    translations: {
      'ar': 'نسر', 'en': 'Eagle', 'fr': 'Aigle', 'es': 'Águila',
      'de': 'Adler', 'it': 'Aquila', 'tr': 'Kartal', 'ru': 'Орёл',
      'pt': 'Águia', 'zh': '鹰', 'ja': 'ワシ', 'ko': '독수리',
    },
  ),
  // الحشرات
  WordEntry(
    category: 'الحشرات',
    translations: {
      'ar': 'فراشة', 'en': 'Butterfly', 'fr': 'Papillon', 'es': 'Mariposa',
      'de': 'Schmetterling', 'it': 'Farfalla', 'tr': 'Kelebek', 'ru': 'Бабочка',
      'pt': 'Borboleta', 'zh': '蝴蝶', 'ja': 'チョウ', 'ko': '나비',
    },
  ),
  // البحريات
  WordEntry(
    category: 'البحريات',
    translations: {
      'ar': 'حوت', 'en': 'Whale', 'fr': 'Baleine', 'es': 'Ballena',
      'de': 'Wal', 'it': 'Balena', 'tr': 'Balina', 'ru': 'Кит',
      'pt': 'Baleia', 'zh': '鲸鱼', 'ja': 'クジラ', 'ko': '고래',
    },
  ),
];

class MultiLangApp extends StatelessWidget {
  const MultiLangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Learn English with Abdo - 12 Langs',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.translate, size: 72, color: Colors.indigo),
            SizedBox(height: 16),
            Text(
              'Learn English with Abdo',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('12 Languages Dictionary, Cards & Quiz'),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String fromLang = 'ar';
  String toLang = 'en';
  String selectedCategory = 'الكل';
  int tabIndex = 0;
  int cardIndex = 0;
  bool showAnswer = false;

  final Random _rng = Random();
  late WordEntry quizTarget;
  late List<WordEntry> quizOptions;
  String quizFeedback = '';
  int score = 0;

  @override
  void initState() {
    super.initState();
    _prepareQuiz();
  }

  List<WordEntry> get filteredWords {
    if (selectedCategory == 'الكل') return kWords;
    return kWords.where((w) => w.category == selectedCategory).toList();
  }

  List<String> get categories {
    final set = <String>{'الكل'};
    for (final w in kWords) {
      set.add(w.category);
    }
    return set.toList();
  }

  LangInfo _info(String code) =>
      kLanguages.firstWhere((l) => l.code == code, orElse: () => kLanguages[1]);

  void _prepareQuiz() {
    final pool = filteredWords.isEmpty ? kWords : filteredWords;
    quizTarget = pool[_rng.nextInt(pool.length)];
    final opts = <WordEntry>{quizTarget};
    while (opts.length < min(4, kWords.length)) {
      opts.add(kWords[_rng.nextInt(kWords.length)]);
    }
    quizOptions = opts.toList()..shuffle(_rng);
    quizFeedback = '';
  }

  @override
  Widget build(BuildContext context) {
    final toInfo = _info(toLang);
    final words = filteredWords;
    final safeCardIdx = words.isEmpty ? 0 : cardIndex % words.length;

    return Directionality(
      textDirection: toInfo.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('12 Languages'),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: DropdownButton<String>(
                value: selectedCategory,
                underline: const SizedBox.shrink(),
                items: categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) {
                  if (v == null) return;
                  setState(() {
                    selectedCategory = v;
                    cardIndex = 0;
                    showAnswer = false;
                    _prepareQuiz();
                  });
                },
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(child: _langPicker('من', fromLang, (v) {
                    setState(() {
                      fromLang = v;
                      _prepareQuiz();
                    });
                  })),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(Icons.arrow_forward),
                  ),
                  Expanded(child: _langPicker('إلى', toLang, (v) {
                    setState(() {
                      toLang = v;
                      _prepareQuiz();
                    });
                  })),
                ],
              ),
            ),
            Expanded(
              child: tabIndex == 0
                  ? _buildCards(words, safeCardIdx)
                  : tabIndex == 1
                      ? _buildQuiz()
                      : _buildDictionary(words),
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tabIndex,
          onDestinationSelected: (i) => setState(() => tabIndex = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.style), label: 'البطاقات'),
            NavigationDestination(icon: Icon(Icons.quiz), label: 'الكويز'),
            NavigationDestination(icon: Icon(Icons.book), label: 'القاموس'),
          ],
        ),
      ),
    );
  }

  Widget _langPicker(String title, String value, ValueChanged<String> onChanged) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(labelText: title, border: const OutlineInputBorder()),
      items: kLanguages
          .map((l) => DropdownMenuItem(value: l.code, child: Text(l.label)))
          .toList(),
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
    );
  }

  Widget _buildCards(List<WordEntry> words, int idx) {
    if (words.isEmpty) return const Center(child: Text('لا توجد كلمات'));
    final item = words[idx];
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Card(
            child: InkWell(
              onTap: () => setState(() => showAnswer = !showAnswer),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                child: Column(
                  children: [
                    Text(item.category, style: const TextStyle(color: Colors.grey)),
                    const SizedBox(height: 12),
                    Text(
                      item.translations[fromLang] ?? '',
                      style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      showAnswer ? (item.translations[toLang] ?? '') : 'اضغط لإظهار الترجمة',
                      style: TextStyle(
                        fontSize: 22,
                        color: showAnswer ? Colors.indigo : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => setState(() {
                  cardIndex = (idx - 1 + words.length) % words.length;
                  showAnswer = false;
                }),
                child: const Text('السابق'),
              ),
              ElevatedButton(
                onPressed: () => setState(() {
                  cardIndex = (idx + 1) % words.length;
                  showAnswer = false;
                }),
                child: const Text('التالي'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuiz() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text('النقاط: $score', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(
            quizTarget.translations[fromLang] ?? '',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ...quizOptions.map((opt) {
            final label = opt.translations[toLang] ?? '';
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      if (opt == quizTarget) {
                        score++;
                        quizFeedback = 'صحيح!';
                      } else {
                        quizFeedback = 'خطأ، الإجابة: ${quizTarget.translations[toLang] ?? ''}';
                      }
                    });
                    Future.delayed(const Duration(milliseconds: 900), () {
                      if (!mounted) return;
                      setState(_prepareQuiz);
                    });
                  },
                  child: Text(label, style: const TextStyle(fontSize: 18)),
                ),
              ),
            );
          }),
          const SizedBox(height: 12),
          Text(quizFeedback, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildDictionary(List<WordEntry> words) {
    return ListView.separated(
      itemCount: words.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, i) {
        final w = words[i];
        return ListTile(
          title: Text(w.translations[fromLang] ?? ''),
          subtitle: Text(w.category),
          trailing: Text(
            w.translations[toLang] ?? '',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        );
      },
    );
  }
}
