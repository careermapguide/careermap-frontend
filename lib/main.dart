import 'package:flutter/material.dart';

void main() {
  runApp(const CareerMapApp());
}

class CareerMapApp extends StatelessWidget {
  const CareerMapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CareerMap - دليل التوجيه الأكاديمي والمهني',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E3A8A)),
        useMaterial3: true,
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomeScreen(),
      ),
    );
  }
}

class CareerTrack {
  final String title;
  final String category;
  final String summary;
  final List<String> skills;
  final List<String> careers;
  final IconData icon;

  const CareerTrack({
    required this.title,
    required this.category,
    required this.summary,
    required this.skills,
    required this.careers,
    required this.icon,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'الكل';

  final List<String> categories = const [
    'الكل',
    'التقنية والبيانات',
    'العلوم الصحية',
    'الهندسة',
    'الأعمال والاقتصاد',
  ];

  final List<CareerTrack> tracks = const [
    CareerTrack(
      title: 'علوم الحاسب والذكاء الاصطناعي',
      category: 'التقنية والبيانات',
      summary: 'تصميم الأنظمة الذكية، تطوير البرمجيات، وتحليل البيانات الضخمة لحل مشكلات المستقبل.',
      skills: ['البرمجة', 'التفكير المنطقي', 'تحليل البيانات'],
      careers: ['مهندس ذكاء اصطناعي', 'مطور تطبيقات', 'عالم بيانات'],
      icon: Icons.computer,
    ),
    CareerTrack(
      title: 'الطب والعلوم الصحية',
      category: 'العلوم الصحية',
      summary: 'تشخيص الأمراض، الرعاية السريرية، والبحث الطبي لتحسين جودة حياة الإنسان.',
      skills: ['التواصل الإنساني', 'الدقة والملاحظة', 'التعلم المستمر'],
      careers: ['طبيب عام أو متخصص', 'باحث سريري', 'أخصائي رعاية صحية'],
      icon: Icons.medical_services,
    ),
    CareerTrack(
      title: 'الهندسة المستدامة والطاقة',
      category: 'الهندسة',
      summary: 'ابتكار حلول الطاقة المتجددة وتطوير البنية التحتية الذكية الصديقة للبيئة.',
      skills: ['الرياضيات والفيزياء', 'حل المشكلات', 'إدارة المشاريع'],
      careers: ['مهندس طاقة متجددة', 'مهندس أنظمة', 'مستشار استدامة'],
      icon: Icons.engineering,
    ),
    CareerTrack(
      title: 'إدارة الأعمال وريادة المشاريع',
      category: 'الأعمال والاقتصاد',
      summary: 'بناء الشركات الناشئة، التخطيط الاستراتيجي، وإدارة الأسواق العالمية.',
      skills: ['القيادة', 'التحليل المالي', 'التفاوض'],
      careers: ['رائد أعمال', 'مدير منتجات', 'محلل استراتيجي'],
      icon: Icons.business_center,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredTracks = selectedCategory == 'الكل'
        ? tracks
        : tracks.where((t) => t.category == selectedCategory).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.school, color: Colors.white),
            SizedBox(width: 10),
            Text(
              'CareerMap | خارطة المسار المهني',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1E3A8A),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E3A8A), Color(0xFF2563EB)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'اكتشف تخصصك الجامعي ومسارك المهني بثقة',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'منصة مفتوحة للطلاب حول العالم لاستكشاف التخصصات، المهارات المطلوبة، ووظائف المستقبل.',
                      style: TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'اختر مجال اهتمامك:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: categories.map((category) {
                  final isSelected = selectedCategory == category;
                  return ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              ...filteredTracks.map((track) => Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: const Color(0xFFDBEAFE),
                                child: Icon(track.icon, color: const Color(0xFF1E3A8A)),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      track.title,
                                      style: const TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      track.category,
                                      style: TextStyle(
                                        color: Colors.blueGrey.shade600,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            track.summary,
                            style: const TextStyle(fontSize: 15, height: 1.5),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'أهم المهارات المطلوبة:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            children: track.skills
                                .map((s) => Chip(
                                      label: Text(s, style: const TextStyle(fontSize: 12)),
                                      backgroundColor: const Color(0xFFF1F5F9),
                                    ))
                                .toList(),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'المسارات الوظيفية: ${track.careers.join(' • ')}',
                            style: const TextStyle(
                              color: Color(0xFF1E3A8A),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

