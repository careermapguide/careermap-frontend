import 'package:flutter/material.dart';

void main() {
  runApp(const CareerMapApp());
}

enum AppLang { en, ar, es, fr }

class CareerMapApp extends StatefulWidget {
  const CareerMapApp({super.key});

  @override
  State<CareerMapApp> createState() => _CareerMapAppState();
}

class _CareerMapAppState extends State<CareerMapApp> {
  AppLang currentLang = AppLang.en;

  void _changeLanguage(AppLang newLang) {
    setState(() {
      currentLang = newLang;
    });
  }

  String _appTitle(AppLang lang) {
    switch (lang) {
      case AppLang.ar:
        return 'CareerMap - دليل التوجيه الأكاديمي والمهني';
      case AppLang.es:
        return 'CareerMap - Guía Académica y Profesional';
      case AppLang.fr:
        return 'CareerMap - Guide Académique et Professionnel';
      case AppLang.en:
        return 'CareerMap - Academic & Career Guidance';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = currentLang == AppLang.ar;

    return MaterialApp(
      title: _appTitle(currentLang),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E3A8A)),
        useMaterial3: true,
      ),
      home: Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: HomeScreen(
          currentLang: currentLang,
          onSelectLanguage: _changeLanguage,
        ),
      ),
    );
  }
}

class CategoryItem {
  final String key;
  final Map<AppLang, String> labels;

  const CategoryItem({
    required this.key,
    required this.labels,
  });
}

class CareerTrack {
  final String categoryKey;
  final Map<AppLang, String> title;
  final Map<AppLang, String> category;
  final Map<AppLang, String> summary;
  final Map<AppLang, List<String>> skills;
  final Map<AppLang, List<String>> careers;
  final IconData icon;

  const CareerTrack({
    required this.categoryKey,
    required this.title,
    required this.category,
    required this.summary,
    required this.skills,
    required this.careers,
    required this.icon,
  });
}

class HomeScreen extends StatefulWidget {
  final AppLang currentLang;
  final ValueChanged<AppLang> onSelectLanguage;

  const HomeScreen({
    super.key,
    required this.currentLang,
    required this.onSelectLanguage,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategoryKey = 'all';

  final Map<AppLang, Map<String, String>> uiText = const {
    AppLang.en: {
      'header': 'CareerMap | Career Path Guide',
      'heroTitle': 'Discover Your University Major & Career Path with Confidence',
      'heroSubtitle':
          'An open platform for students worldwide to explore academic majors, key skills, and future careers.',
      'selectInterest': 'Select your area of interest:',
      'skillsLabel': 'Key Skills Required:',
      'careersLabel': 'Career Paths:',
    },
    AppLang.ar: {
      'header': 'CareerMap | خارطة المسار المهني',
      'heroTitle': 'اكتشف تخصصك الجامعي ومسارك المهني بثقة',
      'heroSubtitle':
          'منصة مفتوحة للطلاب حول العالم لاستكشاف التخصصات، المهارات المطلوبة، ووظائف المستقبل.',
      'selectInterest': 'اختر مجال اهتمامك:',
      'skillsLabel': 'أهم المهارات المطلوبة:',
      'careersLabel': 'المسارات الوظيفية:',
    },
    AppLang.es: {
      'header': 'CareerMap | Guía de Carrera',
      'heroTitle': 'Descubre tu Carrera Universitaria y Futuro Profesional con Confianza',
      'heroSubtitle':
          'Una plataforma abierta para estudiantes de todo el mundo para explorar carreras, habilidades clave y empleos del futuro.',
      'selectInterest': 'Selecciona tu área de interés:',
      'skillsLabel': 'Habilidades Clave Requeridas:',
      'careersLabel': 'Salidas Profesionales:',
    },
    AppLang.fr: {
      'header': 'CareerMap | Guide d’Orientation',
      'heroTitle': 'Découvrez Votre Filière Universitaire et Parcours Professionnel',
      'heroSubtitle':
          'Une plateforme ouverte aux étudiants du monde entier pour explorer les études, les compétences clés et les métiers d’avenir.',
      'selectInterest': 'Choisissez votre domaine d’intérêt :',
      'skillsLabel': 'Compétences Clés Requises :',
      'careersLabel': 'Débouchés Professionnels :',
    },
  };

  final List<CategoryItem> categories = const [
    CategoryItem(
      key: 'all',
      labels: {
        AppLang.en: 'All',
        AppLang.ar: 'الكل',
        AppLang.es: 'Todos',
        AppLang.fr: 'Tout',
      },
    ),
    CategoryItem(
      key: 'tech',
      labels: {
        AppLang.en: 'Tech & Data',
        AppLang.ar: 'التقنية والبيانات',
        AppLang.es: 'Tecnología y Datos',
        AppLang.fr: 'Tech & Données',
      },
    ),
    CategoryItem(
      key: 'health',
      labels: {
        AppLang.en: 'Health Sciences',
        AppLang.ar: 'العلوم الصحية',
        AppLang.es: 'Ciencias de la Salud',
        AppLang.fr: 'Sciences de la Santé',
      },
    ),
    CategoryItem(
      key: 'engineering',
      labels: {
        AppLang.en: 'Engineering',
        AppLang.ar: 'الهندسة',
        AppLang.es: 'Ingeniería',
        AppLang.fr: 'Ingénierie',
      },
    ),
    CategoryItem(
      key: 'business',
      labels: {
        AppLang.en: 'Business & Economy',
        AppLang.ar: 'الأعمال والاقتصاد',
        AppLang.es: 'Negocios y Economía',
        AppLang.fr: 'Commerce & Économie',
      },
    ),
  ];

  final List<CareerTrack> tracks = const [
    CareerTrack(
      categoryKey: 'tech',
      title: {
        AppLang.en: 'Computer Science & Artificial Intelligence',
        AppLang.ar: 'علوم الحاسب والذكاء الاصطناعي',
        AppLang.es: 'Ciencias de la Computación e Inteligencia Artificial',
        AppLang.fr: 'Informatique et Intelligence Artificielle',
      },
      category: {
        AppLang.en: 'Tech & Data',
        AppLang.ar: 'التقنية والبيانات',
        AppLang.es: 'Tecnología y Datos',
        AppLang.fr: 'Tech & Données',
      },
      summary: {
        AppLang.en:
            'Design intelligent systems, build software applications, and analyze big data to solve future challenges.',
        AppLang.ar:
            'تصميم الأنظمة الذكية، تطوير البرمجيات، وتحليل البيانات الضخمة لحل مشكلات المستقبل.',
        AppLang.es:
            'Diseña sistemas inteligentes, desarrolla software y analiza grandes datos para resolver los retos del futuro.',
        AppLang.fr:
            'Concevez des systèmes intelligents, développez des logiciels et analysez les mégadonnées pour relever les défis de demain.',
      },
      skills: {
        AppLang.en: ['Programming', 'Logical Thinking', 'Data Analysis'],
        AppLang.ar: ['البرمجة', 'التفكير المنطقي', 'تحليل البيانات'],
        AppLang.es: ['Programación', 'Pensamiento Lógico', 'Análisis de Datos'],
        AppLang.fr: ['Programmation', 'Esprit Logique', 'Analyse de Données'],
      },
      careers: {
        AppLang.en: ['AI Engineer', 'App Developer', 'Data Scientist'],
        AppLang.ar: ['مهندس ذكاء اصطناعي', 'مطور تطبيقات', 'عالم بيانات'],
        AppLang.es: ['Ingeniero de IA', 'Desarrollador de Apps', 'Científico de Datos'],
        AppLang.fr: ['Ingénieur IA', 'Développeur d’Applications', 'Data Scientist'],
      },
      icon: Icons.computer,
    ),
    CareerTrack(
      categoryKey: 'health',
      title: {
        AppLang.en: 'Medicine & Health Sciences',
        AppLang.ar: 'الطب والعلوم الصحية',
        AppLang.es: 'Medicina y Ciencias de la Salud',
        AppLang.fr: 'Médecine et Sciences de la Santé',
      },
      category: {
        AppLang.en: 'Health Sciences',
        AppLang.ar: 'العلوم الصحية',
        AppLang.es: 'Ciencias de la Salud',
        AppLang.fr: 'Sciences de la Santé',
      },
      summary: {
        AppLang.en:
            'Diagnose conditions, provide clinical care, and conduct medical research to improve human health.',
        AppLang.ar:
            'تشخيص الأمراض، الرعاية السريرية، والبحث الطبي لتحسين جودة حياة الإنسان.',
        AppLang.es:
            'Diagnostica enfermedades, brinda atención clínica y realiza investigaciones médicas para mejorar la salud.',
        AppLang.fr:
            'Diagnostiquez les maladies, prodiguez des soins cliniques et menez des recherches médicales pour améliorer la santé.',
      },
      skills: {
        AppLang.en: ['Empathy & Communication', 'Attention to Detail', 'Lifelong Learning'],
        AppLang.ar: ['التواصل الإنساني', 'الدقة والملاحظة', 'التعلم المستمر'],
        AppLang.es: ['Empatía y Comunicación', 'Atención al Detalle', 'Aprendizaje Continuo'],
        AppLang.fr: ['Empathie & Communication', 'Sens du Détail', 'Apprentissage Continu'],
      },
      careers: {
        AppLang.en: ['Physician / Specialist', 'Clinical Researcher', 'Healthcare Specialist'],
        AppLang.ar: ['طبيب عام أو متخصص', 'باحث سريري', 'أخصائي رعاية صحية'],
        AppLang.es: ['Médico / Especialista', 'Investigador Clínico', 'Especialista en Salud'],
        AppLang.fr: ['Médecin / Spécialiste', 'Chercheur Clinique', 'Spécialiste de Santé'],
      },
      icon: Icons.medical_services,
    ),
    CareerTrack(
      categoryKey: 'engineering',
      title: {
        AppLang.en: 'Sustainable & Energy Engineering',
        AppLang.ar: 'الهندسة المستدامة والطاقة',
        AppLang.es: 'Ingeniería Sostenible y Energética',
        AppLang.fr: 'Ingénierie Durable et Énergétique',
      },
      category: {
        AppLang.en: 'Engineering',
        AppLang.ar: 'الهندسة',
        AppLang.es: 'Ingeniería',
        AppLang.fr: 'Ingénierie',
      },
      summary: {
        AppLang.en:
            'Innovate renewable energy solutions and build smart, eco-friendly infrastructure.',
        AppLang.ar:
            'ابتكار حلول الطاقة المتجددة وتطوير البنية التحتية الذكية الصديقة للبيئة.',
        AppLang.es:
            'Innova en soluciones de energía renovable y construye infraestructuras inteligentes y ecológicas.',
        AppLang.fr:
            'Innovez dans les énergies renouvelables et concevez des infrastructures intelligentes et durables.',
      },
      skills: {
        AppLang.en: ['Math & Physics', 'Problem Solving', 'Project Management'],
        AppLang.ar: ['الرياضيات والفيزياء', 'حل المشكلات', 'إدارة المشاريع'],
        AppLang.es: ['Matemáticas y Física', 'Resolución de Problemas', 'Gestión de Proyectos'],
        AppLang.fr: ['Mathématiques & Physique', 'Résolution de Problèmes', 'Gestion de Projet'],
      },
      careers: {
        AppLang.en: ['Renewable Energy Engineer', 'Systems Engineer', 'Sustainability Consultant'],
        AppLang.ar: ['مهندس طاقة متجددة', 'مهندس أنظمة', 'مستشار استدامة'],
        AppLang.es: ['Ingeniero de Energías Renovables', 'Ingeniero de Sistemas', 'Consultor Ambiental'],
        AppLang.fr: ['Ingénieur Énergies Renouvelables', 'Ingénieur Systèmes', 'Consultant Durabilité'],
      },
      icon: Icons.engineering,
    ),
    CareerTrack(
      categoryKey: 'business',
      title: {
        AppLang.en: 'Business Administration & Entrepreneurship',
        AppLang.ar: 'إدارة الأعمال وريادة المشاريع',
        AppLang.es: 'Administración de Empresas y Emprendimiento',
        AppLang.fr: 'Administration des Affaires et Entrepreneuriat',
      },
      category: {
        AppLang.en: 'Business & Economy',
        AppLang.ar: 'الأعمال والاقتصاد',
        AppLang.es: 'Negocios y Economía',
        AppLang.fr: 'Commerce & Économie',
      },
      summary: {
        AppLang.en:
            'Build startups, plan strategy, and manage operations across global markets.',
        AppLang.ar:
            'بناء الشركات الناشئة، التخطيط الاستراتيجي، وإدارة الأسواق العالمية.',
        AppLang.es:
            'Crea empresas emergentes, planifica estrategias y gestiona operaciones en mercados globales.',
        AppLang.fr:
            'Créez des startups, élaborez des stratégies et gérez des opérations sur les marchés mondiaux.',
      },
      skills: {
        AppLang.en: ['Leadership', 'Financial Analysis', 'Negotiation'],
        AppLang.ar: ['القيادة', 'التحليل المالي', 'التفاوض'],
        AppLang.es: ['Liderazgo', 'Análisis Financiero', 'Negociación'],
        AppLang.fr: ['Leadership', 'Analyse Financière', 'Négociation'],
      },
      careers: {
        AppLang.en: ['Entrepreneur', 'Product Manager', 'Strategy Analyst'],
        AppLang.ar: ['رائد أعمال', 'مدير منتجات', 'محلل استراتيجي'],
        AppLang.es: ['Emprendedor', 'Gerente de Producto', 'Analista Estratégico'],
        AppLang.fr: ['Entrepreneur', 'Chef de Produit', 'Analyste Stratégique'],
      },
      icon: Icons.business_center,
    ),
  ];

  String _langLabel(AppLang lang) {
    switch (lang) {
      case AppLang.en:
        return 'English';
      case AppLang.ar:
        return 'العربية';
      case AppLang.es:
        return 'Español';
      case AppLang.fr:
        return 'Français';
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.currentLang;
    final t = uiText[lang]!;
    final filteredTracks = selectedCategoryKey == 'all'
        ? tracks
        : tracks.where((item) => item.categoryKey == selectedCategoryKey).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.school, color: Colors.white),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                t['header']!,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1E3A8A),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: PopupMenuButton<AppLang>(
              onSelected: widget.onSelectLanguage,
              tooltip: 'Language',
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.16),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.language, color: Colors.white, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      _langLabel(lang),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Icon(Icons.arrow_drop_down, color: Colors.white),
                  ],
                ),
              ),
              itemBuilder: (context) => AppLang.values
                  .map(
                    (l) => PopupMenuItem<AppLang>(
                      value: l,
                      child: Row(
                        children: [
                          Icon(
                            l == lang ? Icons.check_circle : Icons.circle_outlined,
                            size: 18,
                            color: l == lang ? const Color(0xFF1E3A8A) : Colors.grey,
                          ),
                          const SizedBox(width: 8),
                          Text(_langLabel(l)),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t['heroTitle']!,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      t['heroSubtitle']!,
                      style: const TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                t['selectInterest']!,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: categories.map((cat) {
                  final isSelected = selectedCategoryKey == cat.key;
                  return ChoiceChip(
                    label: Text(cat.labels[lang]!),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedCategoryKey = cat.key;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              ...filteredTracks.map((track) {
                final title = track.title[lang]!;
                final category = track.category[lang]!;
                final summary = track.summary[lang]!;
                final skills = track.skills[lang]!;
                final careers = track.careers[lang]!;

                return Card(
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
                                    title,
                                    style: const TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    category,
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
                          summary,
                          style: const TextStyle(fontSize: 15, height: 1.5),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          t['skillsLabel']!,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: skills
                              .map((s) => Chip(
                                    label: Text(s, style: const TextStyle(fontSize: 12)),
                                    backgroundColor: const Color(0xFFF1F5F9),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '${t['careersLabel']!} ${careers.join(' • ')}',
                          style: const TextStyle(
                            color: Color(0xFF1E3A8A),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}


