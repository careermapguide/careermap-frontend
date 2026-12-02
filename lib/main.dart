import 'package:flutter/material.dart';

void main() {
  runApp(const CareerMapBaseApp());
}

class CareerMapBaseApp extends StatefulWidget {
  const CareerMapBaseApp({super.key});

  @override
  State<CareerMapBaseApp> createState() => _CareerMapBaseAppState();
}

class _CareerMapBaseAppState extends State<CareerMapBaseApp> {
  int currentTab = 0;
  String query = '';
  String selectedGroup = 'الكل';

  // متغيرات الاختبارات الثلاثة (20 سؤالاً لكل اختبار)
  int? activeQuiz;
  int step = 0;
  final List answers = [];

  // متغيرات المكتبة
  String selectedShelf = 'الكل';

  // متغيرات التعليقات المحمية
  String senderRole = 'طالب';
  final _authorController = TextEditingController();
  final _commentController = TextEditingController();
  String? commentMsg;
  bool commentOk = false;

  final List comments = [
    {
      'role': 'طالب',
      'author': 'مشارك تجريبي',
      'text':
          'يساعد الدليل على مقارنة التخصصات الجامعية والمسارات الحرفية والعملية بوضوح.',
    },
    {
      'role': 'ولي أمر',
      'author': 'ولي أمر',
      'text':
          'تنويه أن النتائج استرشادية وليست مضمونة بنسبة 100% خطوة واقعية ومهمة للأسرة.',
    },
    {
      'role': 'جامعة',
      'author': 'إرشاد أكاديمي',
      'text':
          'الربط بين التخصصات والاختبارات الثلاثة والكتب والمرجعيات يخدم الطلبة في بداية القرار.',
    },
  ];

  static const List tracks = [
    {
      'group': 'جامعي',
      'title': 'إدارة الأعمال، المحاسبة، التمويل، والتسويق',
      'desc':
          'تنظيم المؤسسات واتخاذ القرار الإداري، القوائم المالية والتدقيق، الاستثمار وإدارة المخاطر، وفهم الأسواق وسلوك المستهلك.',
      'skills':
          'التحليل الرقمي، التنظيم والتخطيط، التواصل المهني، والعمل الجماعي.',
      'steps':
          'مراجعة أساسيات المحاسبة والاقتصاد، متابعة تقارير الأعمال، وتجربة إعداد ميزانية بسيطة.',
    },
    {
      'group': 'جامعي',
      'title': 'القانون والدراسات القانونية',
      'desc':
          'قراءة النصوص والأنظمة والعقود وبناء الحجج القانونية المنضبطة وحل المنازعات.',
      'skills':
          'القراءة التحليلية الدقيقة، الصياغة الواضحة، التفكير المنطقي، والإنصات.',
      'steps':
          'الاطلاع على مبادئ الأنظمة العامة، التدرب على تلخيص النصوص، وحضور جلسات نقاش أو محاكاة قانونية.',
    },
    {
      'group': 'جامعي',
      'title': 'علوم الحاسب والأنظمة التقنية',
      'desc':
          'البرمجة والخوارزميات وهياكل البيانات وقواعد البيانات والشبكات وأمن المعلومات.',
      'skills':
          'حل المشكلات خطوة بخطوة، التفكير المنطقي، الصبر في تتبع الأخطاء، والتعلم المستمر.',
      'steps':
          'تعلم أساسيات لغة برمجة واحدة، بناء مشروع صغير، وفهم كيفية عمل الشبكات وقواعد البيانات.',
    },
    {
      'group': 'جامعي',
      'title': 'الهندسة الكهربائية، الهندسة المعمارية، والهندسة الزراعية',
      'desc':
          'تطبيق الرياضيات والفيزياء والتصميم والعلوم البيئية في الطاقة والمباني والري والتربة والمحاصيل.',
      'skills':
          'التفكير الهندسي، الدقة في الحسابات والقياسات، التخيل المكاني، والربط بين النظرية والتطبيق.',
      'steps':
          'تقوية الأساس في الرياضيات والفيزياء أو الأحياء، والاطلاع على مشاريع الطاقة أو التصميم أو أنظمة الري الحديثة.',
    },
    {
      'group': 'جامعي',
      'title': 'الطب، الصيدلة، والعلوم الحيوية',
      'desc':
          'وظائف الجسم والأمراض والأدوية والتحاليل الحيوية والتفكير السريري والوقاية ورعاية المرضى.',
      'skills':
          'الانضباط الدراسي العالي، دقة الملاحظة، المسؤولية الأخلاقية، والقدرة على العمل تحت الضغط.',
      'steps':
          'الاهتمام بالأحياء والكيمياء، القراءة في الصحة العامة، والتعرف على بيئة المستشفيات والمختبرات.',
    },
    {
      'group': 'حرفي وعملي',
      'title':
          'الفنون والحرف، النجارة والتمديدات والسباكة، الخياطة، والزراعة العملية',
      'desc':
          'تطبيق عملي في الفنون والحرف والنجارة والتمديدات والسباكة والخياطة وتجهيز التربة والري ورعاية المحاصيل مع الالتزام بالسلامة.',
      'skills':
          'المهارة اليدوية، الدقة في القياس والتنفيذ، الالتزام بقواعد السلامة، والصبر حتى إتمام العمل.',
      'steps':
          'البدء بورشة تدريبية آمنة، التعرف على الأدوات الأساسية، وتنفيذ نماذج عملية صغيرة متدرجة.',
    },
  ];

  static const List quizzes = [
    {
      'title': '1. اختبار المجال الدراسي (20 سؤالاً)',
      'desc':
          'يساعد على استكشاف الميول الدراسية في التخصصات الجامعية (الأعمال والمحاسبة والتمويل والتسويق، القانون، التقنية، الهندسات، والعلوم الصحية).',
      'group': 'جامعي',
    },
    {
      'title': '2. اختبار المسارات الحرفية والعملية (20 سؤالاً)',
      'desc':
          'يساعد على استكشاف الميول التطبيقية والحرفية (الفنون والحرف، النجارة والتمديدات والسباكة، الخياطة، والزراعة العملية).',
      'group': 'حرفي وعملي',
    },
    {
      'title': '3. اختبار أسلوب العمل والبيئة المفضلة (20 سؤالاً)',
      'desc':
          'يركّز على طريقة حل المشكلات وتفضيل العمل التحليلي أو التنظيمي أو المكتبي أو الميداني العملي.',
      'group': 'الكل',
    },
  ];

  static const List books = [
    {
      'shelf': 'تطوير الشخصية',
      'title': 'العادات السبع للناس الأكثر فعالية',
      'author': 'ستيفن كوفي',
      'desc':
          'يساعد الطالب على المبادرة، تحديد الأولويات، وتحمّل المسؤولية في الدراسة والحياة.',
    },
    {
      'shelf': 'تطوير الشخصية',
      'title': 'العادات الذرية',
      'author': 'جيمس كلير',
      'desc':
          'يوضّح أثر التحسينات الصغيرة المنتظمة في بناء عادة دراسية أو عملية مستمرة.',
    },
    {
      'shelf': 'الوعي المالي',
      'title': 'الأب الغني والأب الفقير',
      'author': 'روبرت كيوساكي',
      'desc':
          'يقرّب مفاهيم الثقافة المالية، الفرق بين الأصول والالتزامات، والتفكير العملي في الموارد.',
    },
    {
      'shelf': 'الوعي المالي',
      'title': 'سيكولوجية المال',
      'author': 'مورغان هاوسل',
      'desc':
          'يركّز على سلوك الإنسان تجاه المال والصبر والقرارات طويلة المدى.',
    },
    {
      'shelf': 'التواصل',
      'title': 'الرجال من المريخ والنساء من الزهرة',
      'author': 'جون غراي',
      'desc':
          'يعرّف باختلاف أساليب التعبير والتواصل وفهم الآخرين في الحياة والعمل.',
    },
    {
      'shelf': 'التواصل',
      'title': 'كيف تكسب الأصدقاء وتؤثر في الناس',
      'author': 'ديل كارنيغي',
      'desc':
          'ينمّي مهارات الإنصات والاحترام وبناء علاقات إيجابية ومهنية.',
    },
  ];

  @override
  void dispose() {
    _authorController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _showTrackDetails(Map item) {
    showDialog(
      context: context,
      builder: (ctx) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('${item['group']} — ${item['title']}'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'نبذة عن المجال:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(item['desc'] ?? ''),
                  const SizedBox(height: 12),
                  const Text(
                    'أبرز المهارات المطلوبة:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(item['skills'] ?? ''),
                  const SizedBox(height: 12),
                  const Text(
                    'خطوات عملية للبدء والاستكشاف:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(item['steps'] ?? ''),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(ctx).pop();
                  setState(() {
                    currentTab = 1;
                    activeQuiz = null;
                  });
                },
                child: const Text('انتقل إلى الاختبارات'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('إغلاق'),
              ),
            ],
          ),
        );
      },
    );
  }

  String _normalize(String s) {
    return s
        .toLowerCase()
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '')
        .replaceAll(RegExp(r'[أإآ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .trim();
  }

  String? _guardComment(String raw) {
    final trimmed = raw.trim();
    if (trimmed.length < 8) {
      return 'يرجى كتابة تعليق واضح لا يقل عن 8 أحرف.';
    }
    if (RegExp(
      r'(http://|https://|www\.|\.com|\.net|\.org|t\.me/|wa\.me/|\+?\d{8,})',
      caseSensitive: false,
    ).hasMatch(trimmed)) {
      return 'تم منع التعليق لاحتوائه على روابط أو أرقام هواتف.';
    }
    const blocked = [
      'غبي',
      'تافه',
      'حقير',
      'كلب',
      'حمار',
      'وسخ',
      'stupid',
      'idiot',
      'moron',
    ];
    final norm = _normalize(trimmed);
    for (final w in blocked) {
      if (norm.contains(_normalize(w))) {
        return 'تم منع التعليق لاحتوائه على ألفاظ غير لائقة.';
      }
    }
    return null;
  }

  void _submitComment() {
    final err = _guardComment(_commentController.text);
    setState(() {
      if (err != null) {
        commentOk = false;
        commentMsg = err;
        return;
      }
      final author = _authorController.text.trim().isEmpty
          ? senderRole
          : _authorController.text.trim();
      comments.insert(0, {
        'role': senderRole,
        'author': author,
        'text': _commentController.text.trim(),
      });
      _commentController.clear();
      commentOk = true;
      commentMsg = 'تم نشر التعليق بعد اجتياز فحص الحماية.';
    });
  }

  String _questionPrompt(int qIndex, int qStep) {
    final num = qStep + 1;
    if (qIndex == 0) {
      return 'سؤال $num من 20 (المجال الدراسي): ما النشاط الأكاديمي الذي تفضّله أكثر؟';
    } else if (qIndex == 1) {
      return 'سؤال $num من 20 (المسارات الحرفية والعملية): أي عمل تطبيقي يشدّك أكثر مع مراعاة السلامة؟';
    } else {
      return 'سؤال $num من 20 (أسلوب العمل والبيئة المفضلة): كيف تفضّل إنجاز المهام وحل المشكلات؟';
    }
  }

  List _optionsForQuiz(int qIndex) {
    if (qIndex == 1) {
      return [
        {
          'group': 'حرفي وعملي',
          'label': 'النجارة أو التمديدات الكهربائية أو السباكة والقياسات العملية',
        },
        {
          'group': 'حرفي وعملي',
          'label': 'الخياطة والتفصيل أو الفنون التشكيلية والحرف اليدوية',
        },
        {
          'group': 'حرفي وعملي',
          'label': 'الزراعة العملية ومتابعة التربة والري ونمو المحاصيل',
        },
        {
          'group': 'جامعي',
          'label': 'الدراسة الهندسية أو التقنية النظرية والتحليلية',
        },
      ];
    }
    return [
      {
        'group': 'جامعي',
        'label': 'تحليل الأرقام والأعمال والمحاسبة والتمويل والتسويق أو القانون',
      },
      {
        'group': 'جامعي',
        'label': 'البرمجة والأنظمة التقنية أو الهندسة أو العلوم الصحية',
      },
      {
        'group': 'حرفي وعملي',
        'label': 'العمل الحرفي والتطبيقي المباشر أو الزراعة العملية',
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    const tabs = [
      'التخصصات والمسارات',
      'الاختبارات (3 × 20)',
      'المكتبة',
      'التعليقات والمرجعيات',
    ];

    final filtered = tracks.where((item) {
      final matchesGroup =
          selectedGroup == 'الكل' || item['group'] == selectedGroup;
      if (!matchesGroup) return false;
      final q = query.trim().toLowerCase();
      if (q.isEmpty) return true;
      final text = '${item['title']} ${item['desc']}'.toLowerCase();
      return text.contains(q);
    }).toList();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('CareerMap | مساري واضح'),
          ),
          body: Column(
            children: [
              Container(
                width: double.infinity,
                color: const Color(0xFFFFFBEB),
                padding: const EdgeInsets.all(10),
                child: const Text(
                  'تنويه: النتائج استرشادية لمساعدة الطالب وليست مضمونة أو صحيحة بنسبة 100% بسبب احتمال سوء فهم الأسئلة أو عدم دقة الإجابات.',
                  style: TextStyle(fontSize: 12.5, color: Color(0xFF78350F)),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: List.generate(tabs.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: ChoiceChip(
                        label: Text(tabs[index]),
                        selected: currentTab == index,
                        onSelected: (_) {
                          setState(() {
                            currentTab = index;
                            activeQuiz = null;
                          });
                        },
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: currentTab == 0
                    ? _buildTracksTab(filtered)
                    : currentTab == 1
                        ? _buildQuizzesTab()
                        : currentTab == 2
                            ? _buildLibraryTab()
                            : _buildCommunityTab(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTracksTab(List filtered) {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        TextField(
          onChanged: (v) => setState(() => query = v),
          decoration: const InputDecoration(
            hintText: 'ابحث عن تخصص أو مسار حرفي أو زراعي...',
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: ['الكل', 'جامعي', 'حرفي وعملي'].map((g) {
            return ChoiceChip(
              label: Text(g),
              selected: selectedGroup == g,
              onSelected: (_) => setState(() => selectedGroup = g),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        ...filtered.map((item) {
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              onTap: () => _showTrackDetails(item),
              title: Text(
                '${item['group']} — ${item['title']}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(item['desc'] ?? ''),
              ),
              trailing: TextButton(
                onPressed: () => _showTrackDetails(item),
                child: const Text('التفاصيل'),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildQuizzesTab() {
    if (activeQuiz != null) {
      final qIdx = activeQuiz!;
      if (step < 20) {
        final opts = _optionsForQuiz(qIdx);
        return ListView(
          padding: const EdgeInsets.all(14),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quizzes[qIdx]['title'] ?? '',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(value: (step + 1) / 20),
                    const SizedBox(height: 14),
                    Text(
                      _questionPrompt(qIdx, step),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...opts.map((o) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                answers.add(o['group'] ?? '');
                                step++;
                              });
                            },
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(o['label'] ?? ''),
                            ),
                          ),
                        ),
                      );
                    }),
                    TextButton(
                      onPressed: () => setState(() => activeQuiz = null),
                      child: const Text('العودة إلى قائمة الاختبارات'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      } else {
        int uniCount = 0;
        int craftCount = 0;
        for (final a in answers) {
          if (a == 'جامعي') {
            uniCount++;
          } else if (a == 'حرفي وعملي') {
            craftCount++;
          }
        }
        final suggestedGroup = uniCount >= craftCount ? 'جامعي' : 'حرفي وعملي';

        return ListView(
          padding: const EdgeInsets.all(14),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'نتيجة الاختبار (استرشادية وليست مضمونة بنسبة 100%)',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'المسار الأبرز بحسب إجاباتك: $suggestedGroup (جامعي: $uniCount | حرفي وعملي: $craftCount)',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'تنويه: قد تتأثر النتيجة بنسبة خطأ بسبب سوء فهم الأسئلة أو اختيار إجابات غير دقيقة، وهي أداة مساعدة للاستكشاف وليست ضماناً قطعياً.',
                      style: TextStyle(fontSize: 13, color: Color(0xFF78350F)),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              selectedGroup = suggestedGroup;
                              currentTab = 0;
                              activeQuiz = null;
                            });
                          },
                          child: const Text('عرض التخصصات أو المسارات المرتبطة'),
                        ),
                        OutlinedButton(
                          onPressed: () {
                            setState(() {
                              step = 0;
                              answers.clear();
                            });
                          },
                          child: const Text('إعادة الاختبار'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }
    }

    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: quizzes.length,
      itemBuilder: (context, index) {
        final q = quizzes[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            contentPadding: const EdgeInsets.all(14),
            title: Text(
              q['title'] ?? '',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(q['desc'] ?? ''),
            ),
            trailing: ElevatedButton(
              onPressed: () {
                setState(() {
                  activeQuiz = index;
                  step = 0;
                  answers.clear();
                });
              },
              child: const Text('بدء'),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLibraryTab() {
    final shelves = ['الكل', 'تطوير الشخصية', 'الوعي المالي', 'التواصل'];
    final visible = books.where((b) {
      return selectedShelf == 'الكل' || b['shelf'] == selectedShelf;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: shelves.map((s) {
            return ChoiceChip(
              label: Text(s),
              selected: selectedShelf == s,
              onSelected: (_) => setState(() => selectedShelf = s),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        ...visible.map((b) {
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              title: Text(
                '${b['title']} — ${b['author']}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(b['desc'] ?? ''),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildCommunityTab() {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'مشاركات الطلاب وأولياء الأمور والجامعات (محمية ومفلترة)',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: ['طالب', 'ولي أمر', 'جامعة'].map((r) {
                    return ChoiceChip(
                      label: Text(r),
                      selected: senderRole == r,
                      onSelected: (_) => setState(() => senderRole = r),
                    );
                  }).toList(),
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
                        'اكتب تعليقك (يُمنع السب والروابط وأرقام الهواتف)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _submitComment,
                  child: const Text('إرسال التعليق'),
                ),
                if (commentMsg != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    commentMsg!,
                    style: TextStyle(
                      color: commentOk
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
        ...comments.map((c) {
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              title: Text(
                '${c['author']} (${c['role']})',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(c['text'] ?? ''),
              ),
            ),
          );
        }),
        const SizedBox(height: 12),
        const Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'المرجعيات: يستند التنظيم الاسترشادي للتخصصات والاختبارات إلى أطر إرشاد مهني عامة منها نموذج هولاند (RIASEC)، ومفاهيم استكشاف المهن (O*NET)، ومعايير الإرشاد المهني (NCDA)، مع التمييز بين الدراسة الجامعية والمسارات الحرفية والعملية.',
              style: TextStyle(height: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
