import 'package:flutter/material.dart';

void main() {
  runApp(const CareerMapApp());
}

enum AppLang { ar, en, es, fr }

enum NavSection { majors, quizzes, library, community }

const Color kNavy = Color(0xFF0F294A);
const Color kBlue = Color(0xFF1D4ED8);
const Color kGold = Color(0xFFC59B27);
const Color kBg = Color(0xFFF8FAFC);

class CareerMapApp extends StatefulWidget {
  const CareerMapApp({super.key});

  @override
  State<CareerMapApp> createState() => _CareerMapAppState();
}

class _CareerMapAppState extends State<CareerMapApp> {
  AppLang lang = AppLang.ar;
  NavSection section = NavSection.majors;

  String selectedDomain = 'all';
  String searchText = '';
  final TextEditingController _searchController = TextEditingController();

  int? activeQuizIndex;
  int questionStep = 0;
  final quizAnswers = <String>[];

  String senderRole = 'طالب';
  final TextEditingController _authorController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();
  String? commentFeedback;
  bool commentAccepted = false;

  final commentsList = [
    {
      'role': 'طالب',
      'author': 'مشارك تجريبي',
      'text': 'الدليل يساعد على مقارنة التخصصات الجامعية والمسارات العملية بوضوح.',
    },
    {
      'role': 'ولي أمر',
      'author': 'ولي أمر',
      'text': 'وجود تنويه أن النتائج استرشادية وليست مضمونة 100% خطوة واقعية ومهمة.',
    },
    {
      'role': 'جامعة',
      'author': 'جهة إرشاد أكاديمي',
      'text': 'الربط بين التخصصات الجامعية والمهارات والمرجعيات يخدم الطلبة في بداية القرار.',
    },
  ];

  static const domainLabelsAr = {
    'all': 'الكل',
    'business': 'الأعمال والمحاسبة والتمويل والتسويق',
    'law': 'القانون',
    'tech': 'التقنية والحوسبة',
    'engineering': 'الهندسة والعمارة',
    'health': 'العلوم الصحية',
    'crafts': 'الفنون والحرف والنجارة والسباكة والخياطة والزراعة العملية',
  };

  static const majorsData = [
    {
      'id': 'biz',
      'domain': 'business',
      'type': 'تخصص جامعي',
      'title': 'إدارة الأعمال، المحاسبة، التمويل، والتسويق',
      'summary':
          'يدرس تنظيم المؤسسات واتخاذ القرار الإداري، وإعداد وتدقيق القوائم المالية والضرائب، وتقييم الاستثمارات وإدارة المخاطر، وفهم الأسواق وسلوك المستهلك وبناء القيمة.',
      'courses':
          'مبادئ الإدارة، المحاسبة المالية والتكاليف، التمويل المؤسسي، التسويق وأبحاث السوق.',
      'advice':
          'اربط الفهم النظري للإدارة والمحاسبة والتمويل والتسويق بتحليل الحالات الواقعية وحساب التكلفة والعائد بهدوء.',
    },
    {
      'id': 'law',
      'domain': 'law',
      'type': 'تخصص جامعي',
      'title': 'القانون والدراسات القانونية',
      'summary':
          'يركّز على قراءة النصوص التشريعية والسوابق القانونية، وفهم الحقوق والالتزامات والعقود، وبناء الحجج القانونية المنضبطة وحل المنازعات وفق الأنظمة.',
      'courses':
          'المدخل إلى القانون، القانون المدني والعقود، القانون الدستوري والإداري، القانون التجاري والجزائي.',
      'advice':
          'تدرّب على قراءة النصوص والبنود بدقة وكتابة حجج متماسكة، مع مراعاة اختلاف الأنظمة والتراخيص المهنية.',
    },
    {
      'id': 'tech',
      'domain': 'tech',
      'type': 'تخصص جامعي',
      'title': 'علوم الحاسب والأنظمة التقنية',
      'summary':
          'يعالج أسس الحوسبة والخوارزميات وهياكل البيانات وتطوير البرمجيات وقواعد البيانات والشبكات وأمن المعلومات.',
      'courses':
          'البرمجة وهياكل البيانات، الخوارزميات، نظم التشغيل وقواعد البيانات، الشبكات والأمن السيبراني.',
      'advice':
          'ركّز على فهم المنطق وتقسيم المشكلة واختبار الحالات المختلفة في مشاريع عملية صغيرة.',
    },
    {
      'id': 'eng',
      'domain': 'engineering',
      'type': 'تخصص هندسي جامعي',
      'title': 'الهندسة الكهربائية، الهندسة المعمارية، والهندسة الزراعية',
      'summary':
          'يطبّق الرياضيات والفيزياء والتصميم الفراغي والعلوم البيئية في الأنظمة الكهربائية والطاقة، وتصميم المباني والفراغات، وأنظمة الري والتربة والمحاصيل.',
      'courses':
          'الرياضيات والفيزياء الهندسية، الدوائر الكهربائية أو استوديو العمارة، الهيدروليكا والري والتربة.',
      'advice':
          'قوِّ الأساس الرياضي والعلمي، وفرّق بين الدراسة الهندسية الجامعية وبين الأعمال الحرفية أو الزراعة العملية اليومية.',
    },
    {
      'id': 'health',
      'domain': 'health',
      'type': 'تخصص صحي جامعي',
      'title': 'الطب والصيدلة والعلوم الحيوية',
      'summary':
          'يبحث في وظائف الجسم والأمراض والأدوية والتحاليل الحيوية والتفكير السريري والوقاية ورعاية المرضى.',
      'courses':
          'التشريح ووظائف الأعضاء، الكيمياء الحيوية والأحياء الدقيقة، علم الأدوية، المهارات السريرية وأخلاقيات المهنة.',
      'advice':
          'تتطلب هذه المسارات صبراً واستمرارية في التحصيل العلمي والمخبري مع الالتزام بالضوابط المهنية.',
    },
    {
      'id': 'crafts',
      'domain': 'crafts',
      'type': 'مسار حرفي وعملي',
      'title':
          'الفنون التشكيلية والحرف، النجارة والتمديدات والسباكة، الخياطة، والزراعة العملية',
      'summary':
          'يركّز على التطبيق المباشر في الرسم والخزف والحرف اليدوية، وأعمال الخشب والتمديدات الكهربائية والسباكة، وتفصيل وخياطة الملابس، وتجهيز التربة والري ورعاية المحاصيل.',
      'courses':
          'السلامة والقياس واستخدام العدد، النجارة والتمديدات والسباكة، البترون والخياطة، الزراعة العملية ورعاية المحاصيل.',
      'advice':
          'التزم دائماً بإجراءات السلامة وفصل الكهرباء أو المياه قبل العمل، وابدأ بتجارب صغيرة ومضبوطة بإشراف مناسب.',
    },
  ];

  static const quizMeta = [
    {
      'title': '1. اختبار المجال الدراسي (20 سؤالاً)',
      'desc':
          'يساعد على استكشاف الميول الدراسية في التخصصات الجامعية والهندسية والصحية والإدارية والمحاسبية والتمويلية والتسويقية والقانونية والتقنية.',
      'defaultTarget': 'business',
    },
    {
      'title': '2. اختبار المسارات الحرفية والعملية (20 سؤالاً)',
      'desc':
          'يساعد على استكشاف الميول التطبيقية والحرفية في الفنون والحرف، النجارة والتمديدات والسباكة، الخياطة، والزراعة العملية.',
      'defaultTarget': 'crafts',
    },
    {
      'title': '3. اختبار أسلوب العمل والبيئة المفضلة (20 سؤالاً)',
      'desc':
          'يركّز على طريقة حل المشكلات، طبيعة المهام اليومية، وتفضيل العمل التحليلي أو التنظيمي أو التواصلي أو العملي.',
      'defaultTarget': 'tech',
    },
  ];

  static const booksData = [
    {
      'title': 'العادات السبع للناس الأكثر فعالية',
      'author': 'ستيفن كوفي',
      'note':
          'يساعد الطالب على المبادرة، تحديد الأولويات، وتحمّل المسؤولية في الدراسة والحياة.',
    },
    {
      'title': 'الأب الغني والأب الفقير',
      'author': 'روبرت كيوساكي',
      'note':
          'يقرّب مفاهيم الثقافة المالية، الفرق بين الأصول والالتزامات، والتفكير العملي في الموارد.',
    },
    {
      'title': 'الرجال من المريخ والنساء من الزهرة',
      'author': 'جون غراي',
      'note':
          'يعرّف باختلاف أساليب التعبير والتواصل وفهم الآخرين في الحياة والعمل.',
    },
    {
      'title': 'العادات الذرية',
      'author': 'جيمس كلير',
      'note':
          'يوضّح أثر التحسينات الصغيرة المنتظمة في بناء عادة دراسية أو عملية مستمرة.',
    },
    {
      'title': 'سيكولوجية المال',
      'author': 'مورغان هاوسل',
      'note':
          'يركّز على سلوك الإنسان تجاه المال والصبر والقرارات طويلة المدى.',
    },
    {
      'title': 'كيف تكسب الأصدقاء وتؤثر في الناس',
      'author': 'ديل كارنيغي',
      'note':
          'ينمّي مهارات الإنصات والاحترام وبناء علاقات إيجابية ومهنية.',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _authorController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  String _normalizeText(String input) {
    return input
        .toLowerCase()
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '')
        .replaceAll(RegExp(r'[أإآ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .trim();
  }

  String? _checkCommentGuard(String text) {
    final clean = text.trim();
    if (clean.length < 8) {
      return 'يرجى كتابة تعليق واضح لا يقل عن 8 أحرف.';
    }
    if (RegExp(
      r'(http://|https://|www\.|\.com|\.net|\+?\d{8,})',
      caseSensitive: false,
    ).hasMatch(clean)) {
      return 'تم منع التعليق لاحتوائه على روابط أو أرقام هواتف أو رسائل ترويجية.';
    }
    const blockedWords = [
      'غبي',
      'تافه',
      'حقير',
      'كلب',
      'حمار',
      'stupid',
      'idiot',
    ];
    final norm = _normalizeText(clean);
    for (final w in blockedWords) {
      if (norm.contains(_normalizeText(w))) {
        return 'تم منع التعليق لاحتوائه على ألفاظ غير لائقة.';
      }
    }
    return null;
  }

  void _addComment() {
    final rawText = _commentController.text;
    final err = _checkCommentGuard(rawText);
    setState(() {
      if (err != null) {
        commentAccepted = false;
        commentFeedback = err;
        return;
      }
      final author = _authorController.text.trim().isEmpty
          ? senderRole
          : _authorController.text.trim();
      commentsList.insert(0, {
        'role': senderRole,
        'author': author,
        'text': rawText.trim(),
      });
      _commentController.clear();
      commentAccepted = true;
      commentFeedback = 'تمت إضافة تعليقك بنجاح بعد اجتياز الفحص الأولي.';
    });
  }

  String _quizQuestionText(int quizIdx, int step) {
    final qNum = step + 1;
    if (quizIdx == 0) {
      return 'سؤال $qNum من 20 (اختبار المجال الدراسي): أي نشاط دراسي يشدّ اهتمامك أكثر عند قراءة مادة أو حل مسألة؟';
    } else if (quizIdx == 1) {
      return 'سؤال $qNum من 20 (اختبار المسارات الحرفية والعملية): كيف تفضّل تنفيذ المهام العملية أو الحرفية أو الزراعية؟';
    } else {
      return 'سؤال $qNum من 20 (اختبار أسلوب العمل والبيئة المفضلة): ما بيئة العمل وطريقة حل المشكلات الأقرب لطبيعتك؟';
    }
  }

  List> _quizOptionsFor(int quizIdx) {
    if (quizIdx == 1) {
      return [
        {
          'domain': 'crafts',
          'label':
              'العمل اليدوي في النجارة أو التمديدات أو السباكة مع الالتزام بالسلامة',
        },
        {
          'domain': 'crafts',
          'label':
              'التفصيل والخياطة أو الفنون التشكيلية والحرف اليدوية والاهتمام بالتفاصيل',
        },
        {
          'domain': 'crafts',
          'label':
              'الزراعة العملية ومتابعة التربة والري ونمو المحاصيل في الهواء الطلق أو البيوت المحمية',
        },
        {
          'domain': 'engineering',
          'label': 'الربط بين التطبيق العملي والهندسة والأنظمة التقنية',
        },
      ];
    }
    return [
      {
        'domain': 'business',
        'label': 'تحليل الأعمال والأرقام والمحاسبة والتمويل والتسويق',
      },
      {
        'domain': 'law',
        'label': 'قراءة النصوص والأنظمة والقانون وبناء الحجج والمنطق',
      },
      {
        'domain': 'tech',
        'label': 'البرمجة والحوسبة وحل المشكلات التقنية والبيانات',
      },
      {
        'domain': 'engineering',
        'label': 'الهندسة الكهربائية أو المعمارية أو الزراعية والتصميم',
      },
      {
        'domain': 'health',
        'label': 'العلوم الصحية والطب والصيدلة وفهم جسم الإنسان',
      },
      {
        'domain': 'crafts',
        'label':
            'المسارات الحرفية والعملية (الحرف، النجارة، السباكة، الخياطة، الزراعة العملية)',
      },
    ];
  }

  void _showMajorDetails(BuildContext context, Map<String, String> item) {
    final isRtl = lang == AppLang.ar;
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          title: Text(
            item['title'] ?? '',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: kNavy,
              fontSize: 17,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(item['summary'] ?? '', style: const TextStyle(height: 1.5)),
                const SizedBox(height: 12),
                const Text(
                  'محاور ومواد دراسية نموذجية:',
                  style: TextStyle(fontWeight: FontWeight.bold, color: kNavy),
                ),
                const SizedBox(height: 4),
                Text(item['courses'] ?? '', style: const TextStyle(height: 1.45)),
                const SizedBox(height: 12),
                const Text(
                  'إرشاد واستعداد عملي:',
                  style: TextStyle(fontWeight: FontWeight.bold, color: kNavy),
                ),
                const SizedBox(height: 4),
                Text(item['advice'] ?? '', style: const TextStyle(height: 1.45)),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('إغلاق'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = lang == AppLang.ar;

    final filteredMajors = majorsData.where((item) {
      final matchesDomain =
          selectedDomain == 'all' || item['domain'] == selectedDomain;
      if (!matchesDomain) return false;
      if (searchText.trim().isEmpty) return true;
      final q = searchText.trim().toLowerCase();
      final combined =
          '${item['title']} ${item['summary']} ${item['courses']}'.toLowerCase();
      return combined.contains(q);
    }).toList();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: kBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kNavy,
          primary: kNavy,
          secondary: kBlue,
        ),
        useMaterial3: true,
      ),
      home: Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: kNavy,
            foregroundColor: Colors.white,
            title: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: const Color(0xFF173A66),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: kGold, width: 1.3),
                  ),
                  child: const Icon(
                    Icons.explore_outlined,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CareerMap',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'مساري واضح — دليل التوجيه الأكاديمي والمهني',
                        style: TextStyle(fontSize: 11, color: Color(0xFFE2E8F0)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              DropdownButton<AppLang>(
                value: lang,
                dropdownColor: kNavy,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                underline: const SizedBox.shrink(),
                items: AppLang.values
                    .map(
                      (l) => DropdownMenuItem<AppLang>(
                        value: l,
                        child: Text(l.name.toUpperCase()),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => lang = v);
                },
              ),
              const SizedBox(width: 10),
            ],
          ),
          body: Column(
            children: [
              Container(height: 3, color: kGold),
              Container(
                color: Colors.white,
                width: double.infinity,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      _navChip(NavSection.majors, 'التخصصات والمسارات'),
                      const SizedBox(width: 8),
                      _navChip(NavSection.quizzes, 'الاختبارات (3 × 20)'),
                      const SizedBox(width: 8),
                      _navChip(NavSection.library, 'المكتبة'),
                      const SizedBox(width: 8),
                      _navChip(NavSection.community, 'التعليقات والمرجعيات'),
                    ],
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                color: const Color(0xFFFFFBEB),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: const Text(
                  'تنويه: نتائج الاختبارات والتوجيه استرشادية للمساعدة في اختيار الدراسة أو المسار المناسب، وليست مضمونة أو صحيحة بنسبة 100% لوجود نسبة خطأ محتملة بسبب سوء فهم الأسئلة أو عدم دقة الإجابات.',
                  style: TextStyle(fontSize: 12, color: Color(0xFF78350F), height: 1.4),
                ),
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 980),
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        if (section == NavSection.majors)
                          _buildMajorsView(filteredMajors),
                        if (section == NavSection.quizzes) _buildQuizzesView(),
                        if (section == NavSection.library) _buildLibraryView(),
                        if (section == NavSection.community) _buildCommunityView(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navChip(NavSection target, String label) {
    final selected = section == target;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) {
        setState(() {
          section = target;
          activeQuizIndex = null;
        });
      },
    );
  }

  Widget _buildMajorsView(List> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _searchController,
          onChanged: (v) => setState(() => searchText = v),
          decoration: InputDecoration(
            hintText:
                'ابحث عن إدارة الأعمال، المحاسبة، التمويل، التسويق، القانون، الهندسة، أو الحرف...',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: domainLabelsAr.entries
              .map(
                (e) => ChoiceChip(
                  label: Text(e.value),
                  selected: selectedDomain == e.key,
                  onSelected: (_) => setState(() => selectedDomain = e.key),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 14),
        ...items.map(
          (item) => Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${item['type'] ?? ''} — ${item['title'] ?? ''}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: kNavy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(item['summary'] ?? '', style: const TextStyle(height: 1.5)),
                  const SizedBox(height: 8),
                  Text(
                    'محاور ومواد نموذجية: ${item['courses'] ?? ''}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: kBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: OutlinedButton(
                      onPressed: () => _showMajorDetails(context, item),
                      child: const Text('تفاصيل المواد والإرشاد'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuizzesView() {
    if (activeQuizIndex != null) {
      final qIdx = activeQuizIndex!;
      if (questionStep < 20) {
        final opts = _quizOptionsFor(qIdx);
        return Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quizMeta[qIdx]['title'] ?? '',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: kNavy,
                  ),
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(value: (questionStep + 1) / 20),
                const SizedBox(height: 14),
                Text(
                  _quizQuestionText(qIdx, questionStep),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 12),
                ...opts.map(
                  (opt) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            quizAnswers.add(opt['domain'] ?? 'business');
                            questionStep++;
                          });
                        },
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(opt['label'] ?? ''),
                        ),
                      ),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => activeQuizIndex = null),
                  child: const Text('العودة إلى قائمة الاختبارات'),
                ),
              ],
            ),
          ),
        );
      } else {
        final counts = <String, int>{};
        for (final d in quizAnswers) {
          counts[d] = (counts[d] ?? 0) + 1;
        }
        var bestDomain = quizMeta[qIdx]['defaultTarget'] ?? 'business';
        var bestScore = -1;
        counts.forEach((k, v) {
          if (v > bestScore) {
            bestScore = v;
            bestDomain = k;
          }
        });

        return Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'نتيجة الاختبار (مؤشر استرشادي غير مضمون بنسبة 100%)',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: kNavy),
                ),
                const SizedBox(height: 10),
                Text(
                  'المجال أو المسار الأبرز بحسب إجاباتك: ${domainLabelsAr[bestDomain] ?? bestDomain}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: kBlue,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'تذكير: قد تتأثر النتيجة بنسبة خطأ بسبب عدم فهم بعض الأسئلة أو تغيّر الميول، وهي أداة مساعدة للاستكشاف وليست ضماناً قطعياً.',
                  style: TextStyle(fontSize: 13, color: Color(0xFF78350F)),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          selectedDomain = bestDomain;
                          section = NavSection.majors;
                          activeQuizIndex = null;
                        });
                      },
                      child: const Text('عرض التخصصات أو المسارات المرتبطة'),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        setState(() {
                          questionStep = 0;
                          quizAnswers.clear();
                        });
                      },
                      child: const Text('إعادة الاختبار'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }
    }

    return Column(
      children: List.generate(quizMeta.length, (index) {
        final q = quizMeta[index];
        return Card(
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            title: Text(
              q['title'] ?? '',
              style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(q['desc'] ?? ''),
            ),
            trailing: ElevatedButton(
              onPressed: () {
                setState(() {
                  activeQuizIndex = index;
                  questionStep = 0;
                  quizAnswers.clear();
                });
              },
              child: const Text('بدء'),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildLibraryView() {
    return Column(
      children: booksData
          .map(
            (b) => Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                title: Text(
                  '${b['title'] ?? ''} — ${b['author'] ?? ''}',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(b['note'] ?? ''),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildCommunityView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'مشاركات الطلاب وأولياء الأمور والجامعات (مع حماية وفلترة)',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: kNavy),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: ['طالب', 'ولي أمر', 'جامعة']
                      .map(
                        (r) => ChoiceChip(
                          label: Text(r),
                          selected: senderRole == r,
                          onSelected: (_) => setState(() => senderRole = r),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _authorController,
                  decoration: const InputDecoration(
                    labelText: 'الاسم أو اسم الجامعة (اختياري)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _commentController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText:
                        'اكتب تعليقك أو ملاحظتك (يُمنع السب والروابط وأرقام الهواتف)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _addComment,
                  child: const Text('إرسال التعليق'),
                ),
                if (commentFeedback != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    commentFeedback!,
                    style: TextStyle(
                      color: commentAccepted
                          ? const Color(0xFF166534)
                          : const Color(0xFF991B1B),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...commentsList.map(
          (c) => Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              title: Text(
                '${c['author'] ?? ''} (${c['role'] ?? ''})',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(c['text'] ?? ''),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'المرجعيات والمنهجية: يعتمد التنظيم الاسترشادي للتخصصات والاختبارات على أطر إرشاد مهني عامة منها نموذج هولاند (RIASEC)، ومفاهيم استكشاف المهن (O*NET)، ومعايير الإرشاد المهني (NCDA)، مع التمييز بين الدراسة الجامعية والتدريب المهني والحرفي.',
              style: TextStyle(height: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

