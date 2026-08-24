import 'package:flutter/material.dart';

void main() {
  runApp(const QuranApp());
}

class QuranApp extends StatelessWidget {
  const QuranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'التطبيق الإسلامي',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'sans-serif',
      ),
      home: const HomeScreen(),
    );
  }
}

// الشاشة الرئيسية
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _counter = 0; // متغيرة لعداد التسبيح

  // قائمة مصغرة لبعض السور ونصوصها
  final List<Map<String, String>> quranSurahs = [
    {
      'name': 'سورة الفاتحة',
      'type': 'مكية',
      'content': 'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ (1) الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ (2) الرَّحْمَنِ الرَّحِيمِ (3) مَالِكِ يَوْمِ الدِّينِ (4) إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ (5)لبناء تطبيق إسلامي يتضمن قائمة بسور القرآن الكريم، والتنقل إلى صفحة عرض السورة، وزر تفاعلي لتغيير حجم الخط، يمكنك استخدام الهيكل التالي:

**1. الكود البرمجي الكامل (`lib/main.dart`)**

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const QuranApp());
}

class QuranApp extends StatelessWidget {
  const QuranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تطبيق القرآن الكريم',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'sans-serif',
      ),
      home: const HomeScreen(),
    );
  }
}

// نموذج بيانات السورة
class Surah {
  final String name;
  final String type;
  final List<String> verses;

  Surah({required this.name, required this.type, required this.verses});
}

// الشاشة الرئيسية: قائمة السور
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Surah> surahs = const [
    Surah(
      name: 'الفاتحة',
      type: 'مكية',
      verses: [
        'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
        'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
        'الرَّحْمَنِ الرَّحِيمِ',
        'مَالِكِ يَوْمِ الدِّينِ',
        'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
        'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ',
        'صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ'
      ],
    ),
    Surah(
      name: 'الإخلاص',
      type: 'مكية',
      verses: [
        'قُلْ هُوَ اللَّهُ أَحَدٌ',
        'اللَّهُ الصَّمَدُ',
        'لَمْ يَلِدْ وَلَمْ يُولَدْ',
        'وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ'
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('فهرس السور'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: surahs.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.teal,
                child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
              ),
              title: Text(surahs[index].name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(surahs[index].type),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                // التنقل إلى صفحة تفاصيل السورة
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SurahDetailScreen(surah: surahs[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// شاشة عرض السورة (تفاعلية)
class SurahDetailScreen extends StatefulWidget {
  final Surah surah;
  const SurahDetailScreen({super.key, required this.surah});

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  double fontSize = 22.0; // متغير تفاعلي للتحكم بحجم الخط

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.surah.name),
        backgroundColor: Colors.teal,
        actions: [
          // أزرار تفاعلية لتكبير وتصغير الخط
          IconButton(
            icon: const Icon(Icons.zoom_in),
            onPressed: () => setState(() => fontSize += 2),
          ),
          IconButton(
            icon: const Icon(Icons.zoom_out),
            onPressed: () => setState(() => fontSize = fontSize > 14 ? fontSize - 2 : fontSize),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: widget.surah.verses.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return Text(
            '${widget.surah.verses[index]} (${index + 1})',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: fontSize, height: 1.8),
          );
        },
      ),
    );
  }
}
```
