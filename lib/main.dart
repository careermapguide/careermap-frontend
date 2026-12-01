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
  final Map<AppLang, List<String>> courses;
  final Map<AppLang, String> advice;
  final IconData icon;

  const CareerTrack({
    required this.categoryKey,
    required this.title,
    required this.category,
    required this.summary,
    required this.skills,
    required this.careers,
    required this.courses,
    required this.advice,
    required this.icon,
  });
}

class QuizOption {
  final String categoryKey;
  final Map<AppLang, String> text;

  const QuizOption({
    required this.categoryKey,
    required this.text,
  });
}

class QuizQuestion {
  final Map<AppLang, String> question;
  final List<QuizOption> options;

  const QuizQuestion({
    required this.question,
    required this.options,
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
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  final Map<AppLang, Map<String, String>> uiText = const {
    AppLang.en: {
      'header': 'CareerMap | Career Path Guide',
      'heroTitle': 'Discover Your University Major & Career Path with Confidence',
      'heroSubtitle':
          'An open platform for students worldwide to explore academic majors, key skills, and future careers.',
      'startQuiz': 'Take Interest Quiz',
      'searchHint': 'Search majors, skills, or careers...',
      'selectInterest': 'Select your area of interest:',
      'skillsLabel': 'Key Skills Required:',
      'careersLabel': 'Career Paths:',
      'resultsCount': 'Majors & tracks found:',
      'noResults': 'No matching majors found. Try another keyword or category.',
      'viewDetails': 'View Details & Advice',
      'coursesLabel': 'Sample University Courses & Modules',
      'adviceLabel': 'Pre-Study & Practical Advice',
      'closeBtn': 'Close',
      'quizTitle': 'Quick Career Interest Quiz',
      'quizSubtitle': 'Answer 4 short questions to find the best-fit fields for you.',
      'quizDisclaimer':
          'Guidance note: This quick quiz is a self-reflection tool inspired by general career frameworks (such as RIASEC interest themes, O*NET exploration concepts, and NCDA guidance principles). It is not a clinical or official career assessment.',
      'questionOf': 'Question',
      'ofWord': 'of',
      'recommendedTitle': 'Recommended Fields & Majors For You',
      'applyFilter': 'Show Matching Majors',
      'retakeQuiz': 'Retake Quiz',
      'sourcesTitle': 'References & Methodology',
      'sourcesBody':
          'Career tracks and quiz prompts are organized for educational exploration using general career guidance frameworks, including Holland’s RIASEC interest model, O*NET occupational exploration concepts, and NCDA career guidance standards.',
    },
    AppLang.ar: {
      'header': 'CareerMap | خارطة المسار المهني',
      'heroTitle': 'اكتشف تخصصك الجامعي ومسارك المهني بثقة',
      'heroSubtitle':
          'منصة مفتوحة للطلاب حول العالم لاستكشاف التخصصات، المهارات المطلوبة، ووظائف المستقبل.',
      'startQuiz': 'ابدأ اختبار الميول',
      'searchHint': 'ابحث عن تخصص، مهارة، أو مسار وظيفي...',
      'selectInterest': 'اختر مجال اهتمامك:',
      'skillsLabel': 'أهم المهارات المطلوبة:',
      'careersLabel': 'المسارات الوظيفية:',
      'resultsCount': 'عدد التخصصات والمسارات:',
      'noResults': 'لا توجد تخصصات مطابقة لبحثك. جرّب كلمة أخرى أو قسماً مختلفاً.',
      'viewDetails': 'عرض التفاصيل والنصائح',
      'coursesLabel': 'مواد دراسية ومحاور أساسية نموذجية',
      'adviceLabel': 'نصيحة قبل البداية',
      'closeBtn': 'إغلاق',
      'quizTitle': 'اختبار الميول المهنية السريع',
      'quizSubtitle': 'أجب عن 4 أسئلة قصيرة لاكتشاف المجالات والتخصصات الأنسب لك.',
      'quizDisclaimer':
          'تنويه استرشادي: هذا الاختبار أداة تأمل واستكشاف أولية مستلهمة من أطر إرشاد مهني عامة (مثل أنماط الاهتمام RIASEC ومفاهيم استكشاف المهن في O*NET ومعايير NCDA)، وليس تقييماً نفسياً أو تشخيصاً مهنياً رسمياً.',
      'questionOf': 'السؤال',
      'ofWord': 'من',
      'recommendedTitle': 'المجالات والتخصصات المقترحة لك',
      'applyFilter': 'عرض التخصصات المطابقة',
      'retakeQuiz': 'إعادة الاختبار',
      'sourcesTitle': 'المرجعيات والمنهجية',
      'sourcesBody':
          'يُنظّم محتوى التخصصات والاختبار لأغراض استكشافية وتعليمية بالاستناد إلى أطر إرشاد مهني عامة، منها نموذج هولاند للميول (RIASEC)، ومفاهيم استكشاف المهن (O*NET)، ومعايير الإرشاد المهني (NCDA).',
    },
    AppLang.es: {
      'header': 'CareerMap | Guía de Carrera',
      'heroTitle': 'Descubre tu Carrera Universitaria y Futuro Profesional con Confianza',
      'heroSubtitle':
          'Una plataforma abierta para estudiantes de todo el mundo para explorar carreras, habilidades clave y empleos del futuro.',
      'startQuiz': 'Hacer Test Vocacional',
      'searchHint': 'Buscar carreras, habilidades o empleos...',
      'selectInterest': 'Selecciona tu área de interés:',
      'skillsLabel': 'Habilidades Clave Requeridas:',
      'careersLabel': 'Salidas Profesionales:',
      'resultsCount': 'Carreras y áreas encontradas:',
      'noResults': 'No se encontraron carreras. Prueba otra palabra clave o categoría.',
      'viewDetails': 'Ver Detalles y Consejos',
      'coursesLabel': 'Asignaturas y Módulos Típicos',
      'adviceLabel': 'Consejo Antes de Empezar',
      'closeBtn': 'Cerrar',
      'quizTitle': 'Test Rápido de Intereses',
      'quizSubtitle': 'Responde 4 preguntas breves para descubrir tus áreas ideales.',
      'quizDisclaimer':
          'Nota orientativa: Este test rápido es una herramienta de reflexión inicial inspirada en marcos generales de orientación (como el modelo RIASEC, conceptos de exploración ocupacional de O*NET y principios de NCDA). No sustituye una evaluación profesional oficial.',
      'questionOf': 'Pregunta',
      'ofWord': 'de',
      'recommendedTitle': 'Áreas y Carreras Recomendadas Para Ti',
      'applyFilter': 'Ver Carreras Coincidentes',
      'retakeQuiz': 'Repetir Test',
      'sourcesTitle': 'Referencias y Metodología',
      'sourcesBody':
          'Las áreas y preguntas se organizan con fines educativos y exploratorios a partir de marcos generales de orientación profesional, incluyendo RIASEC, O*NET y estándares de NCDA.',
    },
    AppLang.fr: {
      'header': 'CareerMap | Guide d’Orientation',
      'heroTitle': 'Découvrez Votre Filière Universitaire et Parcours Professionnel',
      'heroSubtitle':
          'Une plateforme ouverte aux étudiants du monde entier pour explorer les études, les compétences clés et les métiers d’avenir.',
      'startQuiz': 'Faire le Quiz d’Orientation',
      'searchHint': 'Rechercher une filière, compétence ou métier...',
      'selectInterest': 'Choisissez votre domaine d’intérêt :',
      'skillsLabel': 'Compétences Clés Requises :',
      'careersLabel': 'Débouchés Professionnels :',
      'resultsCount': 'Filières trouvées :',
      'noResults': 'Aucune filière trouvée. Essayez un autre mot-clé ou domaine.',
      'viewDetails': 'Voir Détails & Conseils',
      'coursesLabel': 'Cours et Modules Types',
      'adviceLabel': 'Conseil Avant de Commencer',
      'closeBtn': 'Fermer',
      'quizTitle': 'Quiz Rapide d’Orientation',
      'quizSubtitle': 'Répondez à 4 questions courtes pour découvrir vos domaines idéaux.',
      'quizDisclaimer':
          'Note d’orientation : Ce quiz rapide est un outil d’exploration inspiré de cadres généraux d’orientation (modèle RIASEC, notions d’exploration O*NET et repères NCDA). Il ne remplace pas un bilan ou conseil professionnel officiel.',
      'questionOf': 'Question',
      'ofWord': 'sur',
      'recommendedTitle': 'Domaines et Filières Recommandés Pour Vous',
      'applyFilter': 'Afficher les Filières',
      'retakeQuiz': 'Recommencer',
      'sourcesTitle': 'Références et Méthodologie',
      'sourcesBody':
          'Les filières et questions sont structurées à des fins éducatives à partir de cadres généraux d’orientation professionnelle, notamment RIASEC, O*NET et les repères de la NCDA.',
    },
  };

  final List<QuizQuestion> quizQuestions = const [
    QuizQuestion(
      question: {
        AppLang.en: 'Which activity sounds most exciting to you?',
        AppLang.ar: 'أي نشاط يبدو الأكثر حماساً بالنسبة لك؟',
        AppLang.es: '¿Qué actividad te resulta más emocionante?',
        AppLang.fr: 'Quelle activité vous attire le plus ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'Building smart software, AI tools, or digital systems',
            AppLang.ar: 'بناء برامج ذكية، أدوات ذكاء اصطناعي، أو أنظمة رقمية',
            AppLang.es: 'Crear software inteligente, herramientas de IA o sistemas',
            AppLang.fr: 'Créer des logiciels intelligents, outils IA ou systèmes',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'Helping people stay healthy and understanding human biology',
            AppLang.ar: 'مساعدة الناس على صحة أفضل وفهم جسم الإنسان والعلوم الحيوية',
            AppLang.es: 'Ayudar a mejorar la salud y comprender la biología humana',
            AppLang.fr: 'Aider à préserver la santé et comprendre la biologie humaine',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'Designing sustainable energy or physical engineering solutions',
            AppLang.ar: 'تصميم حلول الطاقة المستدامة أو الأنظمة الهندسية التطبيقية',
            AppLang.es: 'Diseñar energía sostenible o soluciones de ingeniería',
            AppLang.fr: 'Concevoir des énergies durables ou des solutions d’ingénierie',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'Launching projects, leading teams, or analyzing markets',
            AppLang.ar: 'إطلاق المشاريع، قيادة الفرق، أو تحليل الأسواق والمال',
            AppLang.es: 'Lanzar proyectos, liderar equipos o analizar mercados',
            AppLang.fr: 'Lancer des projets, diriger des équipes ou analyser les marchés',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'Crafting digital experiences, interfaces, and creative media',
            AppLang.ar: 'تصميم التجارب الرقمية والواجهات والمحتوى الإعلامي الإبداعي',
            AppLang.es: 'Crear experiencias digitales, interfaces y medios creativos',
            AppLang.fr: 'Concevoir des expériences numériques, interfaces et médias',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'Exploring languages, literature, human behavior, or teaching',
            AppLang.ar: 'استكشاف اللغات والأدب والسلوك البشري أو التعليم والتربية',
            AppLang.es: 'Explorar idiomas, literatura, conducta humana o docencia',
            AppLang.fr: 'Explorer langues, littérature, psychologie, sociologie ou enseignement',
          },
        ),
        QuizOption(
          categoryKey: 'crafts_agri',
          text: {
            AppLang.en: 'Hands-on arts, carpentry, electrical/plumbing, sewing, or farming',
            AppLang.ar: 'الفنون، النجارة، الكهرباء والسباكة، الخياطة، أو الزراعة والبيئة',
            AppLang.es: 'Artes, carpintería, electricidad, fontanería, costura o agricultura',
            AppLang.fr: 'Arts, menuiserie, électricité, plomberie, couture ou agriculture',
          },
        ),
      ],
    ),
    QuizQuestion(
      question: {
        AppLang.en: 'What kind of environment do you enjoy working in?',
        AppLang.ar: 'في أي بيئة عمل تستمتع بالإنجاز أكثر؟',
        AppLang.es: '¿En qué tipo de entorno disfrutas más trabajar?',
        AppLang.fr: 'Dans quel environnement aimez-vous le plus travailler ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'Tech labs, remote/hybrid teams, and digital spaces',
            AppLang.ar: 'مختبرات التقنية وفرق العمل الرقمية والبيئات المتجددة',
            AppLang.es: 'Entornos tecnológicos, equipos digitales y en evolución',
            AppLang.fr: 'Environnements tech, équipes numériques et innovants',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'Hospitals, research centers, or care-focused organizations',
            AppLang.ar: 'المستشفيات ومراكز الأبحاث والمؤسسات الصحية',
            AppLang.es: 'Hospitales, centros de investigación u organizaciones de salud',
            AppLang.fr: 'Hôpitaux, centres de recherche ou structures de santé',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'Engineering studios, energy sites, and technical projects',
            AppLang.ar: 'مكاتب ومشاريع الهندسة والطاقة والأنظمة التطبيقية',
            AppLang.es: 'Estudios de ingeniería, proyectos técnicos y energía',
            AppLang.fr: 'Bureaux d’études, projets techniques et énergie',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'Startups, strategy rooms, and global business networks',
            AppLang.ar: 'الشركات الناشئة والتخطيط الاستراتيجي والأسواق العالمية',
            AppLang.es: 'Startups, planificación estratégica y negocios globales',
            AppLang.fr: 'Startups, stratégie d’entreprise et marchés mondiaux',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'Creative studios collaborating with product and media teams',
            AppLang.ar: 'استوديوهات رقمية وإعلامية بالتعاون مع فرق المنتجات والمحتوى',
            AppLang.es: 'Estudios creativos colaborando en diseño y medios',
            AppLang.fr: 'Studios créatifs en collaboration design et médias',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'Schools, universities, cultural centers, or community initiatives',
            AppLang.ar: 'المدارس والجامعات والمراكز الثقافية والمبادرات المجتمعية',
            AppLang.es: 'Escuelas, universidades, centros culturales o entornos sociales',
            AppLang.fr: 'Écoles, universités, centres culturels ou milieux sociaux',
          },
        ),
        QuizOption(
          categoryKey: 'crafts_agri',
          text: {
            AppLang.en: 'Workshops, art studios, field sites, farms, or greenhouses',
            AppLang.ar: 'الورش الفنية والحرفية، المواقع الميدانية، المزارع، أو البيوت المحمية',
            AppLang.es: 'Talleres, estudios de arte, obras o campos agrícolas',
            AppLang.fr: 'Ateliers, studios d’art, chantiers ou exploitations agricoles',
          },
        ),
      ],
    ),
    QuizQuestion(
      question: {
        AppLang.en: 'Which strength describes you best?',
        AppLang.ar: 'أي نقطة قوة تصفك بشكل أفضل؟',
        AppLang.es: '¿Qué fortaleza te describe mejor?',
        AppLang.fr: 'Quel point fort vous décrit le mieux ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'Logical problem-solving and analytical thinking',
            AppLang.ar: 'التفكير المنطقي وحل المشكلات التقنية',
            AppLang.es: 'Resolución lógica de problemas y pensamiento analítico',
            AppLang.fr: 'Résolution logique de problèmes et esprit analytique',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'Empathy, patience, and careful scientific observation',
            AppLang.ar: 'التعاطف، الصبر، والدقة العلمية والملاحظة',
            AppLang.es: 'Empatía, paciencia y observación científica cuidadosa',
            AppLang.fr: 'Empathie, patience et rigueur d’observation scientifique',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'Applying math, physics, and structured system design',
            AppLang.ar: 'تطبيق الرياضيات والفيزياء وتصميم الأنظمة المنظمة',
            AppLang.es: 'Aplicar matemáticas, física y diseño estructurado',
            AppLang.fr: 'Appliquer les maths, la physique et la conception système',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'Decision-making, communication, and financial/strategic sense',
            AppLang.ar: 'اتخاذ القرار، التواصل، والحس المالي والاستراتيجي',
            AppLang.es: 'Toma de decisiones, comunicación y visión estratégica',
            AppLang.fr: 'Prise de décision, communication et sens stratégique',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'Visual imagination, empathy for users, and storytelling',
            AppLang.ar: 'الخيال البصري، فهم احتياجات المستخدم، والسرد الرقمي',
            AppLang.es: 'Imaginación visual, empatía con el usuario y narrativa',
            AppLang.fr: 'Imagination visuelle, empathie utilisateur et narration',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'Expressive communication, critical reading, and understanding people',
            AppLang.ar: 'القدرة على التعبير والقراءة النقدية وفهم الناس والمجتمع',
            AppLang.es: 'Comunicación expresiva, lectura crítica y comprensión social',
            AppLang.fr: 'Expression claire, lecture critique et écoute humaine',
          },
        ),
        QuizOption(
          categoryKey: 'crafts_agri',
          text: {
            AppLang.en: 'Manual dexterity, artistic sense, safety care, and patience with nature',
            AppLang.ar: 'المهارة اليدوية، الحس الفني، مراعاة السلامة، والصبر مع الطبيعة',
            AppLang.es: 'Destreza manual, sensibilidad artística y cuidado del entorno',
            AppLang.fr: 'Dextérité manuelle, sens artistique et soin du vivant',
          },
        ),
      ],
    ),
    QuizQuestion(
      question: {
        AppLang.en: 'What impact do you want your future career to have?',
        AppLang.ar: 'ما الأثر الذي تطمح أن يتركه مستقبلك المهني؟',
        AppLang.es: '¿Qué impacto deseas generar con tu carrera?',
        AppLang.fr: 'Quel impact souhaitez-vous avoir avec votre carrière ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'Powering smarter tools and safer digital experiences',
            AppLang.ar: 'بناء أدوات أذكى وتجارب رقمية أكثر أماناً وكفاءة',
            AppLang.es: 'Impulsar herramientas más inteligentes y seguras',
            AppLang.fr: 'Créer des outils plus intelligents et plus sûrs',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'Improving quality of life and advancing medical care',
            AppLang.ar: 'تحسين جودة حياة الناس وتطوير الرعاية الصحية',
            AppLang.es: 'Mejorar la calidad de vida y avanzar en salud',
            AppLang.fr: 'Améliorer la qualité de vie et faire progresser la santé',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'Building clean energy and sustainable infrastructure',
            AppLang.ar: 'بناء طاقة نظيفة وبنية تحتية مستدامة للمستقبل',
            AppLang.es: 'Construir energía limpia e infraestructura sostenible',
            AppLang.fr: 'Développer une énergie propre et des infrastructures durables',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'Growing impactful ventures and sustainable economies',
            AppLang.ar: 'تنمية مشاريع مؤثرة ودعم اقتصادات مزدهرة ومستدامة',
            AppLang.es: 'Hacer crecer proyectos con impacto y economías sólidas',
            AppLang.fr: 'Développer des projets à fort impact et des économies durables',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'Making digital ideas clear, accessible, and engaging',
            AppLang.ar: 'جعل الأفكار الرقمية واضحة وممتعة وسهلة الوصول',
            AppLang.es: 'Hacer ideas digitales claras, accesibles y atractivas',
            AppLang.fr: 'Rendre les idées numériques claires et accessibles',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'Educating generations, bridging cultures, and strengthening communities',
            AppLang.ar: 'تعليم الأجيال، التقريب بين الثقافات، وتعزيز التماسك المجتمعي',
            AppLang.es: 'Educar, conectar culturas y fortalecer la comunidad',
            AppLang.fr: 'Éduquer, relier les cultures et renforcer le lien social',
          },
        ),
        QuizOption(
          categoryKey: 'crafts_agri',
          text: {
            AppLang.en: 'Creating lasting crafted works, reliable spaces, and healthy food',
            AppLang.ar: 'إنتاج أعمال فنية وحرفية متقنة، خدمات موثوقة، وغذاء مستدام',
            AppLang.es: 'Crear obras duraderas, servicios fiables y alimentos sanos',
            AppLang.fr: 'Créer des œuvres durables, des services fiables et une alimentation saine',
          },
        ),
      ],
    ),
  ];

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
    CategoryItem(
      key: 'design',
      labels: {
        AppLang.en: 'Design & Media',
        AppLang.ar: 'التصميم والإعلام',
        AppLang.es: 'Diseño y Medios',
        AppLang.fr: 'Design & Médias',
      },
    ),
    CategoryItem(
      key: 'humanities',
      labels: {
        AppLang.en: 'Languages, Humanities & Education',
        AppLang.ar: 'اللغات، الإنسانيات والتربية',
        AppLang.es: 'Humanidades, Idiomas y Educación',
        AppLang.fr: 'Langues, Sciences Humaines & Éducation',
      },
    ),
    CategoryItem(
      key: 'crafts_agri',
      labels: {
        AppLang.en: 'Arts, Crafts & Agriculture',
        AppLang.ar: 'الفنون، الحرف والزراعة',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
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
      courses: {
        AppLang.en: ['Data Structures & Algorithms', 'Machine Learning', 'Database Systems', 'Linear Algebra'],
        AppLang.ar: ['هياكل البيانات والخوارزميات', 'تعلم الآلة', 'قواعد البيانات', 'الجبر الخطي'],
        AppLang.es: ['Estructuras de Datos y Algoritmos', 'Aprendizaje Automático', 'Bases de Datos', 'Álgebra Lineal'],
        AppLang.fr: ['Structures de Données & Algorithmes', 'Apprentissage Automatique', 'Bases de Données', 'Algèbre Linéaire'],
      },
      advice: {
        AppLang.en:
            'Start learning Python basics early and build small personal coding projects to strengthen problem-solving.',
        AppLang.ar:
            'ابدأ بتعلّم أساسيات لغة Python مبكراً وابنِ مشاريع برمجية صغيرة لتقوية مهارة حل المشكلات.',
        AppLang.es:
            'Empieza a aprender lo básico de Python pronto y crea pequeños proyectos propios para mejorar tu lógica.',
        AppLang.fr:
            'Commencez tôt à apprendre les bases de Python et réalisez de petits projets pour renforcer votre logique.',
      },
      icon: Icons.computer,
    ),
    CareerTrack(
      categoryKey: 'tech',
      title: {
        AppLang.en: 'Cybersecurity & Cloud Systems',
        AppLang.ar: 'الأمن السيبراني والأنظمة السحابية',
        AppLang.es: 'Ciberseguridad y Sistemas en la Nube',
        AppLang.fr: 'Cybersécurité et Systèmes Cloud',
      },
      category: {
        AppLang.en: 'Tech & Data',
        AppLang.ar: 'التقنية والبيانات',
        AppLang.es: 'Tecnología y Datos',
        AppLang.fr: 'Tech & Données',
      },
      summary: {
        AppLang.en:
            'Protect digital networks, secure user data, and manage resilient cloud infrastructure for global organizations.',
        AppLang.ar:
            'حماية الشبكات الرقمية، تأمين البيانات، وإدارة البنية السحابية للمؤسسات حول العالم.',
        AppLang.es:
            'Protege redes digitales, asegura datos y gestiona infraestructuras en la nube para organizaciones globales.',
        AppLang.fr:
            'Protégez les réseaux numériques, sécurisez les données et gérez les infrastructures cloud des organisations.',
      },
      skills: {
        AppLang.en: ['Network Security', 'Risk Assessment', 'Linux & Cloud'],
        AppLang.ar: ['أمن الشبكات', 'تقييم المخاطر', 'الحوسبة السحابية'],
        AppLang.es: ['Seguridad de Redes', 'Evaluación de Riesgos', 'Nube y Linux'],
        AppLang.fr: ['Sécurité Réseau', 'Analyse des Risques', 'Cloud & Linux'],
      },
      careers: {
        AppLang.en: ['Security Analyst', 'Cloud Architect', 'Ethical Hacker'],
        AppLang.ar: ['محلل أمن سيبراني', 'مهندس سحابة', 'مختبر اختراق'],
        AppLang.es: ['Analista de Seguridad', 'Arquitecto Cloud', 'Hacker Ético'],
        AppLang.fr: ['Analyste Sécurité', 'Architecte Cloud', 'Pentester'],
      },
      courses: {
        AppLang.en: ['Computer Networks', 'Cryptography', 'Operating Systems', 'Cloud Architecture'],
        AppLang.ar: ['شبكات الحاسب', 'التشفير وأمن المعلومات', 'أنظمة التشغيل', 'معمارية السحابة'],
        AppLang.es: ['Redes de Computadoras', 'Criptografía', 'Sistemas Operativos', 'Arquitectura Cloud'],
        AppLang.fr: ['Réseaux Informatiques', 'Cryptographie', 'Systèmes d’Exploitation', 'Architecture Cloud'],
      },
      advice: {
        AppLang.en:
            'Practice using Linux commands and understand how the internet, IP addresses, and firewalls work.',
        AppLang.ar:
            'تدرّب على استخدام أوامر نظام Linux وافهم طريقة عمل الشبكات وعناوين IP وجدران الحماية.',
        AppLang.es:
            'Practica comandos de Linux y comprende cómo funcionan las redes, las direcciones IP y los cortafuegos.',
        AppLang.fr:
            'Pratiquez les commandes Linux et comprenez le fonctionnement des réseaux, des adresses IP et des pare-feu.',
      },
      icon: Icons.security,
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
      courses: {
        AppLang.en: ['Human Anatomy', 'Physiology', 'Pathology', 'Clinical Skills'],
        AppLang.ar: ['علم التشريح', 'علم وظائف الأعضاء', 'علم الأمراض', 'المهارات السريرية'],
        AppLang.es: ['Anatomía Humana', 'Fisiología', 'Patología', 'Habilidades Clínicas'],
        AppLang.fr: ['Anatomie Humaine', 'Physiologie', 'Pathologie', 'Compétences Cliniques'],
      },
      advice: {
        AppLang.en:
            'Volunteer in community health initiatives and build strong habits in biology, chemistry, and time management.',
        AppLang.ar:
            'تطوّع في المبادرات الصحية المجتمعية وطوّر أساساً قوياً في الأحياء والكيمياء وإدارة الوقت.',
        AppLang.es:
            'Participa como voluntario en salud comunitaria y fortalece tus bases en biología, química y gestión del tiempo.',
        AppLang.fr:
            'Faites du bénévolat dans la santé et renforcez vos bases en biologie, chimie et gestion du temps.',
      },
      icon: Icons.medical_services,
    ),
    CareerTrack(
      categoryKey: 'health',
      title: {
        AppLang.en: 'Pharmacy & Biotechnology',
        AppLang.ar: 'الصيدلة والتقنية الحيوية',
        AppLang.es: 'Farmacia y Biotecnología',
        AppLang.fr: 'Pharmacie et Biotechnologie',
      },
      category: {
        AppLang.en: 'Health Sciences',
        AppLang.ar: 'العلوم الصحية',
        AppLang.es: 'Ciencias de la Salud',
        AppLang.fr: 'Sciences de la Santé',
      },
      summary: {
        AppLang.en:
            'Develop innovative medications, study biological therapeutics, and ensure safe pharmaceutical care.',
        AppLang.ar:
            'تطوير الأدوية المبتكرة، دراسة العلاجات الحيوية، وضمان الاستخدام الآمن للدواء.',
        AppLang.es:
            'Desarrolla medicamentos innovadores, estudia terapias biológicas y garantiza el cuidado farmacéutico seguro.',
        AppLang.fr:
            'Développez des médicaments innovants, étudiez les biothérapies et assurez des soins pharmaceutiques sûrs.',
      },
      skills: {
        AppLang.en: ['Chemistry & Biology', 'Lab Precision', 'Patient Counseling'],
        AppLang.ar: ['الكيمياء والأحياء', 'الدقة المخبرية', 'الإرشاد الدوائي'],
        AppLang.es: ['Química y Biología', 'Precisión de Laboratorio', 'Atención al Paciente'],
        AppLang.fr: ['Chimie & Biologie', 'Rigueur en Laboratoire', 'Conseil Patient'],
      },
      careers: {
        AppLang.en: ['Clinical Pharmacist', 'Biotech Researcher', 'Regulatory Specialist'],
        AppLang.ar: ['صيدلي سريري', 'باحث تقنية حيوية', 'أخصائي شؤون دوائية'],
        AppLang.es: ['Farmacéutico Clínico', 'Investigador Biotecnológico', 'Especialista Regulatorio'],
        AppLang.fr: ['Pharmacien Clinicien', 'Chercheur Biotech', 'Spécialiste Réglementaire'],
      },
      courses: {
        AppLang.en: ['Organic Chemistry', 'Pharmacology', 'Molecular Biology', 'Pharmaceutics'],
        AppLang.ar: ['الكيمياء العضوية', 'علم الأدوية', 'الأحياء الجزيئية', 'الصيدلانيات'],
        AppLang.es: ['Química Orgánica', 'Farmacología', 'Biología Molecular', 'Farmacotecnia'],
        AppLang.fr: ['Chimie Organique', 'Pharmacologie', 'Biologie Moléculaire', 'Pharmacie Galénique'],
      },
      advice: {
        AppLang.en:
            'Focus on organic chemistry concepts and enjoy laboratory experiments with high accuracy and patience.',
        AppLang.ar:
            'ركّز على مفاهيم الكيمياء العضوية وتدرّب على الدقة والصبر أثناء التجارب المخبرية.',
        AppLang.es:
            'Enfócate en la química orgánica y disfruta del trabajo de laboratorio con alta precisión y paciencia.',
        AppLang.fr:
            'Concentrez-vous sur la chimie organique et cultivez la précision et la patience en laboratoire.',
      },
      icon: Icons.biotech,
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
      courses: {
        AppLang.en: ['Thermodynamics', 'Solar & Wind Systems', 'Calculus & Physics', 'Environmental Engineering'],
        AppLang.ar: ['الديناميكا الحرارية', 'أنظمة الطاقة الشمسية والرياح', 'التفاضل والتكامل والفيزياء', 'الهندسة البيئية'],
        AppLang.es: ['Termodinámica', 'Energía Solar y Eólica', 'Cálculo y Física', 'Ingeniería Ambiental'],
        AppLang.fr: ['Thermodynamique', 'Énergie Solaire & Éolienne', 'Calcul & Physique', 'Génie Environnemental'],
      },
      advice: {
        AppLang.en:
            'Strengthen your calculus and physics foundations and explore hands-on science or robotics clubs.',
        AppLang.ar:
            'قوِّ أساسك في الرياضيات والفيزياء وشارك في أندية العلوم أو الروبوتات والتجارب العملية.',
        AppLang.es:
            'Refuerza tus bases en cálculo y física y participa en clubes de ciencia o robótica.',
        AppLang.fr:
            'Renforcez vos bases en mathématiques et physique et rejoignez des clubs scientifiques ou de robotique.',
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
      courses: {
        AppLang.en: ['Principles of Management', 'Marketing Strategy', 'Corporate Finance', 'Organizational Behavior'],
        AppLang.ar: ['مبادئ الإدارة', 'استراتيجيات التسويق', 'تمويل الشركات', 'السلوك التنظيمي'],
        AppLang.es: ['Principios de Gestión', 'Estrategia de Marketing', 'Finanzas Corporativas', 'Comportamiento Organizacional'],
        AppLang.fr: ['Principes de Management', 'Stratégie Marketing', 'Finance d’Entreprise', 'Comportement Organisationnel'],
      },
      advice: {
        AppLang.en:
            'Try launching a small student project or online store to learn teamwork, budgeting, and customer needs.',
        AppLang.ar:
            'جرّب إطلاق مشروع طلابي صغير أو متجر إلكتروني لتتعلّم العمل الجماعي والميزانية وفهم العملاء.',
        AppLang.es:
            'Intenta lanzar un pequeño proyecto estudiantil para aprender trabajo en equipo, presupuestos y trato con clientes.',
        AppLang.fr:
            'Lancez un petit projet étudiant pour apprendre le travail d’équipe, la gestion de budget et l’écoute client.',
      },
      icon: Icons.business_center,
    ),
    CareerTrack(
      categoryKey: 'business',
      title: {
        AppLang.en: 'Finance & Digital Economy',
        AppLang.ar: 'المالية والاقتصاد الرقمي',
        AppLang.es: 'Finanzas y Economía Digital',
        AppLang.fr: 'Finance et Économie Numérique',
      },
      category: {
        AppLang.en: 'Business & Economy',
        AppLang.ar: 'الأعمال والاقتصاد',
        AppLang.es: 'Negocios y Economía',
        AppLang.fr: 'Commerce & Économie',
      },
      summary: {
        AppLang.en:
            'Analyze global markets, manage investments, and innovate in financial technology (FinTech).',
        AppLang.ar:
            'تحليل الأسواق العالمية، إدارة الاستثمارات، والابتكار في التقنيات المالية.',
        AppLang.es:
            'Analiza mercados globales, gestiona inversiones e innova en tecnología financiera (FinTech).',
        AppLang.fr:
            'Analysez les marchés mondiaux, gérez les investissements et innovez dans la FinTech.',
      },
      skills: {
        AppLang.en: ['Quantitative Analysis', 'Economics', 'Risk Management'],
        AppLang.ar: ['التحليل الكمي', 'الاقتصاد', 'إدارة المخاطر'],
        AppLang.es: ['Análisis Cuantitativo', 'Economía', 'Gestión de Riesgos'],
        AppLang.fr: ['Analyse Quantitative', 'Économie', 'Gestion des Risques'],
      },
      careers: {
        AppLang.en: ['Financial Analyst', 'Investment Manager', 'FinTech Specialist'],
        AppLang.ar: ['محلل مالي', 'مدير استثمار', 'أخصائي تقنية مالية'],
        AppLang.es: ['Analista Financiero', 'Gestor de Inversiones', 'Especialista FinTech'],
        AppLang.fr: ['Analyste Financier', 'Gérant de Portefeuille', 'Spécialiste FinTech'],
      },
      courses: {
        AppLang.en: ['Macroeconomics', 'Investment Analysis', 'Financial Modeling', 'Digital Payments & FinTech'],
        AppLang.ar: ['الاقتصاد الكلي', 'تحليل الاستثمارات', 'النمذجة المالية', 'المدفوعات والتقنية المالية'],
        AppLang.es: ['Macroeconomía', 'Análisis de Inversiones', 'Modelado Financiero', 'Pagos Digitales y FinTech'],
        AppLang.fr: ['Macroéconomie', 'Analyse des Investissements', 'Modélisation Financière', 'Paiements Numériques & FinTech'],
      },
      advice: {
        AppLang.en:
            'Learn spreadsheet modeling (Excel/Sheets) and follow global economic news to see theory in action.',
        AppLang.ar:
            'تعلّم الجداول المالية (Excel/Sheets) وتابع الأخبار الاقتصادية العالمية لربط النظرية بالواقع.',
        AppLang.es:
            'Aprende hojas de cálculo (Excel/Sheets) y sigue las noticias económicas globales para ver la teoría en acción.',
        AppLang.fr:
            'Maîtrisez les tableurs (Excel/Sheets) et suivez l’actualité économique mondiale pour relier théorie et pratique.',
      },
      icon: Icons.trending_up,
    ),
    CareerTrack(
      categoryKey: 'design',
      title: {
        AppLang.en: 'UX/UI Design & Digital Media',
        AppLang.ar: 'تصميم تجربة المستخدم والإعلام الرقمي',
        AppLang.es: 'Diseño UX/UI y Medios Digitales',
        AppLang.fr: 'Design UX/UI et Médias Numériques',
      },
      category: {
        AppLang.en: 'Design & Media',
        AppLang.ar: 'التصميم والإعلام',
        AppLang.es: 'Diseño y Medios',
        AppLang.fr: 'Design & Médias',
      },
      summary: {
        AppLang.en:
            'Craft intuitive digital products, visual identities, and interactive storytelling for global audiences.',
        AppLang.ar:
            'تصميم المنتجات الرقمية سهلة الاستخدام، الهويات البصرية، والمحتوى التفاعلي للجمهور العالمي.',
        AppLang.es:
            'Crea productos digitales intuitivos, identidades visuales y narrativa interactiva para audiencias globales.',
        AppLang.fr:
            'Concevez des produits numériques intuitifs, des identités visuelles et des contenus interactifs.',
      },
      skills: {
        AppLang.en: ['User Research', 'Visual Design', 'Prototyping'],
        AppLang.ar: ['أبحاث المستخدمين', 'التصميم البصري', 'النماذج الأولية'],
        AppLang.es: ['Investigación UX', 'Diseño Visual', 'Prototipado'],
        AppLang.fr: ['Recherche Utilisateur', 'Design Visuel', 'Prototypage'],
      },
      careers: {
        AppLang.en: ['UX/UI Designer', 'Product Designer', 'Creative Director'],
        AppLang.ar: ['مصمم تجربة مستخدم', 'مصمم منتجات رقمية', 'مدير إبداعي'],
        AppLang.es: ['Diseñador UX/UI', 'Diseñador de Producto', 'Director Creativo'],
        AppLang.fr: ['Designer UX/UI', 'Product Designer', 'Directeur Créatif'],
      },
      courses: {
        AppLang.en: ['Human-Computer Interaction', 'Typography & Color', 'Wireframing & Prototyping', 'Digital Storytelling'],
        AppLang.ar: ['التفاعل بين الإنسان والحاسوب', 'الخطوط والألوان', 'تصميم النماذج الأولية', 'السرد الرقمي'],
        AppLang.es: ['Interacción Humano-Computadora', 'Tipografía y Color', 'Prototipado UX', 'Narrativa Digital'],
        AppLang.fr: ['Interaction Homme-Machine', 'Typographie & Couleur', 'Prototypage UX', 'Narration Numérique'],
      },
      advice: {
        AppLang.en:
            'Start building a visual portfolio using free design tools like Figma and redesign apps you use daily.',
        AppLang.ar:
            'ابدأ ببناء معرض أعمال بصري باستخدام أدوات مجانية مثل Figma وأعد تصميم واجهات تطبيقات تستخدمها يومياً.',
        AppLang.es:
            'Crea un portafolio visual con herramientas gratuitas como Figma y rediseña aplicaciones que uses a diario.',
        AppLang.fr:
            'Créez un portfolio visuel avec des outils gratuits comme Figma et repensez des applications du quotidien.',
      },
      icon: Icons.palette,
    ),
    CareerTrack(
      categoryKey: 'humanities',
      title: {
        AppLang.en: 'Languages, Literature & Translation',
        AppLang.ar: 'اللغات، الأدب والترجمة',
        AppLang.es: 'Idiomas, Literatura y Traducción',
        AppLang.fr: 'Langues, Littérature et Traduction',
      },
      category: {
        AppLang.en: 'Languages, Humanities & Education',
        AppLang.ar: 'اللغات، الإنسانيات والتربية',
        AppLang.es: 'Humanidades, Idiomas y Educación',
        AppLang.fr: 'Langues, Sciences Humaines & Éducation',
      },
      summary: {
        AppLang.en:
            'Analyze literary texts, master foreign languages, and bridge cultures through accurate translation and communication.',
        AppLang.ar:
            'تحليل النصوص الأدبية، إتقان اللغات، والتقريب بين الثقافات عبر الترجمة الدقيقة والتواصل اللغوي.',
        AppLang.es:
            'Analiza textos literarios, domina idiomas y conecta culturas mediante la traducción y la comunicación.',
        AppLang.fr:
            'Analysez les textes littéraires, maîtrisez les langues et rapprochez les cultures par la traduction.',
      },
      skills: {
        AppLang.en: ['Language Proficiency', 'Critical Reading', 'Cultural Awareness'],
        AppLang.ar: ['إتقان اللغات', 'القراءة النقدية', 'الوعي الثقافي'],
        AppLang.es: ['Dominio de Idiomas', 'Lectura Crítica', 'Sensibilidad Cultural'],
        AppLang.fr: ['Maîtrise des Langues', 'Lecture Critique', 'Sensibilité Culturelle'],
      },
      careers: {
        AppLang.en: ['Translator / Interpreter', 'Content Editor', 'Linguist / Cultural Specialist'],
        AppLang.ar: ['مترجم أو مترجم فوري', 'محرر لغوي ومحتوى', 'أخصائي لغويات وثقافة'],
        AppLang.es: ['Traductor / Intérprete', 'Editor de Contenido', 'Especialista Lingüístico'],
        AppLang.fr: ['Traducteur / Interprète', 'Éditeur de Contenu', 'Spécialiste Linguistique'],
      },
      courses: {
        AppLang.en: ['Comparative Literature', 'Syntax & Semantics', 'Translation Theory', 'Academic Writing'],
        AppLang.ar: ['الأدب المقارن', 'النحو والدلالة', 'نظريات الترجمة', 'الكتابة والتحرير'],
        AppLang.es: ['Literatura Comparada', 'Gramática y Semántica', 'Teoría de la Traducción', 'Redacción'],
        AppLang.fr: ['Littérature Comparée', 'Syntaxe & Sémantique', 'Traductologie', 'Rédaction'],
      },
      advice: {
        AppLang.en:
            'Read diverse books and articles regularly, write short summaries in your target languages, and listen to native media.',
        AppLang.ar:
            'اقرأ كتباً ومقالات متنوعة بانتظام، واكتب ملخصات قصيرة باللغة المستهدفة لتقوية الثروة اللغوية والأسلوب.',
        AppLang.es:
            'Lee libros y artículos variados con regularidad y redacta resúmenes breves para mejorar tu expresión.',
        AppLang.fr:
            'Lisez régulièrement des œuvres variées et rédigez de courts résumés pour affiner votre style.',
      },
      icon: Icons.translate,
    ),
    CareerTrack(
      categoryKey: 'humanities',
      title: {
        AppLang.en: 'Psychology & Behavioral Sciences',
        AppLang.ar: 'علم النفس والعلوم السلوكية',
        AppLang.es: 'Psicología y Ciencias del Comportamiento',
        AppLang.fr: 'Psychologie et Sciences du Comportement',
      },
      category: {
        AppLang.en: 'Languages, Humanities & Education',
        AppLang.ar: 'اللغات، الإنسانيات والتربية',
        AppLang.es: 'Humanidades, Idiomas y Educación',
        AppLang.fr: 'Langues, Sciences Humaines & Éducation',
      },
      summary: {
        AppLang.en:
            'Study human mind, emotions, learning, and behavior using scientific observation and ethical practice.',
        AppLang.ar:
            'دراسة العقل البشري، الانفعالات، التعلم، والسلوك بأسلوب علمي وممارسة أخلاقية مسؤولة.',
        AppLang.es:
            'Estudia la mente humana, las emociones, el aprendizaje y la conducta con método científico y ética.',
        AppLang.fr:
            'Étudiez l’esprit humain, les émotions, l’apprentissage et les comportements avec rigueur et éthique.',
      },
      skills: {
        AppLang.en: ['Active Listening', 'Empathy & Ethics', 'Research Methods'],
        AppLang.ar: ['الاستماع الفعّال', 'التعاطف والأخلاقيات', 'مناهج البحث'],
        AppLang.es: ['Escucha Activa', 'Empatía y Ética', 'Métodos de Investigación'],
        AppLang.fr: ['Écoute Active', 'Empathie & Éthique', 'Méthodes de Recherche'],
      },
      careers: {
        AppLang.en: ['Educational / HR Specialist', 'Behavioral Researcher', 'Counselor (with licensure)'],
        AppLang.ar: ['أخصائي إرشاد أو موارد بشرية', 'باحث سلوكي', 'مرشد نفسي (بعد التراخيص)'],
        AppLang.es: ['Especialista Educativo / RR. HH.', 'Investigador Conductual', 'Orientador (con habilitación)'],
        AppLang.fr: ['Spécialiste Éducation / RH', 'Chercheur en Comportement', 'Conseiller (selon habilitation)'],
      },
      courses: {
        AppLang.en: ['Developmental Psychology', 'Cognitive Psychology', 'Social Psychology', 'Research & Statistics'],
        AppLang.ar: ['علم النفس التطوري', 'علم النفس المعرفي', 'علم النفس الاجتماعي', 'مناهج البحث والإحصاء'],
        AppLang.es: ['Psicología del Desarrollo', 'Psicología Cognitiva', 'Psicología Social', 'Estadística Aplicada'],
        AppLang.fr: ['Psychologie du Développement', 'Psychologie Cognitive', 'Psychologie Sociale', 'Méthodologie'],
      },
      advice: {
        AppLang.en:
            'Develop strong listening skills, read introductory psychology books, and keep a reflective journal.',
        AppLang.ar:
            'نمِّ مهارة الإنصات والوعي الذاتي، واقرأ مراجع تمهيدية موثوقة في علم النفس قبل التخصص.',
        AppLang.es:
            'Cultiva la escucha activa, lee introducciones fiables a la psicología y lleva un diario reflexivo.',
        AppLang.fr:
            'Développez l’écoute active, lisez des introductions rigoureuses à la psychologie et tenez un journal.',
      },
      icon: Icons.psychology,
    ),
    CareerTrack(
      categoryKey: 'humanities',
      title: {
        AppLang.en: 'Sociology & Social Studies',
        AppLang.ar: 'علم الاجتماع والدراسات الاجتماعية',
        AppLang.es: 'Sociología y Estudios Sociales',
        AppLang.fr: 'Sociologie et Études Sociales',
      },
      category: {
        AppLang.en: 'Languages, Humanities & Education',
        AppLang.ar: 'اللغات، الإنسانيات والتربية',
        AppLang.es: 'Humanidades, Idiomas y Educación',
        AppLang.fr: 'Langues, Sciences Humaines & Éducation',
      },
      summary: {
        AppLang.en:
            'Examine social structures, institutions, cultural shifts, and community needs through data and field study.',
        AppLang.ar:
            'فهم البنى الاجتماعية، المؤسسات، التحولات الثقافية، واحتياجات المجتمع عبر البحث والدراسة الميدانية.',
        AppLang.es:
            'Analiza estructuras sociales, instituciones, cambios culturales y necesidades comunitarias.',
        AppLang.fr:
            'Analysez les structures sociales, les institutions, les mutations culturelles et les besoins collectifs.',
      },
      skills: {
        AppLang.en: ['Social Analysis', 'Survey & Field Research', 'Report Writing'],
        AppLang.ar: ['التحليل الاجتماعي', 'البحث الميداني والاستبيانات', 'كتابة التقارير'],
        AppLang.es: ['Análisis Social', 'Investigación de Campo', 'Redacción de Informes'],
        AppLang.fr: ['Analyse Sociale', 'Enquête de Terrain', 'Rédaction de Rapports'],
      },
      careers: {
        AppLang.en: ['Social Researcher', 'Community Program Specialist', 'Policy / NGO Analyst'],
        AppLang.ar: ['باحث اجتماعي', 'أخصائي برامج مجتمعية', 'محلل تنمية ومبادرات'],
        AppLang.es: ['Investigador Social', 'Gestor de Programas Sociales', 'Analista Comunitario'],
        AppLang.fr: ['Chercheur en Sociologie', 'Chargé de Projets Sociaux', 'Analyste Associatif'],
      },
      courses: {
        AppLang.en: ['Introduction to Sociology', 'Social Research Methods', 'Urban & Family Studies', 'Public Policy'],
        AppLang.ar: ['مقدمة في علم الاجتماع', 'مناهج البحث الاجتماعي', 'دراسات الأسرة والمجتمع', 'السياسات الاجتماعية'],
        AppLang.es: ['Introducción a la Sociología', 'Métodos de Investigación Social', 'Estudios Comunitarios', 'Política Social'],
        AppLang.fr: ['Introduction à la Sociologie', 'Méthodes d’Enquête', 'Études Sociales', 'Politiques Publiques'],
      },
      advice: {
        AppLang.en:
            'Observe everyday community dynamics thoughtfully and practice summarizing real social issues objectively.',
        AppLang.ar:
            'تأمّل الظواهر المجتمعية بموضوعية، وتدرّب على جمع المعلومات وتحليلها بعيداً عن الأحكام المسبقة.',
        AppLang.es:
            'Observa los fenómenos sociales con objetividad y practica analizar datos sin prejuicios.',
        AppLang.fr:
            'Observez les réalités sociales avec objectivité et exercez-vous à analyser des faits sans préjugés.',
      },
      icon: Icons.groups,
    ),
    CareerTrack(
      categoryKey: 'humanities',
      title: {
        AppLang.en: 'Education & Teaching',
        AppLang.ar: 'التربية والتعليم',
        AppLang.es: 'Educación y Docencia',
        AppLang.fr: 'Éducation et Enseignement',
      },
      category: {
        AppLang.en: 'Languages, Humanities & Education',
        AppLang.ar: 'اللغات، الإنسانيات والتربية',
        AppLang.es: 'Humanidades, Idiomas y Educación',
        AppLang.fr: 'Langues, Sciences Humaines & Éducation',
      },
      summary: {
        AppLang.en:
            'Design engaging lessons, support diverse learners, and build educational programs that inspire growth.',
        AppLang.ar:
            'تصميم الدروس التفاعلية، دعم أنماط التعلّم المختلفة، وبناء البرامج التعليمية التي تنمّي الطلاب.',
        AppLang.es:
            'Diseña clases dinámicas, apoya a distintos estudiantes y crea programas educativos efectivos.',
        AppLang.fr:
            'Concevez des cours vivants, accompagnez les apprenants et créez des dispositifs pédagogiques.',
      },
      skills: {
        AppLang.en: ['Clear Explanation', 'Patience & Classroom Care', 'Curriculum Planning'],
        AppLang.ar: ['تبسيط الشرح', 'الصبر والاحتواء التربوي', 'تخطيط الأنشطة التعليمية'],
        AppLang.es: ['Explicación Clara', 'Paciencia y Pedagogía', 'Planificación Didáctica'],
        AppLang.fr: ['Clarté Pédagogique', 'Patience & Bienveillance', 'Ingénierie Pédagogique'],
      },
      careers: {
        AppLang.en: ['Subject Teacher', 'Curriculum / Learning Designer', 'Educational Advisor'],
        AppLang.ar: ['معلم تخصصي', 'مصمم محتوى وبرامج تعليمية', 'مرشد وميسّر تعليمي'],
        AppLang.es: ['Docente / Profesor', 'Diseñador Instruccional', 'Asesor Educativo'],
        AppLang.fr: ['Enseignant', 'Concepteur Pédagogique', 'Conseiller Éducatif'],
      },
      courses: {
        AppLang.en: ['Educational Psychology', 'Teaching Methods', 'Curriculum Design', 'Classroom Assessment'],
        AppLang.ar: ['علم النفس التربوي', 'طرق التدريس', 'تصميم المناهج', 'التقويم التربوي'],
        AppLang.es: ['Psicología Educativa', 'Didáctica General', 'Diseño Curricular', 'Evaluación Educativa'],
        AppLang.fr: ['Psychologie de l’Éducation', 'Didactique', 'Conception de Programmes', 'Évaluation'],
      },
      advice: {
        AppLang.en:
            'Try tutoring classmates or explaining a topic simply in 3 minutes to test how clearly you communicate.',
        AppLang.ar:
            'جرّب شرح درس لزميل أو إعداد ملخص مبسّط لتختبري قدرتك على تبسيط الأفكار ومراعاة الفروق الفردية.',
        AppLang.es:
            'Ayuda a compañeros a repasar o explica un tema de forma sencilla para practicar tu didáctica.',
        AppLang.fr:
            'Aidez d’autres élèves à réviser ou expliquez une notion simplement pour tester votre pédagogie.',
      },
      icon: Icons.cast_for_education,
    ),
    CareerTrack(
      categoryKey: 'crafts_agri',
      title: {
        AppLang.en: 'Fine Arts & Applied Crafts',
        AppLang.ar: 'الفنون التشكيلية والتطبيقية',
        AppLang.es: 'Bellas Artes y Artes Aplicadas',
        AppLang.fr: 'Beaux-Arts et Arts Appliqués',
      },
      category: {
        AppLang.en: 'Arts, Crafts & Agriculture',
        AppLang.ar: 'الفنون، الحرف والزراعة',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      summary: {
        AppLang.en:
            'Create works in drawing, painting, sculpture, ceramics, and decorative crafts with expressive form.',
        AppLang.ar:
            'إبداع الأعمال الفنية في الرسم، التلوين، النحت، الخزف، والفنون التطبيقية بأسلوب بصري متكامل.',
        AppLang.es:
            'Crea obras de dibujo, pintura, escultura, cerámica y artes aplicadas con identidad visual.',
        AppLang.fr:
            'Créez des œuvres de dessin, peinture, sculpture, céramique et arts appliqués.',
      },
      skills: {
        AppLang.en: ['Drawing & Composition', 'Color & Texture Sense', 'Artistic Discipline'],
        AppLang.ar: ['الرسم والتكوين', 'إدراك الألوان والخامات', 'الاستمرارية الفنية'],
        AppLang.es: ['Dibujo y Composición', 'Color y Textura', 'Práctica Artística'],
        AppLang.fr: ['Dessin & Composition', 'Couleurs & Matières', 'Pratique Artistique'],
      },
      careers: {
        AppLang.en: ['Visual Artist / Painter', 'Sculptor / Ceramicist', 'Art Workshop Instructor'],
        AppLang.ar: ['فنان تشكيلي / رسام', 'نحّات أو خزّاف', 'مدرب ورش فنية'],
        AppLang.es: ['Artista Visual / Pintor', 'Escultor / Ceramista', 'Instructor de Taller'],
        AppLang.fr: ['Artiste Plasticien', 'Sculpteur / Céramiste', 'Animateur d’Atelier'],
      },
      courses: {
        AppLang.en: ['Fundamentals of Drawing', 'Color Theory & Painting', 'Sculpture & Ceramics', 'Art History'],
        AppLang.ar: ['أسس الرسم والتكوين', 'نظرية اللون والتصوير', 'النحت والخزف', 'تاريخ الفنون'],
        AppLang.es: ['Fundamentos de Dibujo', 'Teoría del Color', 'Escultura y Cerámica', 'Historia del Arte'],
        AppLang.fr: ['Bases du Dessin', 'Couleur & Peinture', 'Sculpture & Céramique', 'Histoire de l’Art'],
      },
      advice: {
        AppLang.en:
            'Keep a daily sketchbook and experiment with different pencils, paints, and textures without fear of mistakes.',
        AppLang.ar:
            'احتفظي بدفتر رسم يومي وجرّبي خامات متنوعة (الرصاص، الألوان، الخزف) لتطوير أسلوبك الخاص.',
        AppLang.es:
            'Mantén un cuaderno de bocetos diario y experimenta con distintos materiales sin temor a equivocarte.',
        AppLang.fr:
            'Tenez un carnet de croquis régulier et testez divers médiums pour développer votre regard.',
      },
      icon: Icons.brush,
    ),
    CareerTrack(
      categoryKey: 'crafts_agri',
      title: {
        AppLang.en: 'Carpentry, Electrical, Plumbing & Trades',
        AppLang.ar: 'النجارة، الكهرباء، السباكة والحرف',
        AppLang.es: 'Carpintería, Electricidad, Fontanería y Oficios',
        AppLang.fr: 'Menuiserie, Électricité, Plomberie & Métiers',
      },
      category: {
        AppLang.en: 'Arts, Crafts & Agriculture',
        AppLang.ar: 'الفنون، الحرف والزراعة',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      summary: {
        AppLang.en:
            'Build and maintain essential spaces through carpentry, electrical wiring, plumbing, and skilled craftwork.',
        AppLang.ar:
            'تنفيذ وصيانة الأعمال الأساسية في النجارة، التمديدات الكهربائية، السباكة، والحرف التطبيقية بدقة وسلامة.',
        AppLang.es:
            'Construye y mantiene espacios mediante carpintería, instalaciones eléctricas, fontanería y oficios técnicos.',
        AppLang.fr:
            'Réalisez et entretenez les installations en menuiserie, électricité, plomberie et métiers techniques.',
      },
      skills: {
        AppLang.en: ['Safety First', 'Technical Measurement', 'Practical Troubleshooting'],
        AppLang.ar: ['الالتزام بالسلامة', 'الدقة في القياس', 'تشخيص الأعطال عملياً'],
        AppLang.es: ['Seguridad Laboral', 'Medición Precisa', 'Resolución Práctica'],
        AppLang.fr: ['Sécurité Avant Tout', 'Mesures Précises', 'Diagnostic Pratique'],
      },
      careers: {
        AppLang.en: ['Woodworker / Carpenter', 'Electrical / Plumbing Technician', 'Maintenance & Craft Specialist'],
        AppLang.ar: ['نجّار أو حرفي خشب', 'فني تمديدات كهربائية أو سباكة', 'فني صيانة وحرف تطبيقية'],
        AppLang.es: ['Carpintero / Ebanista', 'Técnico Electricista / Fontanero', 'Especialista en Oficios'],
        AppLang.fr: ['Menuisier', 'Électricien / Plombier', 'Technicien des Métiers'],
      },
      courses: {
        AppLang.en: ['Workshop Safety & Tools', 'Woodworking & Joinery', 'Electrical Circuits & Wiring', 'Plumbing Systems'],
        AppLang.ar: ['السلامة المهنية والعدد', 'أعمال الخشب والنجارة', 'التمديدات والدوائر الكهربائية', 'أنظمة السباكة والمياه'],
        AppLang.es: ['Seguridad y Herramientas', 'Carpintería y Ensambles', 'Instalaciones Eléctricas', 'Sistemas de Fontanería'],
        AppLang.fr: ['Sécurité & Outillage', 'Travail du Bois', 'Installations Électriques', 'Plomberie & Réseaux'],
      },
      advice: {
        AppLang.en:
            'Prioritize safety rules and measuring accuracy, and learn through accredited vocational training and supervised practice.',
        AppLang.ar:
            'اجعلي قواعد السلامة ودقة القياس أولوية دائمة، وتدرّبي عبر برامج مهنية معتمدة بإشراف مختصين.',
        AppLang.es:
            'Prioriza siempre la seguridad y la precisión al medir, y fórmate con práctica supervisada.',
        AppLang.fr:
            'Faites de la sécurité et de la précision vos priorités et formez-vous par une pratique encadrée.',
      },
      icon: Icons.handyman,
    ),
    CareerTrack(
      categoryKey: 'crafts_agri',
      title: {
        AppLang.en: 'Sewing, Tailoring & Textile Craft',
        AppLang.ar: 'الخياطة، التفصيل والحرف النسيجية',
        AppLang.es: 'Costura, Patronaje y Artes Textiles',
        AppLang.fr: 'Couture, Modélisme & Arts Textiles',
      },
      category: {
        AppLang.en: 'Arts, Crafts & Agriculture',
        AppLang.ar: 'الفنون، الحرف والزراعة',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      summary: {
        AppLang.en:
            'Craft garments, patterns, alterations, and textile pieces with attention to fabric behavior and finishing.',
        AppLang.ar:
            'تصميم وتفصيل وخياطة الملابس والأعمال النسيجية مع فهم طبيعة الأقمشة ودقة التشطيب.',
        AppLang.es:
            'Confecciona prendas, patrones, arreglos y piezas textiles cuidando tejidos y acabados.',
        AppLang.fr:
            'Confectionnez vêtements, patrons, retouches et pièces textiles avec soin des matières et finitions.',
      },
      skills: {
        AppLang.en: ['Pattern & Measurement', 'Fabric Knowledge', 'Sewing & Finishing'],
        AppLang.ar: ['أخذ المقاسات والبترون', 'معرفة أنواع الأقمشة', 'الخياطة ودقة التشطيب'],
        AppLang.es: ['Patronaje y Medidas', 'Conocimiento de Tejidos', 'Costura y Acabados'],
        AppLang.fr: ['Patronage & Mesures', 'Connaissance des Tissus', 'Couture & Finitions'],
      },
      careers: {
        AppLang.en: ['Tailor / Garment Maker', 'Pattern Specialist', 'Custom Textile / Bridal Crafter'],
        AppLang.ar: ['خياط أو منفذ أزياء', 'مختص تفصيل وبترون', 'حرفي تطريز وأقمشة'],
        AppLang.es: ['Sastre / Confeccionista', 'Patronista', 'Artesano Textil'],
        AppLang.fr: ['Couturier / Confectionneur', 'Modéliste', 'Artisan Textile'],
      },
      courses: {
        AppLang.en: ['Garment Measurement & Drafting', 'Textile & Fabric Science', 'Machine & Hand Sewing', 'Alterations & Finishing'],
        AppLang.ar: ['أخذ المقاسات ورسم البترون', 'خامات الأقمشة والمنسوجات', 'تقنيات الخياطة اليدوية والآلية', 'التعديل والتشطيب'],
        AppLang.es: ['Toma de Medidas y Patronaje', 'Materiales Textiles', 'Técnicas de Costura', 'Arreglos y Acabados'],
        AppLang.fr: ['Prise de Mesures & Patronage', 'Sciences des Textiles', 'Techniques de Couture', 'Retouches & Finitions'],
      },
      advice: {
        AppLang.en:
            'Start with simple straight seams, basic alterations, and understanding how cotton, linen, and knit fabrics behave.',
        AppLang.ar:
            'ابدئي بالغرز الأساسية والتعديلات البسيطة وتعرّفي على سلوك الأقمشة المختلفة قبل تنفيذ قطع معقدة.',
        AppLang.es:
            'Empieza con costuras básicas y arreglos sencillos para conocer cómo responde cada tela.',
        AppLang.fr:
            'Commencez par des coutures simples et des retouches pour bien connaître le comportement des tissus.',
      },
      icon: Icons.checkroom,
    ),
    CareerTrack(
      categoryKey: 'crafts_agri',
      title: {
        AppLang.en: 'Agriculture & Sustainable Farming',
        AppLang.ar: 'الزراعة والعلوم الزراعية المستدامة',
        AppLang.es: 'Agricultura y Producción Sostenible',
        AppLang.fr: 'Agriculture et Production Durable',
      },
      category: {
        AppLang.en: 'Arts, Crafts & Agriculture',
        AppLang.ar: 'الفنون، الحرف والزراعة',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      summary: {
        AppLang.en:
            'Grow healthy crops, manage soil and water efficiently, and support sustainable food production.',
        AppLang.ar:
            'إنتاج المحاصيل، إدارة التربة والمياه بكفاءة، ودعم الزراعة المستدامة والأمن الغذائي.',
        AppLang.es:
            'Cultiva alimentos sanos, gestiona suelo y agua de forma eficiente e impulsa la agricultura sostenible.',
        AppLang.fr:
            'Cultivez des productions saines, gérez l’eau et les sols et soutenez une agriculture durable.',
      },
      skills: {
        AppLang.en: ['Plant & Soil Care', 'Water Efficiency', 'Field Observation'],
        AppLang.ar: ['العناية بالنبات والتربة', 'ترشيد الري والمياه', 'المتابعة الميدانية'],
        AppLang.es: ['Cuidado de Suelos y Cultivos', 'Uso Eficiente del Agua', 'Observación en Campo'],
        AppLang.fr: ['Soin des Sols & Cultures', 'Gestion de l’Eau', 'Observation Terrain'],
      },
      careers: {
        AppLang.en: ['Agronomist / Crop Specialist', 'Irrigation & Greenhouse Specialist', 'Sustainable Farm Manager'],
        AppLang.ar: ['مهندس أو أخصائي زراعي', 'أخصائي ري وبيوت محمية', 'مدير مزرعة أو مشروع زراعي'],
        AppLang.es: ['Agrónomo / Especialista Agrícola', 'Técnico de Riego e Invernaderos', 'Gestor Agrícola'],
        AppLang.fr: ['Agronome', 'Spécialiste Irrigation & Serres', 'Responsable d’Exploitation'],
      },
      courses: {
        AppLang.en: ['Soil Science & Fertility', 'Plant Production & Care', 'Irrigation Systems', 'Pest & Resource Management'],
        AppLang.ar: ['علوم التربة وخصوبتها', 'إنتاج النبات ورعايته', 'أنظمة الري الحديثة', 'إدارة الموارد والآفات'],
        AppLang.es: ['Ciencia del Suelo', 'Producción Vegetal', 'Sistemas de Riego', 'Manejo Sostenible'],
        AppLang.fr: ['Science des Sols', 'Production Végétale', 'Systèmes d’Irrigation', 'Gestion Durable'],
      },
      advice: {
        AppLang.en:
            'Start with a small balcony or garden plant, track sunlight and watering needs, and observe plant growth.',
        AppLang.ar:
            'ابدئي بزراعة نبتة أو حوض صغير وراقبي احتياجها للضوء والماء والتربة لتكوّني خبرة عملية مبكرة.',
        AppLang.es:
            'Empieza cuidando plantas en maceta o huerto y observa sus necesidades de luz, agua y suelo.',
        AppLang.fr:
            'Commencez par cultiver quelques plantes et observez leurs besoins en lumière, eau et sol.',
      },
      icon: Icons.eco,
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

  String _categoryLabel(String key, AppLang lang) {
    final item = categories.firstWhere(
      (c) => c.key == key,
      orElse: () => categories.first,
    );
    return item.labels[lang]!;
  }

  bool _matchesQuery(CareerTrack track, AppLang lang, String query) {
    if (query.trim().isEmpty) return true;
    final q = query.trim().toLowerCase();
    final title = track.title[lang]!.toLowerCase();
    final summary = track.summary[lang]!.toLowerCase();
    final skills = track.skills[lang]!.join(' ').toLowerCase();
    final careers = track.careers[lang]!.join(' ').toLowerCase();
    return title.contains(q) ||
        summary.contains(q) ||
        skills.contains(q) ||
        careers.contains(q);
  }

  void _openInterestQuiz(BuildContext context, AppLang lang) {
    final t = uiText[lang]!;
    final isRtl = lang == AppLang.ar;
    int stepIndex = 0;
    final Map<String, int> scores = {
      'tech': 0,
      'health': 0,
      'engineering': 0,
      'business': 0,
      'design': 0,
      'humanities': 0,
      'crafts_agri': 0,
    };

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final bool isFinished = stepIndex >= quizQuestions.length;

            String topCategoryKey = 'tech';
            int highestScore = -1;
            scores.forEach((key, value) {
              if (value > highestScore) {
                highestScore = value;
                topCategoryKey = key;
              }
            });

            final recommendedTracks = tracks
                .where((item) => item.categoryKey == topCategoryKey)
                .toList();

            return Directionality(
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              child: AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                title: Text(
                  t['quizTitle']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
                ),
                content: SingleChildScrollView(
                  child: SizedBox(
                    width: 480,
                    child: !isFinished
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${t['questionOf']!} ${stepIndex + 1} ${t['ofWord']!} ${quizQuestions.length}',
                                style: TextStyle(
                                  color: Colors.blueGrey.shade600,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 6),
                              LinearProgressIndicator(
                                value: (stepIndex + 1) / quizQuestions.length,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                t['quizDisclaimer']!,
                                style: TextStyle(
                                  color: Colors.blueGrey.shade600,
                                  fontSize: 12,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                quizQuestions[stepIndex].question[lang]!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 12),
                              ...quizQuestions[stepIndex].options.map(
                                    (opt) => Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: OutlinedButton(
                                        onPressed: () {
                                          setDialogState(() {
                                            scores[opt.categoryKey] =
                                                (scores[opt.categoryKey] ?? 0) + 1;
                                            stepIndex++;
                                          });
                                        },
                                        style: OutlinedButton.styleFrom(
                                          alignment: AlignmentDirectional.centerStart,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 12,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                        ),
                                        child: Text(
                                          opt.text[lang]!,
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                      ),
                                    ),
                                  ),
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                t['recommendedTitle']!,
                                style: TextStyle(
                                  color: Colors.blueGrey.shade700,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEFF6FF),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFFBFDBFE)),
                                ),
                                child: Text(
                                  _categoryLabel(topCategoryKey, lang),
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E3A8A),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              ...recommendedTracks.map(
                                (item) => ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: CircleAvatar(
                                    backgroundColor: const Color(0xFFDBEAFE),
                                    child: Icon(item.icon, color: const Color(0xFF1E3A8A)),
                                  ),
                                  title: Text(
                                    item.title[lang]!,
                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  subtitle: Text(
                                    item.careers[lang]!.join(' • '),
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                t['quizDisclaimer']!,
                                style: TextStyle(
                                  color: Colors.blueGrey.shade600,
                                  fontSize: 12,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
                actions: isFinished
                    ? [
                        TextButton(
                          onPressed: () {
                            setDialogState(() {
                              stepIndex = 0;
                              scores.updateAll((key, value) => 0);
                            });
                          },
                          child: Text(t['retakeQuiz']!),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              selectedCategoryKey = topCategoryKey;
                            });
                            Navigator.of(dialogContext).pop();
                          },
                          child: Text(t['applyFilter']!),
                        ),
                      ]
                    : [
                        TextButton(
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          child: Text(t['closeBtn']!),
                        ),
                      ],
              ),
            );
          },
        );
      },
    );
  }

  void _showTrackDetails(BuildContext context, CareerTrack track, AppLang lang) {
    final t = uiText[lang]!;
    final isRtl = lang == AppLang.ar;

    showDialog(
      context: context,
      builder: (context) => Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFDBEAFE),
                child: Icon(track.icon, color: const Color(0xFF1E3A8A)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  track.title[lang]!,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  track.summary[lang]!,
                  style: const TextStyle(fontSize: 14, height: 1.5),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.menu_book, size: 18, color: Color(0xFF1E3A8A)),
                    const SizedBox(width: 6),
                    Text(
                      t['coursesLabel']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Color(0xFF1E3A8A),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...track.courses[lang]!.map(
                  (course) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                        Expanded(child: Text(course)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFBFDBFE)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.lightbulb, size: 18, color: Color(0xFF1D4ED8)),
                          const SizedBox(width: 6),
                          Text(
                            t['adviceLabel']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E3A8A),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        track.advice[lang]!,
                        style: const TextStyle(fontSize: 14, height: 1.45),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                t['closeBtn']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.currentLang;
    final t = uiText[lang]!;
    final filteredTracks = tracks.where((item) {
      final matchesCategory =
          selectedCategoryKey == 'all' || item.categoryKey == selectedCategoryKey;
      return matchesCategory && _matchesQuery(item, lang, searchQuery);
    }).toList();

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
                    const SizedBox(height: 18),
                    ElevatedButton.icon(
                      onPressed: () => _openInterestQuiz(context, lang),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF1E3A8A),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.psychology_alt),
                      label: Text(
                        t['startQuiz']!,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: t['searchHint']!,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              searchQuery = '';
                            });
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: Colors.blueGrey.shade200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: Colors.blueGrey.shade200),
                  ),
                ),
              ),
              const SizedBox(height: 20),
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
              const SizedBox(height: 16),
              Text(
                '${t['resultsCount']!} ${filteredTracks.length}',
                style: TextStyle(
                  color: Colors.blueGrey.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              if (filteredTracks.isEmpty)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      t['noResults']!,
                      style: TextStyle(color: Colors.blueGrey.shade600, fontSize: 15),
                    ),
                  ),
                )
              else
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
                          const SizedBox(height: 12),
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: OutlinedButton.icon(
                              onPressed: () => _showTrackDetails(context, track, lang),
                              icon: const Icon(Icons.info_outline, size: 18),
                              label: Text(t['viewDetails']!),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.blueGrey.shade100),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.menu_book_outlined,
                            size: 18, color: Color(0xFF1E3A8A)),
                        const SizedBox(width: 8),
                        Text(
                          t['sourcesTitle']!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E3A8A),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      t['sourcesBody']!,
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.55,
                        color: Colors.blueGrey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
