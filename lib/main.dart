import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data/book_data.dart';

const Color forest = Color(0xFF35564E);
const Color forestLight = Color(0xFF6C8A7D);
const Color gold = Color(0xFFB99A6F);
const Color goldSoft = Color(0xFFEEE6D9);
const Color paper = Color(0xFFF5F6F1);
const Color ink = Color(0xFF293A34);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AlMueenApp());
}

class AlMueenApp extends StatelessWidget {
  const AlMueenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'المعين',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: forest,
          brightness: Brightness.light,
          primary: forest,
          secondary: gold,
          surface: Colors.white,
          error: const Color(0xFFB94C45),
        ),
        scaffoldBackgroundColor: paper,
        appBarTheme: const AppBarTheme(
          backgroundColor: paper,
          foregroundColor: forest,
          centerTitle: true,
          elevation: 0,
          scrolledUnderElevation: 1,
          titleTextStyle: TextStyle(
            color: forest,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
          iconTheme: IconThemeData(color: forest),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          hintStyle: const TextStyle(color: Color(0xFF687A78), fontSize: 14),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Color(0xFFE5E1D7)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Color(0xFFE0E6DF)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: forestLight, width: 1.6),
          ),
        ),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(color: forest, fontWeight: FontWeight.w900, height: 1.35),
          titleLarge: TextStyle(color: forest, fontWeight: FontWeight.w900, fontSize: 20),
          titleMedium: TextStyle(color: forest, fontWeight: FontWeight.w800, fontSize: 16),
          bodyLarge: TextStyle(color: ink, height: 1.85, fontSize: 17),
          bodyMedium: TextStyle(color: ink, height: 1.8, fontSize: 15),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFFFCFCF9),
          indicatorColor: goldSoft,
          height: 72,
          labelTextStyle: WidgetStateProperty.resolveWith((states) =>
              TextStyle(
                color: states.contains(WidgetState.selected) ? forest : const Color(0xFF718494),
                fontSize: 11,
                fontWeight: states.contains(WidgetState.selected) ? FontWeight.w800 : FontWeight.w600,
              )),
        ),
        dividerColor: const Color(0xFFE5E1D7),
      ),
      home: const IntroGate(),
    );
  }
}

class IntroGate extends StatefulWidget {
  const IntroGate({super.key});

  @override
  State<IntroGate> createState() => _IntroGateState();
}

class _IntroGateState extends State<IntroGate> {
  late final Future<bool> _shouldShowIntro = _loadIntroFlag();

  Future<bool> _loadIntroFlag() async {
    final prefs = await SharedPreferences.getInstance();
    return !(prefs.getBool('intro_seen') ?? false);
  }

  Future<void> _finishIntro() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('intro_seen', true);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const AppShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _shouldShowIntro,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            backgroundColor: forest,
            body: Center(child: CircularProgressIndicator(color: goldSoft)),
          );
        }
        if (snapshot.data == false) return const AppShell();
        return IntroductionScreen(onStart: _finishIntro);
      },
    );
  }
}

class IntroductionScreen extends StatelessWidget {
  const IntroductionScreen({super.key, required this.onStart});
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: paper,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight - 44),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 164,
                          height: 164,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(34),
                            border: Border.all(color: const Color(0xFFE1E5DC)),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x1235564E),
                                blurRadius: 24,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: Image.asset(
                              'M_icon.png',
                              key: const ValueKey('app-intro-icon'),
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) => const Icon(
                                Icons.menu_book_rounded,
                                color: forest,
                                size: 82,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 26),
                        const Text(
                          'المعين',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: forest,
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'في اختبار المتقدمين للتعيين',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF718079),
                            fontSize: 15,
                            height: 1.7,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 34),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: onStart,
                            icon: const Icon(Icons.menu_book_rounded),
                            label: const Text('الدخول إلى الكتاب'),
                            style: FilledButton.styleFrom(
                              backgroundColor: forest,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 17),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                              textStyle: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'دليل منظم للمراجعة والاختبارات التدريبية',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF879188),
                            fontSize: 12,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class BookCoverCard extends StatelessWidget {
  const BookCoverCard({super.key, this.height = 250});
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF1B6662), Color(0xFF176B68), Color(0xFF123F43)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: gold, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .22),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: CoverPatternPainter())),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: gold.withValues(alpha: .65), width: 1),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final scale = (constraints.maxHeight / 250).clamp(.62, 1.0);
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          color: goldSoft,
                          size: 22 * scale,
                        ),
                        SizedBox(height: 5 * scale),
                        Text(
                          'المعين',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 42 * scale,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                            height: 1.05,
                            shadows: const [
                              Shadow(
                                color: Colors.black45,
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 4 * scale),
                        Text(
                          'في اختبار المتقدمين للتعيين',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: goldSoft,
                            fontSize: 16 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 10 * scale),
                        Container(
                          width: 62 * scale,
                          height: 62 * scale,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: gold, width: 1.5),
                            color: Colors.white.withValues(alpha: .06),
                          ),
                          child: Icon(
                            Icons.account_balance,
                            color: goldSoft,
                            size: 36 * scale,
                          ),
                        ),
                        SizedBox(height: 10 * scale),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8 * scale),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10 * scale,
                              vertical: 6 * scale,
                            ),
                            decoration: BoxDecoration(
                              color: forest,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: gold, width: 1),
                            ),
                            child: Text(
                              'قسم الشؤون الدينية • شعبة التبليغ الديني',
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11 * scale,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CoverPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = gold.withValues(alpha: .12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (double x = -size.height; x < size.width + size.height; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x + size.height, size.height), paint);
      canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), paint);
    }
    final circlePaint = Paint()
      ..color = gold.withValues(alpha: .12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (double x = 18; x < size.width; x += 48) {
      canvas.drawCircle(Offset(x, 18), 8, circlePaint);
      canvas.drawCircle(Offset(x, size.height - 18), 8, circlePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _tab = 0;
  Set<String> _favorites = {};
  int _bestScore = 0;

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _favorites = (prefs.getStringList('favorites') ?? []).toSet();
      _bestScore = prefs.getInt('best_score') ?? 0;
    });
  }

  Future<void> _toggleFavorite(String id) async {
    final next = {..._favorites};
    if (!next.add(id)) next.remove(id);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', next.toList());
    if (!mounted) return;
    setState(() => _favorites = next);
  }

  Future<void> _saveBestScore(int score) async {
    if (score <= _bestScore) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('best_score', score);
    if (!mounted) return;
    setState(() => _bestScore = score);
  }

  void _startQuiz(String? sectionId) {
    final questions = sectionId == null
        ? questionBank
        : questionBank.where((q) => q.sectionId == sectionId).toList();
    if (questions.isEmpty) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizScreen(
          questions: questions,
          title: sectionId == null
              ? 'اختبار شامل لجميع موضوعات الكتاب'
              : 'اختبار: ' + sectionById(sectionId).title,
          onFinished: _saveBestScore,
        ),
      ),
    );
  }

  void _openSection(StudySection section) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SectionScreen(
          section: section,
          isFavorite: _favorites.contains(section.id),
          onToggleFavorite: () => _toggleFavorite(section.id),
          onStartQuiz: () => _startQuiz(section.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeTab(
        bestScore: _bestScore,
        onOpenIndex: () => setState(() => _tab = 1),
        onOpenQuiz: () => setState(() => _tab = 2),
        onOpenSection: _openSection,
      ),
      IndexTab(
        favorites: _favorites,
        onOpenSection: _openSection,
        onToggleFavorite: _toggleFavorite,
      ),
      QuizTab(bestScore: _bestScore, onStartQuiz: _startQuiz),
      MoreTab(
        favorites: _favorites,
        onOpenSection: _openSection,
        onOpenPages: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const PageGuideScreen()),
        ),
      ),
    ];

    return Scaffold(
      body: SafeArea(child: IndexedStack(index: _tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        backgroundColor: Colors.white,
        indicatorColor: goldSoft,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'الفهرس'),
          NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'الاختبار'),
          NavigationDestination(icon: Icon(Icons.more_horiz), selectedIcon: Icon(Icons.more), label: 'المزيد'),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({
    super.key,
    required this.bestScore,
    required this.onOpenIndex,
    required this.onOpenQuiz,
    required this.onOpenSection,
  });

  final int bestScore;
  final VoidCallback onOpenIndex;
  final VoidCallback onOpenQuiz;
  final ValueChanged<StudySection> onOpenSection;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: paper,
          title: const Text('المعين'),
          actions: [
            IconButton(
              tooltip: 'معلومات التطبيق',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const AboutScreen()),
              ),
              icon: const Icon(Icons.info_outline),
            ),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const BookCoverCard(height: 245),
              const SizedBox(height: 18),
              const SectionHeading(title: 'مرحباً بك في المعين', subtitle: 'دليلك المنظم لموضوعات الاختبار الديني'),
              const SizedBox(height: 10),
              const Text(
                'يعتمد التطبيق على كتاب «المعين في اختبار المتقدمين للتعيين»، ويقسم موضوعاته إلى جانب عملي وجانب نظري، مع فهرس للرجوع السريع واختبارات تدريبية تغطي أبوابه.',
                style: TextStyle(color: ink, height: 1.85, fontSize: 14),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: MetricCard(value: studySections.length.toString(), label: 'موضوعاً مفهرساً', icon: Icons.library_books_outlined)),
                  const SizedBox(width: 10),
                  Expanded(child: MetricCard(value: questionBank.length.toString(), label: 'سؤالاً تدريبياً', icon: Icons.quiz_outlined)),
                  const SizedBox(width: 10),
                  Expanded(child: MetricCard(value: bestScore.toString(), label: 'أفضل نتيجة', icon: Icons.emoji_events_outlined)),
                ],
              ),
              const SizedBox(height: 18),
              PrimaryActionCard(
                icon: Icons.menu_book_rounded,
                title: 'ابدأ من فهرس الكتاب',
                subtitle: 'تصفح كل موضوع وانتقل إلى خلاصته وموضعه',
                onTap: onOpenIndex,
              ),
              const SizedBox(height: 10),
              PrimaryActionCard(
                icon: Icons.fact_check_outlined,
                title: 'اختبر معلوماتك',
                subtitle: 'اختبار شامل أو اختبار مستقل لكل موضوع',
                onTap: onOpenQuiz,
                accent: true,
              ),
              const SizedBox(height: 22),
              const SectionHeading(title: 'ابدأ بالجانب العملي'),
              const SizedBox(height: 10),
              ...studySections.where((s) => s.group == 'الجانب العملي').take(3).map(
                (s) => Padding(
                  padding: const EdgeInsets.only(bottom: 9),
                  child: SectionTile(section: s, onTap: () => onOpenSection(s)),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'ملاحظة: صياغة الشرح والأسئلة في التطبيق تعليمية موجزة وبالمعنى، مع المحافظة على عناوين الكتاب ومواضعها. يُرجع إلى المرجع عند الحاجة إلى اللفظ والتفصيل.',
                style: TextStyle(color: Color(0xFF718079), fontSize: 11, height: 1.7),
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.title, this.subtitle});
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        if (subtitle != null) ...[
          const SizedBox(height: 3),
          Text(subtitle!, style: const TextStyle(color: Color(0xFF718079), fontSize: 12)),
        ],
      ],
    );
  }
}

class MetricCard extends StatelessWidget {
  const MetricCard({super.key, required this.value, required this.label, required this.icon});
  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5E1D7)),
        boxShadow: const [
          BoxShadow(color: Color(0x0D123F43), blurRadius: 14, offset: Offset(0, 5)),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: gold, size: 21),
          const SizedBox(height: 5),
          Text(value, style: const TextStyle(color: forest, fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 2),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF6B8090), fontSize: 10)),
        ],
      ),
    );
  }
}

class PrimaryActionCard extends StatelessWidget {
  const PrimaryActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.accent = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: accent ? forest : Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: accent ? Colors.white.withValues(alpha: .1) : goldSoft.withValues(alpha: .45),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: accent ? goldSoft : forest, size: 25),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(color: accent ? Colors.white : forest, fontWeight: FontWeight.w800, fontSize: 15)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: TextStyle(color: accent ? Colors.white70 : const Color(0xFF6B8090), fontSize: 11, height: 1.5)),
                  ],
                ),
              ),
              Icon(Icons.arrow_back_ios_new_rounded, size: 17, color: accent ? goldSoft : gold),
            ],
          ),
        ),
      ),
    );
  }
}

class IndexTab extends StatefulWidget {
  const IndexTab({
    super.key,
    required this.favorites,
    required this.onOpenSection,
    required this.onToggleFavorite,
  });

  final Set<String> favorites;
  final ValueChanged<StudySection> onOpenSection;
  final ValueChanged<String> onToggleFavorite;

  @override
  State<IndexTab> createState() => _IndexTabState();
}

class _IndexTabState extends State<IndexTab> {
  String _query = '';
  String _group = 'الكل';

  @override
  Widget build(BuildContext context) {
    final filtered = studySections.where((section) {
      final query = _query.trim();
      final matchesQuery = query.isEmpty || section.title.contains(query) || section.summary.contains(query);
      final matchesGroup = _group == 'الكل' || section.group == _group;
      return matchesQuery && matchesGroup;
    }).toList();

    return CustomScrollView(
      slivers: [
        const SliverAppBar(pinned: true, title: Text('فهرس الكتاب')),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              TextField(
                textDirection: TextDirection.rtl,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'ابحث عن موضوع في الكتاب...',
                  prefixIcon: const Icon(Icons.search, color: forest),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 12),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'الكل', label: Text('الكل')),
                  ButtonSegment(value: 'الجانب العملي', label: Text('العملي')),
                  ButtonSegment(value: 'الجانب النظري', label: Text('النظري')),
                ],
                selected: {_group},
                onSelectionChanged: (value) => setState(() => _group = value.first),
                showSelectedIcon: false,
                style: const ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  textStyle: WidgetStatePropertyAll(TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Expanded(child: SectionHeading(title: 'جميع موضوعات الدليل')),
                  Text(filtered.length.toString() + ' موضوع', style: const TextStyle(color: Color(0xFF6B8090), fontSize: 12)),
                ],
              ),
              const SizedBox(height: 10),
              if (filtered.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: Text('لا توجد نتائج مطابقة للبحث.')),
                ),
              ...filtered.map(
                (section) => Padding(
                  padding: const EdgeInsets.only(bottom: 9),
                  child: SectionTile(
                    section: section,
                    isFavorite: widget.favorites.contains(section.id),
                    onTap: () => widget.onOpenSection(section),
                    onFavorite: () => widget.onToggleFavorite(section.id),
                  ),
                ),
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class SectionTile extends StatelessWidget {
  const SectionTile({
    super.key,
    required this.section,
    required this.onTap,
    this.isFavorite = false,
    this.onFavorite,
  });

  final StudySection section;
  final VoidCallback onTap;
  final bool isFavorite;
  final VoidCallback? onFavorite;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      elevation: 0.5,
      shadowColor: const Color(0x14173B55),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(color: goldSoft.withValues(alpha: .42), borderRadius: BorderRadius.circular(13)),
                child: Icon(section.group == 'الجانب العملي' ? Icons.pan_tool_alt_outlined : Icons.menu_book_rounded, color: forest),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(section.title, style: const TextStyle(color: forest, fontWeight: FontWeight.w800, fontSize: 14)),
                    const SizedBox(height: 3),
                    Text(section.group + ' • صفحات ' + section.pages, style: const TextStyle(color: Color(0xFF6B8090), fontSize: 10)),
                  ],
                ),
              ),
              if (onFavorite != null)
                IconButton(
                  tooltip: isFavorite ? 'إزالة من المحفوظات' : 'حفظ في المفضلة',
                  onPressed: onFavorite,
                  icon: Icon(isFavorite ? Icons.bookmark : Icons.bookmark_border, color: isFavorite ? gold : const Color(0xFF8394A2)),
                )
              else
                const Icon(Icons.chevron_left_rounded, color: gold),
            ],
          ),
        ),
      ),
    );
  }
}

class SectionScreen extends StatelessWidget {
  const SectionScreen({
    super.key,
    required this.section,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onStartQuiz,
  });

  final StudySection section;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final VoidCallback onStartQuiz;

  @override
  Widget build(BuildContext context) {
    final count = questionBank.where((q) => q.sectionId == section.id).length;
    return Scaffold(
      appBar: AppBar(
        title: Text(section.title, style: const TextStyle(fontSize: 17)),
        actions: [
          IconButton(
            tooltip: isFavorite ? 'إزالة من المحفوظات' : 'إضافة للمحفوظات',
            onPressed: onToggleFavorite,
            icon: Icon(isFavorite ? Icons.bookmark : Icons.bookmark_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [forest, forestLight],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(section.group, style: const TextStyle(color: goldSoft, fontSize: 11, fontWeight: FontWeight.w700)),
                const SizedBox(height: 7),
                Text(section.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
                const SizedBox(height: 8),
                Text('موضع الموضوع في الكتاب: الصفحات ' + section.pages, style: const TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('خلاصة الموضوع', style: TextStyle(color: forest, fontSize: 18, fontWeight: FontWeight.w900)),
          const SizedBox(height: 7),
          Text(section.summary, style: const TextStyle(color: ink, fontSize: 15, height: 1.9)),
          const SizedBox(height: 18),
          const Text('النقاط الأساسية', style: TextStyle(color: forest, fontSize: 18, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          ...section.points.asMap().entries.map(
            (entry) => Container(
              margin: const EdgeInsets.only(bottom: 9),
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 27,
                    height: 27,
                    decoration: const BoxDecoration(color: goldSoft, shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: Text((entry.key + 1).toString(), style: const TextStyle(color: forest, fontWeight: FontWeight.w900, fontSize: 12)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(entry.value, style: const TextStyle(height: 1.8, color: ink, fontSize: 14))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          PrimaryActionCard(
            icon: Icons.quiz_outlined,
            title: 'اختبر نفسك في هذا الموضوع',
            subtitle: count == 0 ? 'لا توجد أسئلة مضافة لهذا الموضوع بعد' : count.toString() + ' أسئلة تدريبية مرتبطة به',
            onTap: count == 0 ? () {} : onStartQuiz,
            accent: true,
          ),
          const SizedBox(height: 14),
          const Text(
            'المادة المعروضة هنا خلاصة تعليمية بالمعنى اعتماداً على الكتاب، وليست بديلاً عن الرجوع إلى نص المسألة في المصدر عند الحاجة إلى التفصيل.',
            style: TextStyle(color: Color(0xFF6B8090), fontSize: 11, height: 1.7),
          ),
        ],
      ),
    );
  }
}

class QuizTab extends StatelessWidget {
  const QuizTab({super.key, required this.bestScore, required this.onStartQuiz});
  final int bestScore;
  final ValueChanged<String?> onStartQuiz;

  @override
  Widget build(BuildContext context) {
    final groups = studySections
        .map((section) => MapEntry(section, questionBank.where((q) => q.sectionId == section.id).length))
        .where((entry) => entry.value > 0)
        .toList();

    return CustomScrollView(
      slivers: [
        const SliverAppBar(pinned: true, title: Text('الاختبارات')),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [forest, forestLight]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.workspace_premium_outlined, color: goldSoft, size: 28),
                    const SizedBox(height: 10),
                    const Text('الاختبار الشامل', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 5),
                    Text('جميع الأسئلة التدريبية من أبواب الكتاب • ' + questionBank.length.toString() + ' سؤالاً', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () => onStartQuiz(null),
                        style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: forest, padding: const EdgeInsets.symmetric(vertical: 13)),
                        child: const Text('ابدأ الاختبار الشامل', style: TextStyle(fontWeight: FontWeight.w900)),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text('أفضل نتيجة محفوظة: ' + bestScore.toString() + ' / ' + questionBank.length.toString(), style: const TextStyle(color: goldSoft, fontSize: 11)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const SectionHeading(title: 'اختبارات حسب الموضوع', subtitle: 'اختر باباً لمراجعة أسئلته بشكل مستقل'),
              const SizedBox(height: 10),
              ...groups.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 9),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(15),
                      onTap: () => onStartQuiz(entry.key.id),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            const Icon(Icons.edit_note_rounded, color: gold, size: 25),
                            const SizedBox(width: 10),
                            Expanded(child: Text(entry.key.title, style: const TextStyle(color: forest, fontWeight: FontWeight.w800, fontSize: 13))),
                            Text(entry.value.toString() + ' سؤال', style: const TextStyle(color: Color(0xFF6B8090), fontSize: 11)),
                            const SizedBox(width: 5),
                            const Icon(Icons.chevron_left_rounded, color: gold),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'تنبيه: أسئلة هذا القسم تدريبية صيغت من موضوعات الكتاب؛ فالنسخة المصوّرة المرفوعة لا تتضمن بنك أسئلة مستقلّاً أو أسئلة اختيار من متعدد جاهزة.',
                style: TextStyle(color: Color(0xFF6B8090), fontSize: 11, height: 1.8),
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.questions,
    required this.title,
    required this.onFinished,
  });

  final List<PracticeQuestion> questions;
  final String title;
  final ValueChanged<int> onFinished;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  final Map<int, int> _answers = {};
  bool _finished = false;

  int get _score => _answers.entries.where((entry) => widget.questions[entry.key].answer == entry.value).length;
  PracticeQuestion get _question => widget.questions[_index];
  int? get _selected => _answers[_index];

  void _select(int value) {
    if (_selected != null || _finished) return;
    setState(() => _answers[_index] = value);
  }

  void _next() {
    if (_selected == null) return;
    if (_index < widget.questions.length - 1) {
      setState(() => _index++);
    } else {
      setState(() => _finished = true);
      widget.onFinished(_score);
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _answers.clear();
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) return _buildResult(context);

    final progress = (_index + 1) / widget.questions.length;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title, style: const TextStyle(fontSize: 15))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: const Color(0xFFE8E5DC),
                    color: gold,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text((_index + 1).toString() + ' / ' + widget.questions.length.toString(), style: const TextStyle(color: forest, fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: forest, borderRadius: BorderRadius.circular(18)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('السؤال ' + (_index + 1).toString(), style: const TextStyle(color: goldSoft, fontWeight: FontWeight.w700, fontSize: 12)),
                const SizedBox(height: 9),
                Text(_question.prompt, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, height: 1.8, fontSize: 18)),
              ],
            ),
          ),
          const SizedBox(height: 15),
          ..._question.options.asMap().entries.map((entry) {
            final isChosen = _selected == entry.key;
            final isCorrect = _question.answer == entry.key;
            Color border = const Color(0xFFE5E1D7);
            Color fill = Colors.white;
            if (_selected != null && isCorrect) {
              border = const Color(0xFF4A9A70);
              fill = const Color(0xFFE7F5F2);
            } else if (isChosen && !isCorrect) {
              border = const Color(0xFFC46A58);
              fill = const Color(0xFFFFF1E9);
            }
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                borderRadius: BorderRadius.circular(15),
                onTap: () => _select(entry.key),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
                  decoration: BoxDecoration(
                    color: fill,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: border, width: 1.3),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: goldSoft.withValues(alpha: .6), shape: BoxShape.circle),
                        child: Text(const ['أ', 'ب', 'ج'][entry.key], style: const TextStyle(color: forest, fontWeight: FontWeight.w900)),
                      ),
                      const SizedBox(width: 11),
                      Expanded(child: Text(entry.value, style: const TextStyle(color: ink, height: 1.6, fontSize: 14))),
                      if (_selected != null && isCorrect) const Icon(Icons.check_circle, color: Color(0xFF37835C)),
                      if (isChosen && !isCorrect) const Icon(Icons.cancel, color: Color(0xFFC46A58)),
                    ],
                  ),
                ),
              ),
            );
          }),
          if (_selected != null) ...[
            const SizedBox(height: 2),
            Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(color: const Color(0xFFEDF4F7), borderRadius: BorderRadius.circular(14)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _selected == _question.answer ? 'إجابة صحيحة' : 'الإجابة الصحيحة: ' + _question.options[_question.answer],
                    style: TextStyle(
                      color: _selected == _question.answer ? const Color(0xFF28734D) : const Color(0xFF9A553E),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(_question.explanation, style: const TextStyle(color: ink, fontSize: 12, height: 1.7)),
                  const SizedBox(height: 4),
                  Text('موضع المراجعة: ص ' + _question.page + ' من الكتاب', style: const TextStyle(color: Color(0xFF6B8090), fontSize: 10)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _next,
                style: FilledButton.styleFrom(backgroundColor: forest, padding: const EdgeInsets.symmetric(vertical: 14)),
                child: Text(_index == widget.questions.length - 1 ? 'عرض النتيجة' : 'السؤال التالي'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResult(BuildContext context) {
    final percent = (_score / widget.questions.length * 100).round();
    final wrong = widget.questions.asMap().entries.where((entry) => _answers[entry.key] != entry.value.answer).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('نتيجة الاختبار')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [forest, forestLight],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                const Icon(Icons.emoji_events_rounded, color: goldSoft, size: 48),
                const SizedBox(height: 12),
                const Text('أحسنت، انتهى الاختبار', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
                const SizedBox(height: 14),
                Text(_score.toString() + ' من ' + widget.questions.length.toString(), style: const TextStyle(color: goldSoft, fontSize: 34, fontWeight: FontWeight.w900)),
                Text(percent.toString() + '٪', style: const TextStyle(color: Colors.white70, fontSize: 15)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(child: MetricCard(value: _score.toString(), label: 'إجابات صحيحة', icon: Icons.check_circle_outline)),
              const SizedBox(width: 10),
              Expanded(child: MetricCard(value: wrong.length.toString(), label: 'تحتاج مراجعة', icon: Icons.refresh_rounded)),
            ],
          ),
          const SizedBox(height: 18),
          const Text('مراجعة الإجابات غير الصحيحة', style: TextStyle(color: forest, fontWeight: FontWeight.w900, fontSize: 17)),
          const SizedBox(height: 10),
          if (wrong.isEmpty) const Text('ممتاز! أجبت عن جميع الأسئلة بشكل صحيح.'),
          ...wrong.map((entry) => Container(
            margin: const EdgeInsets.only(bottom: 9),
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.value.prompt, style: const TextStyle(color: forest, fontWeight: FontWeight.w800, height: 1.6)),
                const SizedBox(height: 6),
                Text('الصحيح: ' + entry.value.options[entry.value.answer], style: const TextStyle(color: Color(0xFF28734D), fontSize: 12)),
                Text('المصدر: ص ' + entry.value.page, style: const TextStyle(color: Color(0xFF6B8090), fontSize: 10)),
              ],
            ),
          )),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _restart,
            icon: const Icon(Icons.refresh),
            label: const Text('إعادة الاختبار'),
            style: FilledButton.styleFrom(backgroundColor: forest, padding: const EdgeInsets.symmetric(vertical: 14)),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('العودة إلى التطبيق', style: TextStyle(color: forest, fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }
}

class MoreTab extends StatelessWidget {
  const MoreTab({
    super.key,
    required this.favorites,
    required this.onOpenSection,
    required this.onOpenPages,
  });
  final Set<String> favorites;
  final ValueChanged<StudySection> onOpenSection;
  final VoidCallback onOpenPages;

  @override
  Widget build(BuildContext context) {
    final saved = studySections.where((section) => favorites.contains(section.id)).toList();
    return CustomScrollView(
      slivers: [
        const SliverAppBar(pinned: true, title: Text('المزيد')),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const BookCoverCard(height: 210),
              const SizedBox(height: 18),
              PrimaryActionCard(
                icon: Icons.view_list_rounded,
                title: 'دليل صفحات الملف',
                subtitle: 'مراجعة الصفحات الـ٢٥ صفحةً صفحةً، بما فيها الصفحات التمهيدية والفهرس',
                onTap: onOpenPages,
              ),
              const SizedBox(height: 10),
              PrimaryActionCard(
                icon: Icons.info_outline,
                title: 'عن الكتاب والتطبيق',
                subtitle: 'بيانات المصدر ومقدمة الدليل',
                onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const AboutScreen())),
              ),
              const SizedBox(height: 18),
              const SectionHeading(title: 'الموضوعات المحفوظة'),
              const SizedBox(height: 9),
              if (saved.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(18),
                  child: Text('لم تحفظ أي موضوع بعد. استخدم علامة الحفظ بجانب الموضوع في الفهرس.'),
                ),
              ...saved.map((section) => Padding(
                padding: const EdgeInsets.only(bottom: 9),
                child: SectionTile(section: section, onTap: () => onOpenSection(section)),
              )),
            ]),
          ),
        ),
      ],
    );
  }
}

class PageGuideScreen extends StatefulWidget {
  const PageGuideScreen({super.key});

  @override
  State<PageGuideScreen> createState() => _PageGuideScreenState();
}

class _PageGuideScreenState extends State<PageGuideScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = bookPageNotes.where((page) {
      final q = _query.trim();
      if (q.isEmpty) return true;
      return page.title.contains(q) ||
          page.summary.contains(q) ||
          page.printedPage.contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('دليل صفحات الملف')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: TextField(
              textDirection: TextDirection.rtl,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'ابحث في عنوان أو ملخص الصفحة...',
                prefixIcon: const Icon(Icons.search, color: forest),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'مراجعة جميع صفحات الملف',
                    style: TextStyle(
                      color: forest,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                ),
                Text(
                  '${filtered.length} / ${bookPageNotes.length}',
                  style: const TextStyle(
                    color: Color(0xFF6B8090),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final page = filtered[index];
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: const Color(0xFFE0E6DF)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 43,
                        height: 48,
                        decoration: BoxDecoration(
                          color: forest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              page.pdfPage.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const Text(
                              'PDF',
                              style: TextStyle(
                                color: goldSoft,
                                fontSize: 8,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              page.title,
                              style: const TextStyle(
                                color: forest,
                                fontWeight: FontWeight.w900,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'رقم الصفحة المطبوع: ${page.printedPage}',
                              style: const TextStyle(
                                color: gold,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              page.summary,
                              style: const TextStyle(
                                color: ink,
                                fontSize: 12,
                                height: 1.7,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('عن التطبيق')),
      body: ListView(
        padding: const EdgeInsets.all(17),
        children: [
          const BookCoverCard(height: 275),
          const SizedBox(height: 20),
          const Text('المعين في اختبار المتقدمين للتعيين', style: TextStyle(color: forest, fontWeight: FontWeight.w900, fontSize: 20, height: 1.6)),
          const SizedBox(height: 8),
          const Text(
            'أُعدّ الكتاب في قسم الشؤون الدينية – شعبة التبليغ الديني، ونُشر عن العتبة العباسية المقدسة. تذكر صفحة بيانات النشر أنه الطبعة الأولى، سنة الطبع ١٤٤٦هـ / ٢٠٢٥م، وعدد النسخ ٣٠٠٠، وقياسه ١٤٫٨ × ٢١ سم. ويظهر في بيانات المصدر البريد الإلكتروني religious@alkafeel.net.',
            style: TextStyle(color: ink, height: 1.9),
          ),
          const SizedBox(height: 8),
          const Text(
            'النسخة التي تمت مراجعتها هنا تتكون من ٢٥ صفحة PDF مصوّرة؛ وفيها صفحات الغلاف والعنوان والنشر والمقدمة، ثم متن الكتاب، وصفحة بيضاء، وفهرس المحتويات في الصفحة الأخيرة.',
            style: TextStyle(color: ink, height: 1.9),
          ),
          const SizedBox(height: 14),
          const Text('منهج التطبيق', style: TextStyle(color: forest, fontWeight: FontWeight.w900, fontSize: 17)),
          const SizedBox(height: 7),
          const Text(
            'تم تنظيم فهرس الموضوعات على وفق ترتيب الكتاب: الجانب العملي ثم الجانب النظري. كما أضيفت أسئلة تدريبية من صياغة التطبيق، مستندة إلى المعلومات الواردة في الأبواب، مع بيان الصفحة التي يُراجع فيها موضوع السؤال.',
            style: TextStyle(color: ink, height: 1.9),
          ),
          const SizedBox(height: 14),
          const Text('تنبيه مهم', style: TextStyle(color: forest, fontWeight: FontWeight.w900, fontSize: 17)),
          const SizedBox(height: 7),
          const Text(
            'النسخة المصوّرة المرفوعة من الكتاب دليل موضوعات وشرح، وليست مجموعة أسئلة امتحانية جاهزة. لذلك فإن بنك الأسئلة هنا تدريبي ومشتق من أبواب الدليل، ولا يُنسب إلى الكتاب على أنه نص أسئلته الأصلية. الشروح في التطبيق موجزة بالمعنى، ويُرجع إلى المصدر للتحقق من التفصيل والعبارة.',
            style: TextStyle(color: ink, height: 1.9),
          ),
          const Text('نطاق التغطية', style: TextStyle(color: forest, fontWeight: FontWeight.w900, fontSize: 17)),
          const SizedBox(height: 7),
          const Text(
            'يتضمن التطبيق تمهيد الكتاب، أبوابه العملية السبعة، أبوابه النظرية الأربعة عشر، ودليلاً لصفحات ملف PDF الخمس والعشرين، بما فيها الصفحات التمهيدية والبيضاء وصفحة المحتويات. بعض العناوين في فهرس المصدر أوسع من الجدول المطبوع؛ وقد وضع التطبيق تنبيهاً عند المواضع التي لم يقدم فيها الجدول تفصيلاً إضافياً.',
            style: TextStyle(color: ink, height: 1.9),
          ),
          const SizedBox(height: 16),
          const Divider(),
          const Text('الإصدار 1.1.0 • build 5', style: TextStyle(color: Color(0xFF78857F), fontSize: 11)),
        ],
      ),
    );
  }
}

StudySection sectionById(String id) {
  return studySections.firstWhere((section) => section.id == id);
}
