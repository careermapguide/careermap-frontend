import 'package:flutter/material.dart';

void main() {
  runApp(const CareerMapBaseApp());
}

class CareerMapBaseApp extends StatefulWidget {
  const CareerMapBaseApp({super.key});

  @override
  State<CareerMapBaseApp> createState() => _CareerMapBaseAppState();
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

  static const tracks = [
    {
      'group': 'جامعي',
      'title': 'إدارة الأعمال، المحاسبة، التمويل، والتسويق',
      'desc':
          'تنظيم المؤسسات واتخاذ القرار الإداري، القوائم المالية والتدقيق، الاستثمار وإدارة المخاطر، وفهم الأسواق وسلوك المستهلك.',
    },
    {
      'group': 'جامعي',
      'title': 'القانون والدراسات القانونية',
      'desc':
          'قراءة النصوص والأنظمة والعقود وبناء الحجج القانونية المنضبطة وحل المنازعات.',
    },
    {
      'group': 'جامعي',
      'title': 'علوم الحاسب والأنظمة التقنية',
      'desc':
          'البرمجة والخوارزميات وهياكل البيانات وقواعد البيانات والشبكات وأمن المعلومات.',
    },
    {
      'group': 'جامعي',
      'title': 'الهندسة الكهربائية، الهندسة المعمارية، والهندسة الزراعية',
      'desc':
          'تطبيق الرياضيات والفيزياء والتصميم والعلوم البيئية في الطاقة والمباني والري والتربة والمحاصيل.',
    },
    {
      'group': 'جامعي',
      'title': 'الطب، الصيدلة، والعلوم الحيوية',
      'desc':
          'وظائف الجسم والأمراض والأدوية والتحاليل الحيوية والتفكير السريري والوقاية ورعاية المرضى.',
    },
    {
      'group': 'حرفي وعملي',
      'title':
          'الفنون والحرف، النجارة والتمديدات والسباكة، الخياطة، والزراعة العملية',
      'desc':
          'تطبيق عملي في الفنون والحرف والنجارة والتمديدات والسباكة والخياطة وتجهيز التربة والري ورعاية المحاصيل مع الالتزام بالسلامة.',
    },
  ];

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
                        onSelected: (_) => setState(() => currentTab = index),
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: currentTab == 0
                    ? ListView(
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
                                onSelected: (_) =>
                                    setState(() => selectedGroup = g),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 12),
                          ...filtered.map((item) {
                            return Card(
                              margin: const EdgeInsets.only(bottom: 10),
                              child: ListTile(
                                title: Text(
                                  '${item['group']} — ${item['title']}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(item['desc']!),
                                ),
                              ),
                            );
                          }),
                        ],
                      )
                    : Center(
                        child: Text(
                          'القسم الحالي: ${tabs[currentTab]}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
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
}
}

class _CareerMapBaseAppState extends State<CareerMapBaseApp> {
  int currentTab = 0;

  @override
  Widget build(BuildContext context) {
    const tabs = [
      'التخصصات والمسارات',
      'الاختبارات (3 × 20)',
      'المكتبة',
      'التعليقات والمرجعيات',
    ];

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
                        onSelected: (_) => setState(() => currentTab = index),
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    'القسم الحالي: ${tabs[currentTab]}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

