import 'package:flutter/material.dart';

void main() => runApp(const CareerMapApp());

enum AppLang { ar, en, es, fr }

enum NavTab { directory, assessments, library, community }

// 1. الألوان والثوابت البصرية (هوية جامعية واضحة)
class CareerTheme {
  static const navy = Color(0xFF0F294A);
  static const blue = Color(0xFF1D4ED8);
  static const gold = Color(0xFFC59B27);
  static const bg = Color(0xFFF8FAFC);
  static const card = Colors.white;
}

// 2. نماذج البيانات الأساسية (تخصصات، اختبارات، كتب، تعليقات)
class MajorTrack {
  final String id;
  final String domain;
  final bool isUniversity;
  final Map<AppLang, String> title;
  final Map<AppLang, String> summary;

  const MajorTrack({
    required this.id,
    required this.domain,
    required this.isUniversity,
    required this.title,
    required this.summary,
  });
}

class AssessmentBank {
  // مولّد الأسئلة الـ 20 لكل اختبار (بدلاً من تكرار 60 سؤالاً يدوياً)
  static List<String> questionsFor(String quizId, AppLang lang) {
    return List.generate(20, (i) => '${quizId}_${lang.name}_q${i + 1}');
  }
}

class LibraryBook {
  final Map<AppLang, String> title;
  final Map<AppLang, String> author;
  final Map<AppLang, String> takeaway;

  const LibraryBook({
    required this.title,
    required this.author,
    required this.takeaway,
  });
}

class GuardedComment {
  final String senderType; // طالب / ولي أمر / جامعة
  final String author;
  final String text;

  const GuardedComment({
    required this.senderType,
    required this.author,
    required this.text,
  });
}

// 3. أداة الحماية والتنويهات (عدم الضمان 100% + فلترة التعليقات)
class GovernanceGuard {
  static const Map<AppLang, String> accuracyDisclaimer = {
    AppLang.ar:
        'تنويه: النتائج استرشادية لمساعدتك في الاستكشاف وليست مضمونة أو صحيحة بنسبة 100% بسبب احتمال سوء فهم الأسئلة أو عدم دقة الإجابات.',
    AppLang.en:
        'Note: Results are guidance aids and are not 100% guaranteed due to possible misread questions or imprecise answers.',
    AppLang.es:
        'Nota: Los resultados son orientativos y no están garantizados al 100%.',
    AppLang.fr:
        'Note : Les résultats sont indicatifs et ne sont pas garantis à 100%.',
  };

  static bool isCommentClean(String input) {
    final clean = input.trim().toLowerCase();
    if (clean.length < 8) return false;
    final hasLinkOrPhone = RegExp(r'(http|www\.|\.com|\+?\d{8,})').hasMatch(clean);
    if (hasLinkOrPhone) return false;

    const blocked = ['غبي', 'تافه', 'حقير', 'stupid', 'idiot'];
    return !blocked.any((word) => clean.contains(word));
  }
}

// 4. التطبيق الرئيسي وإدارة التبويبات واللغة
class CareerMapApp extends StatefulWidget {
  const CareerMapApp({super.key});

  @override
  State<CareerMapApp> createState() => _CareerMapAppState();
}

class _CareerMapAppState extends State<CareerMapApp> {
  AppLang lang = AppLang.ar;
  NavTab activeTab = NavTab.directory;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: CareerTheme.bg,
        colorScheme: ColorScheme.fromSeed(seedColor: CareerTheme.navy),
        useMaterial3: true,
      ),
      home: Directionality(
        textDirection: lang == AppLang.ar ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: CareerTheme.navy,
            foregroundColor: Colors.white,
            title: const Text('CareerMap | مساري واضح'),
            actions: [
              DropdownButton<AppLang>(
                value: lang,
                dropdownColor: CareerTheme.navy,
                style: const TextStyle(color: Colors.white),
                underline: const SizedBox.shrink(),
                items: AppLang.values
                    .map((l) => DropdownMenuItem(value: l, child: Text(l.name.toUpperCase())))
                    .toList(),
                onChanged: (v) => setState(() => lang = v ?? AppLang.ar),
              ),
              const SizedBox(width: 12),
            ],
          ),
          body: Column(
            children: [
              _TabBar(
                activeTab: activeTab,
                onSelect: (tab) => setState(() => activeTab = tab),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  GovernanceGuard.accuracyDisclaimer[lang]!,
                  style: const TextStyle(fontSize: 12.5, color: Color(0xFF78350F)),
                ),
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: _buildCurrentTab(lang),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentTab(AppLang lang) {
    switch (activeTab) {
      case NavTab.directory:
        return const _DirectoryView();
      case NavTab.assessments:
        return const _AssessmentsView();
      case NavTab.library:
        return const _LibraryView();
      case NavTab.community:
        return const _CommunityView();
    }
  }
}

// 5. مكونات الواجهة المنفصلة (كل قسم في Widget مستقل وسهل التعديل)
class _TabBar extends StatelessWidget {
  final NavTab activeTab;
  final ValueChanged<NavTab> onSelect;

  const _TabBar({required this.activeTab, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final labels = {
      NavTab.directory: 'التخصصات والمسارات',
      NavTab.assessments: 'الاختبارات (3)',
      NavTab.library: 'المكتبة',
      NavTab.community: 'التعليقات والمرجعيات',
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: NavTab.values.map((tab) {
          final selected = tab == activeTab;
          return Padding(
            padding: const EdgeInsets.only(inlinePadding: 8) as EdgeInsetsGeometry? ??
                const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              label: Text(labels[tab]!),
              selected: selected,
              onSelected: (_) => onSelect(tab),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _DirectoryView extends StatelessWidget {
  const _DirectoryView();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        ListTile(
          tileColor: CareerTheme.card,
          title: Text('إدارة الأعمال، المحاسبة، التمويل، التسويق، والقانون'),
          subtitle: Text('تخصصات جامعية + الهندسات والعلوم الصحية والحرف والزراعة العملية'),
        ),
      ],
    );
  }
}

class _AssessmentsView extends StatelessWidget {
  const _AssessmentsView();

  @override
  Widget build(BuildContext context) {
    const quizzes = [
      '1. اختبار المجال الدراسي (20 سؤالاً)',
      '2. اختبار المسارات الحرفية والعملية (20 سؤالاً)',
      '3. اختبار أسلوب العمل والبيئة المفضلة (20 سؤالاً)',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: quizzes
          .map((q) => Card(child: ListTile(title: Text(q))))
          .toList(),
    );
  }
}

class _LibraryView extends StatelessWidget {
  const _LibraryView();

  @override
  Widget build(BuildContext context) {
    const books = [
      'العادات السبع للناس الأكثر فعالية — ستيفن كوفي',
      'الأب الغني والأب الفقير — روبرت كيوساكي',
      'الرجال من المريخ والنساء من الزهرة — جون غراي',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: books.map((b) => Card(child: ListTile(title: Text(b)))).toList(),
    );
  }
}

class _CommunityView extends StatelessWidget {
  const _CommunityView();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Card(
          child: ListTile(
            title: Text('آراء الطلاب وأولياء الأمور والجامعات (محمية ومفلترة)'),
            subtitle: Text('المرجعيات: نموذج هولاند (RIASEC)، مفاهيم O*NET، ومعايير NCDA'),
          ),
        ),
      ],
    );
  }
}
