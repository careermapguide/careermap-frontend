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
  final Map<AppLang, String> trackType;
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
    required this.trackType,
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
      'heroTitle': 'Explore University Majors & Practical Trades with Clarity',
      'heroSubtitle':
          'A structured global guide helping students compare academic degrees and hands-on trades, build key skills, and plan realistic next steps.',
      'startQuiz': 'Take Interest Quiz',
      'searchHint': 'Search majors, trades, skills, courses, or careers...',
      'selectInterest': 'Select your area of interest:',
      'skillsLabel': 'Core Skills & Competencies:',
      'careersLabel': 'Career & Work Paths:',
      'resultsCount': 'Majors & tracks shown:',
      'noResults': 'No matching majors or tracks found. Try another keyword or category.',
      'viewDetails': 'Full Curriculum & Guidance',
      'coursesLabel': 'Sample Courses & Practical Modules',
      'adviceLabel': 'Practical Preparation & Guidance',
      'closeBtn': 'Close',
      'quizTitle': 'Quick Career Interest Quiz',
      'quizSubtitle': 'Answer 4 short questions to explore best-fit fields.',
      'quizDisclaimer':
          'Guidance note: This quick quiz is a self-reflection tool inspired by general career frameworks (such as RIASEC interest themes, O*NET exploration concepts, and NCDA guidance principles). It is not a clinical or official career assessment.',
      'questionOf': 'Question',
      'ofWord': 'of',
      'recommendedTitle': 'Recommended Field & Matching Tracks',
      'applyFilter': 'Filter by Recommended Field',
      'retakeQuiz': 'Retake Quiz',
      'sourcesTitle': 'References & Methodology',
      'sourcesBody':
          'Academic majors and practical trade tracks are organized for educational exploration using general career guidance frameworks—including Holland’s RIASEC interest model, O*NET occupational exploration concepts, and NCDA career guidance standards—alongside standard university and vocational classifications.',
    },
    AppLang.ar: {
      'header': 'CareerMap | خارطة المسار المهني',
      'heroTitle': 'استكشف التخصصات الجامعية والمسارات الحرفية بوضوح وواقعية',
      'heroSubtitle':
          'دليل منظم للطلاب لفهم الفروق بين التخصصات الأكاديمية والمسارات الحرفية والتطبيقية، وتنمية المهارات الأساسية، والاستعداد بخطوات عملية.',
      'startQuiz': 'ابدأ اختبار الميول',
      'searchHint': 'ابحث عن تخصص، حرفة، مهارة، مادة، أو وظيفة...',
      'selectInterest': 'اختر مجال اهتمامك:',
      'skillsLabel': 'المهارات والقدرات الأساسية:',
      'careersLabel': 'المسارات المهنية والعملية:',
      'resultsCount': 'عدد التخصصات والمسارات المعروضة:',
      'noResults': 'لا توجد تخصصات أو مسارات مطابقة لبحثك. جرّب كلمة أخرى أو اختر قسماً آخر.',
      'viewDetails': 'التفاصيل والمواد والنصائح',
      'coursesLabel': 'مواد دراسية ومحاور عملية نموذجية',
      'adviceLabel': 'نصيحة موسّعة وخطة استعداد عملية',
      'closeBtn': 'إغلاق',
      'quizTitle': 'اختبار الميول المهنية السريع',
      'quizSubtitle': 'أجب عن 4 أسئلة قصيرة لاستكشاف المجالات الأنسب لك.',
      'quizDisclaimer':
          'تنويه استرشادي: هذا الاختبار أداة تأمل واستكشاف أولية مستلهمة من أطر إرشاد مهني عامة (مثل أنماط الاهتمام RIASEC ومفاهيم استكشاف المهن في O*NET ومعايير NCDA)، وليس تقييماً نفسياً أو تشخيصاً مهنياً رسمياً.',
      'questionOf': 'السؤال',
      'ofWord': 'من',
      'recommendedTitle': 'المجال المقترح والتخصصات المرتبطة به',
      'applyFilter': 'تصفية الصفحة حسب المجال المقترح',
      'retakeQuiz': 'إعادة الاختبار',
      'sourcesTitle': 'المرجعيات والمنهجية',
      'sourcesBody':
          'يُنظّم محتوى التخصصات الأكاديمية والمسارات الحرفية والاختبار لأغراض استكشافية وتعليمية بالاستناد إلى أطر إرشاد مهني عامة، منها نموذج هولاند للميول (RIASEC)، ومفاهيم استكشاف المهن (O*NET)، ومعايير الإرشاد المهني (NCDA)، مع مراعاة الفروق بين الدراسة الجامعية والتدريب المهني والحرفي.',
    },
    AppLang.es: {
      'header': 'CareerMap | Guía de Carrera',
      'heroTitle': 'Explora Carreras Universitarias y Oficios Prácticos con Claridad',
      'heroSubtitle':
          'Una guía estructurada para comparar estudios universitarios y oficios prácticos, desarrollar habilidades clave y prepararte paso a paso.',
      'startQuiz': 'Hacer Test Vocacional',
      'searchHint': 'Buscar carreras, oficios, habilidades, asignaturas o empleos...',
      'selectInterest': 'Selecciona tu área de interés:',
      'skillsLabel': 'Habilidades y Competencias Clave:',
      'careersLabel': 'Salidas y Rutas Profesionales:',
      'resultsCount': 'Carreras y rutas mostradas:',
      'noResults': 'No se encontraron coincidencias. Prueba otra palabra clave o categoría.',
      'viewDetails': 'Detalles, Temario y Consejos',
      'coursesLabel': 'Asignaturas y Módulos Prácticos Típicos',
      'adviceLabel': 'Consejo Amplio y Preparación Práctica',
      'closeBtn': 'Cerrar',
      'quizTitle': 'Test Rápido de Intereses',
      'quizSubtitle': 'Responde 4 preguntas breves para explorar tus áreas afines.',
      'quizDisclaimer':
          'Nota orientativa: Este test rápido es una herramienta de reflexión inicial inspirada en marcos generales de orientación (como el modelo RIASEC, conceptos de exploración ocupacional de O*NET y principios de NCDA). No sustituye una evaluación profesional oficial.',
      'questionOf': 'Pregunta',
      'ofWord': 'de',
      'recommendedTitle': 'Área Recomendada y Rutas Afines',
      'applyFilter': 'Filtrar por Área Recomendada',
      'retakeQuiz': 'Repetir Test',
      'sourcesTitle': 'Referencias y Metodología',
      'sourcesBody':
          'Las carreras universitarias y rutas prácticas se organizan con fines educativos y exploratorios a partir de marcos generales de orientación profesional, incluyendo RIASEC, O*NET y estándares de NCDA.',
    },
    AppLang.fr: {
      'header': 'CareerMap | Guide d’Orientation',
      'heroTitle': 'Explorez Filières Universitaires et Métiers Pratiques avec Clarté',
      'heroSubtitle':
          'Un guide structuré pour comparer études supérieures et métiers pratiques, développer vos compétences clés et préparer vos prochaines étapes.',
      'startQuiz': 'Faire le Quiz d’Orientation',
      'searchHint': 'Rechercher filière, métier, compétence, cours ou débouché...',
      'selectInterest': 'Choisissez votre domaine d’intérêt :',
      'skillsLabel': 'Compétences Clés :',
      'careersLabel': 'Débouchés et Parcours :',
      'resultsCount': 'Filières et parcours affichés :',
      'noResults': 'Aucun résultat correspondant. Essayez un autre mot-clé ou domaine.',
      'viewDetails': 'Détails, Cours & Conseils',
      'coursesLabel': 'Cours Universitaires et Modules Pratiques',
      'adviceLabel': 'Conseil Approfondi et Préparation',
      'closeBtn': 'Fermer',
      'quizTitle': 'Quiz Rapide d’Orientation',
      'quizSubtitle': 'Répondez à 4 questions courtes pour explorer vos domaines affins.',
      'quizDisclaimer':
          'Note d’orientation : Ce quiz rapide est un outil d’exploration inspiré de cadres généraux d’orientation (modèle RIASEC, notions d’exploration O*NET et repères NCDA). Il ne remplace pas un bilan ou conseil professionnel officiel.',
      'questionOf': 'Question',
      'ofWord': 'sur',
      'recommendedTitle': 'Domaine Recommandé et Parcours Associés',
      'applyFilter': 'Filtrer par Domaine Recommandé',
      'retakeQuiz': 'Recommencer',
      'sourcesTitle': 'Références et Méthodologie',
      'sourcesBody':
          'Les filières universitaires et parcours pratiques sont structurés à des fins éducatives à partir de cadres généraux d’orientation professionnelle, notamment RIASEC, O*NET et les repères de la NCDA.',
    },
  };

  final List<QuizQuestion> quizQuestions = const [
    QuizQuestion(
      question: {
        AppLang.en: 'Which activity feels most engaging to you?',
        AppLang.ar: 'أي نشاط يشدّ انتباهك ويحفّزك أكثر؟',
        AppLang.es: '¿Qué actividad te resulta más motivadora?',
        AppLang.fr: 'Quelle activité vous motive le plus ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'Writing code, building AI/software tools, or analyzing data',
            AppLang.ar: 'كتابة البرمجيات، بناء أدوات الذكاء الاصطناعي، أو تحليل البيانات',
            AppLang.es: 'Programar, crear herramientas de IA o analizar datos',
            AppLang.fr: 'Programmer, créer des outils IA ou analyser des données',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'Understanding human health, biology, and clinical or lab care',
            AppLang.ar: 'فهم صحة الإنسان والعلوم الحيوية والرعاية الطبية أو المخبرية',
            AppLang.es: 'Comprender la salud humana, la biología o el trabajo clínico',
            AppLang.fr: 'Comprendre la santé humaine, la biologie ou le soin clinique',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'University engineering: power systems, architecture, or agri-engineering',
            AppLang.ar: 'هندسة جامعية: أنظمة كهربائية، عمارة، هندسة زراعية، أو طاقة',
            AppLang.es: 'Ingeniería universitaria: eléctrica, arquitectura, agrícola o energía',
            AppLang.fr: 'Ingénierie universitaire : électrique, architecture, agricole ou énergie',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'Planning ventures, managing resources, or studying markets and finance',
            AppLang.ar: 'تخطيط المشاريع، إدارة الموارد، أو دراسة الأسواق والمال والأعمال',
            AppLang.es: 'Planificar proyectos, gestionar recursos o analizar mercados y finanzas',
            AppLang.fr: 'Planifier des projets, gérer des ressources ou analyser marchés et finance',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'Designing digital user experiences, interfaces, and visual media',
            AppLang.ar: 'تصميم تجارب المستخدم الرقمية، الواجهات، والإعلام البصري',
            AppLang.es: 'Diseñar experiencias digitales, interfaces y medios visuales',
            AppLang.fr: 'Concevoir des expériences numériques, interfaces et médias visuels',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'Working with languages, literature, psychology, sociology, or teaching',
            AppLang.ar: 'العمل مع اللغات والأدب وعلم النفس وعلم الاجتماع أو التربية والتعليم',
            AppLang.es: 'Trabajar con idiomas, literatura, psicología, sociología o docencia',
            AppLang.fr: 'Travailler avec langues, littérature, psychologie, sociologie ou enseignement',
          },
        ),
        QuizOption(
          categoryKey: 'crafts_agri',
          text: {
            AppLang.en: 'Hands-on arts, carpentry, wiring/plumbing, sewing, or crop farming',
            AppLang.ar: 'الفنون التطبيقية، النجارة، التمديدات والسباكة، الخياطة، أو الزراعة العملية',
            AppLang.es: 'Artes, carpintería, instalaciones, costura o cultivo agrícola',
            AppLang.fr: 'Arts, menuiserie, installations, couture ou culture agricole',
          },
        ),
      ],
    ),
    QuizQuestion(
      question: {
        AppLang.en: 'What kind of learning and work setting suits you best?',
        AppLang.ar: 'أي بيئة تعلّم وعمل تناسب أسلوبك أكثر؟',
        AppLang.es: '¿Qué entorno de aprendizaje y trabajo se adapta mejor a ti?',
        AppLang.fr: 'Quel cadre d’apprentissage et de travail vous convient le mieux ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'Computer labs, digital product teams, and evolving tech stacks',
            AppLang.ar: 'مختبرات الحاسوب وفرق المنتجات الرقمية والبيئات التقنية المتجددة',
            AppLang.es: 'Laboratorios digitales, equipos tech y proyectos de software',
            AppLang.fr: 'Laboratoires numériques, équipes tech et projets logiciels',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'Hospitals, diagnostic/research labs, and healthcare settings',
            AppLang.ar: 'المستشفيات والمختبرات البحثية والتحليلية والمؤسسات الصحية',
            AppLang.es: 'Hospitales, laboratorios científicos y centros de salud',
            AppLang.fr: 'Hôpitaux, laboratoires scientifiques et structures de santé',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'Design studios, engineering labs, and applied field/system studies',
            AppLang.ar: 'استوديوهات التصميم والمختبرات الهندسية ودراسات الأنظمة والبيئة',
            AppLang.es: 'Estudios de proyecto, laboratorios técnicos y análisis de sistemas',
            AppLang.fr: 'Ateliers de projet, laboratoires techniques et étude des systèmes',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'Organizations, startups, financial analysis, and team coordination',
            AppLang.ar: 'المؤسسات والشركات الناشئة والتحليل المالي وتنسيق الفرق',
            AppLang.es: 'Empresas, startups, análisis financiero y coordinación de equipos',
            AppLang.fr: 'Entreprises, startups, analyse financière et coordination d’équipes',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'Creative and product studios testing usability and visual clarity',
            AppLang.ar: 'استوديوهات التصميم والمنتجات الرقمية واختبار سهولة الاستخدام',
            AppLang.es: 'Estudios creativos y de producto enfocados en claridad y usabilidad',
            AppLang.fr: 'Studios créatifs et produit axés sur la clarté et l’usage',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'Classrooms, libraries, cultural spaces, and human/social research',
            AppLang.ar: 'قاعات الدراسة والمكتبات والمراكز الثقافية والبحث الإنساني والاجتماعي',
            AppLang.es: 'Aulas, bibliotecas, espacios culturales y estudios humanos o sociales',
            AppLang.fr: 'Salles de cours, bibliothèques, lieux culturels et études humaines',
          },
        ),
        QuizOption(
          categoryKey: 'crafts_agri',
          text: {
            AppLang.en: 'Workshops, art studios, sewing/craft rooms, farms, and greenhouses',
            AppLang.ar: 'الورش الحرفية، المشاغل الفنية والخياطة، المزارع، والبيوت المحمية',
            AppLang.es: 'Talleres, estudios de arte, costura, huertos e invernaderos',
            AppLang.fr: 'Ateliers, studios d’art, couture, jardins et serres agricoles',
          },
        ),
      ],
    ),
    QuizQuestion(
      question: {
        AppLang.en: 'Which strength do you rely on most when solving problems?',
        AppLang.ar: 'على أي قدرة تعتمد أكثر عند مواجهة مشكلة أو مهمة؟',
        AppLang.es: '¿En qué fortaleza te apoyas más al resolver problemas?',
        AppLang.fr: 'Sur quel atout vous appuyez-vous le plus face à un problème ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'Breaking complex logic into clear steps and testing solutions',
            AppLang.ar: 'تقسيم المنطق المعقد إلى خطوات واضحة واختبار الحلول برمجياً',
            AppLang.es: 'Dividir problemas lógicos en pasos claros y probar soluciones',
            AppLang.fr: 'Décomposer la logique en étapes claires et tester des solutions',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'Careful observation, scientific rigor, and empathetic human care',
            AppLang.ar: 'الملاحظة الدقيقة، الانضباط العلمي، والرعاية الإنسانية المتعاطفة',
            AppLang.es: 'Observación cuidadosa, rigor científico y atención empática',
            AppLang.fr: 'Observation attentive, rigueur scientifique et écoute humaine',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'Combining math/physics or spatial/environmental analysis with structure',
            AppLang.ar: 'الربط بين الرياضيات والفيزياء أو التحليل الفراغي والبيئي ببناء منظم',
            AppLang.es: 'Combinar cálculo/física o análisis espacial/ambiental con método',
            AppLang.fr: 'Allier maths/physique ou analyse spatiale/environnementale avec méthode',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'Evaluating trade-offs, communicating clearly, and organizing goals',
            AppLang.ar: 'الموازنة بين الخيارات، وضوح التواصل، وتنظيم الأهداف والموارد',
            AppLang.es: 'Evaluar opciones, comunicar con claridad y organizar objetivos',
            AppLang.fr: 'Peser les choix, communiquer clairement et organiser les objectifs',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'Visualizing layout, user flow, and clear presentation of ideas',
            AppLang.ar: 'تخيّل التكوين البصري ومسار المستخدم وتقديم الأفكار بوضوح',
            AppLang.es: 'Visualizar estructura, flujo de usuario y presentación clara',
            AppLang.fr: 'Visualiser la mise en forme, le parcours et la clarté d’ensemble',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'Reading deeply, expressing ideas in words, and understanding people',
            AppLang.ar: 'القراءة المتأنية، التعبير الدقيق بالكلمة، وفهم دوافع الناس والمجتمع',
            AppLang.es: 'Leer con profundidad, expresarte por escrito y entender a las personas',
            AppLang.fr: 'Lire finement, s’exprimer à l’écrit et comprendre les personnes',
          },
        ),
        QuizOption(
          categoryKey: 'crafts_agri',
          text: {
            AppLang.en: 'Hands-on precision, safety awareness, material feel, and patience',
            AppLang.ar: 'الدقة اليدوية، مراعاة السلامة، الإحساس بالخامات، والصبر الميداني',
            AppLang.es: 'Precisión manual, seguridad, tacto con materiales y paciencia',
            AppLang.fr: 'Précision manuelle, sécurité, sens des matières et patience',
          },
        ),
      ],
    ),
    QuizQuestion(
      question: {
        AppLang.en: 'How do you prefer to prepare for your chosen path?',
        AppLang.ar: 'كيف تفضّل الاستعداد للمسار الذي تختاره؟',
        AppLang.es: '¿Cómo prefieres prepararte para el camino que elijas?',
        AppLang.fr: 'Comment préférez-vous vous préparer à votre parcours ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'University CS/IT study plus coding practice and small software projects',
            AppLang.ar: 'دراسة جامعية في الحاسب/البيانات مع تطبيق برمجي ومشاريع صغيرة',
            AppLang.es: 'Estudio universitario en informática más práctica y proyectos propios',
            AppLang.fr: 'Études informatiques plus pratique régulière et petits projets',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'Long-term academic health/science degrees and disciplined lab/clinical study',
            AppLang.ar: 'دراسة صحية أو حيوية جامعية منضبطة مع التزام علمي ومخبري مستمر',
            AppLang.es: 'Grados universitarios en salud/ciencias con estudio constante y riguroso',
            AppLang.fr: 'Cursus santé/sciences universitaires avec rigueur et travail régulier',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'University engineering/architecture programs with math, labs, and design studios',
            AppLang.ar: 'برامج هندسية أو معمارية جامعية تجمع بين الرياضيات والمختبر والتصميم',
            AppLang.es: 'Programas universitarios de ingeniería o arquitectura con taller y cálculo',
            AppLang.fr: 'Cursus ingénierie ou architecture alliant maths, labo et atelier',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'Business/finance degrees paired with real project planning and market reading',
            AppLang.ar: 'دراسة إدارية أو مالية مع التخطيط لمشاريع فعلية ومتابعة الأسواق',
            AppLang.es: 'Estudios de negocios o finanzas junto con proyectos reales y análisis',
            AppLang.fr: 'Études gestion ou finance alliées à des projets concrets et veille',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'Digital design/media study plus building a portfolio of real UI/visual work',
            AppLang.ar: 'دراسة أو تعلم تصميم رقمي مع بناء معرض أعمال يضم نماذج تطبيقية',
            AppLang.es: 'Formación en diseño digital más un portafolio de proyectos prácticos',
            AppLang.fr: 'Formation design numérique complétée par un portfolio concret',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'University humanities/education degrees with reading, writing, and field/tutoring work',
            AppLang.ar: 'دراسة إنسانية أو تربوية جامعية مع القراءة والكتابة والتطبيق الميداني أو التعليمي',
            AppLang.es: 'Grados en humanidades o educación con lectura, escritura y práctica',
            AppLang.fr: 'Cursus lettres, sciences humaines ou éducation avec lecture et pratique',
          },
        ),
        QuizOption(
          categoryKey: 'crafts_agri',
          text: {
            AppLang.en: 'Vocational/craft training and direct hands-on practice with safety and guidance',
            AppLang.ar: 'تدريب مهني أو حرفي وممارسة عملية مباشرة بإشراف مختص ومع التزام بالسلامة',
            AppLang.es: 'Formación práctica o de oficio con supervisión y normas de seguridad',
            AppLang.fr: 'Formation pratique ou métier avec encadrement et règles de sécurité',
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
        AppLang.en: 'Engineering & Architecture',
        AppLang.ar: 'الهندسة والعمارة',
        AppLang.es: 'Ingeniería y Arquitectura',
        AppLang.fr: 'Ingénierie & Architecture',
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
        AppLang.en: 'Arts, Trades & Farming',
        AppLang.ar: 'الفنون، الحرف والزراعة العملية',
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
      trackType: {
        AppLang.en: 'University Major',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.en:
            'A university computing major focused on algorithms, software engineering, data systems, and applied machine intelligence.',
        AppLang.ar:
            'تخصص جامعي في الحوسبة يركّز على الخوارزميات، هندسة البرمجيات، قواعد البيانات، وتطبيقات الذكاء الاصطناعي.',
        AppLang.es:
            'Grado universitario centrado en algoritmos, ingeniería de software, datos e inteligencia artificial aplicada.',
        AppLang.fr:
            'Filière universitaire centrée sur l’algorithmique, le génie logiciel, les données et l’IA appliquée.',
      },
      skills: {
        AppLang.en: ['Programming & Debugging', 'Algorithmic Logic', 'Data & Model Thinking'],
        AppLang.ar: ['البرمجة وتتبّع الأخطاء', 'التفكير الخوارزمي', 'فهم البيانات والنماذج'],
        AppLang.es: ['Programación y Depuración', 'Lógica Algorítmica', 'Análisis de Datos'],
        AppLang.fr: ['Programmation & Débogage', 'Logique Algorithmique', 'Analyse de Données'],
      },
      careers: {
        AppLang.en: ['Software / App Developer', 'Data / AI Engineer', 'Systems & Backend Specialist'],
        AppLang.ar: ['مطور برمجيات وتطبيقات', 'مهندس بيانات أو ذكاء اصطناعي', 'مطور أنظمة وخدمات رقمية'],
        AppLang.es: ['Desarrollador de Software', 'Ingeniero de Datos / IA', 'Especialista en Sistemas'],
        AppLang.fr: ['Développeur Logiciel', 'Ingénieur Données / IA', 'Spécialiste Systèmes'],
      },
      courses: {
        AppLang.en: [
          'Programming Fundamentals',
          'Data Structures & Algorithms',
          'Database Systems',
          'Object-Oriented & Software Design',
          'Probability, Statistics & Linear Algebra',
          'Introduction to Machine Learning',
        ],
        AppLang.ar: [
          'أساسيات البرمجة وحل المشكلات',
          'هياكل البيانات والخوارزميات',
          'نظم إدارة قواعد البيانات',
          'البرمجة الكائنية وتصميم البرمجيات',
          'الاحتمالات والإحصاء والجبر الخطي',
          'مدخل إلى تعلّم الآلة والذكاء الاصطناعي',
        ],
        AppLang.es: [
          'Fundamentos de Programación',
          'Estructuras de Datos y Algoritmos',
          'Bases de Datos',
          'Diseño de Software',
          'Probabilidad, Estadística y Álgebra Lineal',
          'Introducción al Aprendizaje Automático',
        ],
        AppLang.fr: [
          'Bases de la Programmation',
          'Structures de Données & Algorithmes',
          'Bases de Données',
          'Conception Logicielle',
          'Probabilités, Statistiques & Algèbre Linéaire',
          'Introduction à l’Apprentissage Automatique',
        ],
      },
      advice: {
        AppLang.en:
            'Start with one beginner-friendly language such as Python and focus on understanding why code works rather than memorizing syntax. Build 2 or 3 small tools or scripts, keep your code organized, and remember that consistent weekly practice matters far more than rushing through advanced topics.',
        AppLang.ar:
            'ابدأ بلغة واضحة مثل Python وركّز على فهم منطق الحل وتتبّع الأخطاء بدلاً من حفظ الأكواد فقط. ابنِ مشروعين أو ثلاثة صغيرة لتطبيق ما تتعلّمه، وواظب على الممارسة الأسبوعية المنتظمة؛ فالتراكم الهادئ هو الأساس الحقيقي للتفوق في الحوسبة.',
        AppLang.es:
            'Empieza con un lenguaje claro como Python y céntrate en comprender la lógica y depurar errores antes de pasar a temas complejos. Crea dos o tres proyectos pequeños y mantén una práctica semanal constante.',
        AppLang.fr:
            'Commencez par un langage clair comme Python et concentrez-vous sur la logique et la résolution de bugs. Réalisez deux ou trois petits projets et gardez un rythme régulier chaque semaine.',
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
      trackType: {
        AppLang.en: 'University / Technical Track',
        AppLang.ar: 'تخصص أكاديمي وتقني',
        AppLang.es: 'Grado / Ruta Técnica',
        AppLang.fr: 'Filière Universitaire & Technique',
      },
      summary: {
        AppLang.en:
            'Focuses on securing networks, protecting digital assets, managing access controls, and operating reliable cloud environments.',
        AppLang.ar:
            'يركّز على تأمين الشبكات والأنظمة، حماية البيانات، إدارة الصلاحيات، وتشغيل البنى السحابية بموثوقية عالية.',
        AppLang.es:
            'Enfocado en proteger redes, resguardar datos, gestionar accesos y operar infraestructuras en la nube.',
        AppLang.fr:
            'Axé sur la sécurisation des réseaux, la protection des données, la gestion des accès et le cloud.',
      },
      skills: {
        AppLang.en: ['Networking Basics', 'Security & Risk Mindset', 'Linux & Cloud Operations'],
        AppLang.ar: ['أساسيات الشبكات والأنظمة', 'ذهنية الأمان وتقييم المخاطر', 'تشغيل Linux والسحابة'],
        AppLang.es: ['Fundamentos de Redes', 'Análisis de Riesgos', 'Operación Linux y Cloud'],
        AppLang.fr: ['Bases Réseaux', 'Analyse des Risques', 'Administration Linux & Cloud'],
      },
      careers: {
        AppLang.en: ['Security Operations Analyst', 'Cloud / Infrastructure Engineer', 'Vulnerability & Defense Specialist'],
        AppLang.ar: ['محلل أمن معلومات وعمليات', 'مهندس أنظمة وبنية سحابية', 'مختص فحص الثغرات والدفاع الرقمي'],
        AppLang.es: ['Analista de Seguridad', 'Ingeniero Cloud / Infraestructura', 'Especialista en Defensa Digital'],
        AppLang.fr: ['Analyste Sécurité', 'Ingénieur Cloud / Infrastructure', 'Spécialiste Défense Systèmes'],
      },
      courses: {
        AppLang.en: [
          'Computer Networks & Protocols',
          'Operating Systems & Linux',
          'Cryptography Fundamentals',
          'System & Network Security',
          'Cloud Computing Architecture',
          'Incident Response & Risk Management',
        ],
        AppLang.ar: [
          'شبكات الحاسب وبروتوكولات الاتصال',
          'أنظمة التشغيل وإدارة Linux',
          'مبادئ التشفير وأمن المعلومات',
          'أمن الأنظمة والشبكات',
          'معمارية الحوسبة السحابية',
          'إدارة المخاطر والاستجابة للحوادث',
        ],
        AppLang.es: [
          'Redes de Computadoras',
          'Sistemas Operativos y Linux',
          'Fundamentos de Criptografía',
          'Seguridad de Redes y Sistemas',
          'Arquitectura en la Nube',
          'Gestión de Riesgos y Respuesta',
        ],
        AppLang.fr: [
          'Réseaux & Protocoles',
          'Systèmes d’Exploitation & Linux',
          'Fondamentaux de la Cryptographie',
          'Sécurité des Réseaux & Systèmes',
          'Architecture Cloud',
          'Gestion des Risques & Réponse',
        ],
      },
      advice: {
        AppLang.en:
            'Before diving into security tools, build a solid grasp of how operating systems, DNS, HTTP, and ports work in normal operation. Always practice in safe, authorized lab environments and document every step you learn.',
        AppLang.ar:
            'قبل الانتقال إلى أدوات الحماية المتقدمة، افهم جيداً كيف تعمل الأنظمة والشبكات في حالتها الطبيعية (مثل DNS وHTTP والمنافذ والصلاحيات). تدرّب دائماً في بيئات مختبرية آمنة ومصرّحة، واجعل الدقة والالتزام الأخلاقي عادة دائمة.',
        AppLang.es:
            'Antes de usar herramientas avanzadas, comprende bien cómo funcionan redes, sistemas y protocolos en su uso normal. Practica siempre en entornos de prueba autorizados y documenta lo que aprendas.',
        AppLang.fr:
            'Avant d’aborder les outils avancés, maîtrisez le fonctionnement normal des systèmes et réseaux. Entraînez-vous uniquement dans des environnements de test autorisés avec rigueur.',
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
      trackType: {
        AppLang.en: 'University Degree',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Cursus Universitaire',
      },
      summary: {
        AppLang.en:
            'A demanding university path dedicated to human biology, clinical reasoning, patient care, and health sciences.',
        AppLang.ar:
            'مسار جامعي يتطلب التزاماً عالياً ويُعنى بعلوم جسم الإنسان، التفكير السريري، الرعاية الصحية، والبحث الطبي.',
        AppLang.es:
            'Camino universitario exigente dedicado a la biología humana, el criterio clínico y el cuidado de la salud.',
        AppLang.fr:
            'Parcours universitaire exigeant consacré à la biologie humaine, au raisonnement clinique et aux soins.',
      },
      skills: {
        AppLang.en: ['Scientific & Clinical Reasoning', 'Empathetic Communication', 'Long-Term Study Stamina'],
        AppLang.ar: ['التفكير العلمي والسريري', 'التواصل الإنساني المتعاطف', 'القدرة على التحصيل الطويل'],
        AppLang.es: ['Razonamiento Científico', 'Comunicación Empática', 'Constancia a Largo Plazo'],
        AppLang.fr: ['Raisonnement Scientifique', 'Communication Empathique', 'Endurance d’Étude'],
      },
      careers: {
        AppLang.en: ['General / Specialist Physician', 'Clinical & Public Health Researcher', 'Healthcare Program Specialist'],
        AppLang.ar: ['طبيب عام أو متخصص (وفق مسار التخصص)', 'باحث في الصحة العامة أو السريرية', 'أخصائي برامج رعاية صحية'],
        AppLang.es: ['Médico General o Especialista', 'Investigador en Salud', 'Especialista Sanitario'],
        AppLang.fr: ['Médecin Généraliste ou Spécialiste', 'Chercheur en Santé', 'Spécialiste de Santé'],
      },
      courses: {
        AppLang.en: [
          'Human Anatomy & Histology',
          'Human Physiology',
          'Biochemistry & Genetics',
          'Pathology & Microbiology',
          'Pharmacology Basics',
          'Clinical Examination & Ethics',
        ],
        AppLang.ar: [
          'علم التشريح والأنسجة',
          'علم وظائف الأعضاء (الفسيولوجيا)',
          'الكيمياء الحيوية والوراثة',
          'علم الأمراض والأحياء الدقيقة',
          'أساسيات علم الأدوية',
          'المهارات السريرية وأخلاقيات المهنة',
        ],
        AppLang.es: [
          'Anatomía e Histología Humana',
          'Fisiología Humana',
          'Bioquímica y Genética',
          'Patología y Microbiología',
          'Bases de Farmacología',
          'Habilidades Clínicas y Ética',
        ],
        AppLang.fr: [
          'Anatomie & Histologie Humaines',
          'Physiologie Humaine',
          'Biochimie & Génétique',
          'Pathologie & Microbiologie',
          'Bases de Pharmacologie',
          'Sémiologie & Éthique Médicale',
        ],
      },
      advice: {
        AppLang.en:
            'Choose health sciences because you are genuinely drawn to helping people and studying science over many years, not just for prestige. Build steady study routines, strengthen biology and chemistry fundamentals, and care for your sleep and mental balance.',
        AppLang.ar:
            'اختر العلوم الصحية عن قناعة حقيقية بخدمة الإنسان وتعلّم العلوم لسنوات طويلة، لا بدافع المظاهر فقط. ابنِ نظام مراجعة أسبوعي ثابت، وقوِّ أساسك في الأحياء والكيمياء، ووازن بين الجهد الدراسي وصحتك النفسية والبدنية.',
        AppLang.es:
            'Elige ciencias de la salud por vocación real de servicio y estudio continuo. Construye hábitos de estudio constantes, refuerza biología y química y cuida tu equilibrio personal.',
        AppLang.fr:
            'Choisissez la santé par intérêt durable pour l’humain et les sciences. Installez un rythme régulier, consolidez biologie et chimie et préservez votre équilibre.',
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
      trackType: {
        AppLang.en: 'University Degree',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Cursus Universitaire',
      },
      summary: {
        AppLang.en:
            'Bridges chemistry, biology, drug formulation, safe medication use, and biological laboratory research.',
        AppLang.ar:
            'يربط بين الكيمياء والعلوم الحيوية، تركيب الأدوية، الاستخدام الآمن للدواء، والبحث المخبري الحيوي.',
        AppLang.es:
            'Conecta química, biología, formulación de fármacos, uso seguro de medicamentos e investigación.',
        AppLang.fr:
            'Relie chimie, biologie, formulation des médicaments, bon usage thérapeutique et recherche.',
      },
      skills: {
        AppLang.en: ['Chemical & Biological Literacy', 'Lab Accuracy & Safety', 'Clear Patient Guidance'],
        AppLang.ar: ['الإلمام بالكيمياء والعلوم الحيوية', 'الدقة والسلامة المخبرية', 'توضيح الإرشادات الدوائية'],
        AppLang.es: ['Bases Químicas y Biológicas', 'Precisión en Laboratorio', 'Orientación al Paciente'],
        AppLang.fr: ['Bases Chimie & Biologie', 'Rigueur au Laboratoire', 'Conseil & Prévention'],
      },
      careers: {
        AppLang.en: ['Community / Hospital Pharmacist', 'Biotech / Lab Analyst', 'Quality & Regulatory Specialist'],
        AppLang.ar: ['صيدلي مجتمعي أو مستشفيات', 'محلل أو باحث في التقنية الحيوية', 'أخصائي جودة وشؤون دوائية'],
        AppLang.es: ['Farmacéutico Clínico / Comunitario', 'Analista Biotecnológico', 'Especialista en Calidad'],
        AppLang.fr: ['Pharmacien d’Officine / Hospitalier', 'Analyste Biotech', 'Spécialiste Qualité / Affaires'],
      },
      courses: {
        AppLang.en: [
          'General & Organic Chemistry',
          'Pharmaceutical Analytical Chemistry',
          'Cell & Molecular Biology',
          'Pharmacology & Therapeutics',
          'Pharmaceutics & Drug Delivery',
          'Clinical Pharmacy & Toxicology',
        ],
        AppLang.ar: [
          'الكيمياء العامة والعضوية',
          'الكيمياء التحليلية الصيدلانية',
          'البيولوجيا الخلوية والجزيئية',
          'علم الأدوية والعلاجات',
          'الصيدلانيات وأشكال الجرعات',
          'الصيدلة السريرية وعلم السموم',
        ],
        AppLang.es: [
          'Química General y Orgánica',
          'Química Analítica Farmacéutica',
          'Biología Celular y Molecular',
          'Farmacología y Terapéutica',
          'Tecnología Farmacéutica',
          'Farmacia Clínica y Toxicología',
        ],
        AppLang.fr: [
          'Chimie Générale & Organique',
          'Chimie Analytique Pharmaceutique',
          'Biologie Cellulaire & Moléculaire',
          'Pharmacologie & Thérapeutique',
          'Pharmacie Galénique',
          'Pharmacie Clinique & Toxicologie',
        ],
      },
      advice: {
        AppLang.en:
            'Build comfort with chemical equations, molecular structures, and careful lab procedures. Paying attention to small details—such as units, concentrations, and instructions—is essential both in the lab and in medication safety.',
        AppLang.ar:
            'طوّر راحتك مع المفاهيم الكيميائية والحيوية واتّباع الخطوات الدقيقة في المختبر؛ فالدقة في الوحدات والتراكيز والإرشادات عنصر أساسي سواء في العمل المخبري أو في سلامة استخدام الدواء.',
        AppLang.es:
            'Familiarízate con la química, la biología y el trabajo metódico de laboratorio. La atención a los detalles y unidades es clave en todo el ámbito farmacéutico.',
        AppLang.fr:
            'Renforcez vos bases en chimie et biologie et habituez-vous à la rigueur expérimentale. La précision des mesures et des consignes est primordiale.',
      },
      icon: Icons.biotech,
    ),
    CareerTrack(
      categoryKey: 'engineering',
      title: {
        AppLang.en: 'Electrical Engineering',
        AppLang.ar: 'الهندسة الكهربائية',
        AppLang.es: 'Ingeniería Eléctrica',
        AppLang.fr: 'Génie Électrique',
      },
      category: {
        AppLang.en: 'Engineering & Architecture',
        AppLang.ar: 'الهندسة والعمارة',
        AppLang.es: 'Ingeniería y Arquitectura',
        AppLang.fr: 'Ingénierie & Architecture',
      },
      trackType: {
        AppLang.en: 'University Engineering Major',
        AppLang.ar: 'تخصص هندسي جامعي',
        AppLang.es: 'Ingeniería Universitaria',
        AppLang.fr: 'Filière d’Ingénierie Universitaire',
      },
      summary: {
        AppLang.en:
            'A core university engineering major covering electrical circuits, power generation and distribution, electronics, control, and signals.',
        AppLang.ar:
            'تخصص هندسي جامعي أساسي يغطي الدوائر الكهربائية، توليد ونقل الطاقة، الإلكترونيات، أنظمة التحكم، ومعالجة الإشارات.',
        AppLang.es:
            'Ingeniería universitaria centrada en circuitos, generación y distribución eléctrica, electrónica, control y señales.',
        AppLang.fr:
            'Filière d’ingénierie universitaire couvrant circuits, réseaux électriques, électronique, automatique et signaux.',
      },
      skills: {
        AppLang.en: ['Math & Physics Modeling', 'Circuit & System Analysis', 'Safety & Engineering Discipline'],
        AppLang.ar: ['النمذجة بالرياضيات والفيزياء', 'تحليل الدوائر والأنظمة', 'الانضباط الهندسي والسلامة'],
        AppLang.es: ['Modelado Matemático y Físico', 'Análisis de Circuitos', 'Criterio y Seguridad Técnica'],
        AppLang.fr: ['Modélisation Maths & Physique', 'Analyse de Circuits', 'Rigueur & Sécurité Technique'],
      },
      careers: {
        AppLang.en: ['Electrical / Power Engineer', 'Electronics & Embedded Engineer', 'Control & Grid Systems Engineer'],
        AppLang.ar: ['مهندس كهربائي أو شبكات وطاقة', 'مهندس إلكترونيات وأنظمة مدمجة', 'مهندس تحكم وأتمتة صناعية'],
        AppLang.es: ['Ingeniero Eléctrico / de Potencia', 'Ingeniero Electrónico', 'Ingeniero de Control'],
        AppLang.fr: ['Ingénieur Électricien / Réseaux', 'Ingénieur Électronique', 'Ingénieur Automatismes'],
      },
      courses: {
        AppLang.en: [
          'Calculus & Differential Equations',
          'Electric Circuit Analysis',
          'Electromagnetics & Waves',
          'Analog & Digital Electronics',
          'Signals, Systems & Control',
          'Electric Power & Machines',
        ],
        AppLang.ar: [
          'التفاضل والتكامل والمعادلات التفاضلية',
          'تحليل الدوائر الكهربائية',
          'الكهرومغناطيسية والموجات',
          'الإلكترونيات التماثلية والرقمية',
          'الإشارات والنظم والتحكم',
          'الآلات والقدرة الكهربائية',
        ],
        AppLang.es: [
          'Cálculo y Ecuaciones Diferenciales',
          'Análisis de Circuitos Eléctricos',
          'Electromagnetismo',
          'Electrónica Analógica y Digital',
          'Señales, Sistemas y Control',
          'Máquinas y Sistemas Eléctricos',
        ],
        AppLang.fr: [
          'Calcul & Équations Différentielles',
          'Analyse des Circuits Électriques',
          'Électromagnétisme',
          'Électronique Analogique & Numérique',
          'Signaux, Systèmes & Automatique',
          'Électrotechnique & Réseaux',
        ],
      },
      advice: {
        AppLang.en:
            'Do not skip math and physics fundamentals—electrical engineering relies heavily on them from the first year. Use circuit simulators to test ideas safely, and distinguish clearly between university electrical engineering and hands-on electrical trade work.',
        AppLang.ar:
            'لا تتهاون في أساسيات الرياضيات والفيزياء فهي العمود الفقري للهندسة الكهربائية منذ السنة الأولى. استخدم برامج محاكاة الدوائر للتجربة الآمنة، وفرّق بوضوح بين التصميم والهندسة الجامعية وبين التمديدات والتركيبات الحرفية العملية.',
        AppLang.es:
            'Consolida matemáticas y física desde el inicio. Apóyate en simuladores para experimentar con seguridad y distingue entre el diseño de ingeniería y el oficio práctico de instalación.',
        AppLang.fr:
            'Renforcez maths et physique dès le début. Utilisez des simulateurs pour expérimenter sans risque et distinguez l’ingénierie de conception du métier pratique d’installation.',
      },
      icon: Icons.bolt,
    ),
    CareerTrack(
      categoryKey: 'engineering',
      title: {
        AppLang.en: 'Architecture',
        AppLang.ar: 'الهندسة المعمارية',
        AppLang.es: 'Arquitectura',
        AppLang.fr: 'Architecture',
      },
      category: {
        AppLang.en: 'Engineering & Architecture',
        AppLang.ar: 'الهندسة والعمارة',
        AppLang.es: 'Ingeniería y Arquitectura',
        AppLang.fr: 'Ingénierie & Architecture',
      },
      trackType: {
        AppLang.en: 'University Degree',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Cursus Universitaire',
      },
      summary: {
        AppLang.en:
            'An academic design discipline shaping buildings and spaces around human use, structural logic, materials, and climate.',
        AppLang.ar:
            'تخصص جامعي تصميمي يُعنى بتشكيل المباني والفراغات وفق احتياجات الإنسان، والمنطق الإنشائي، والمواد، والمناخ.',
        AppLang.es:
            'Disciplina universitaria centrada en diseñar edificios y espacios según el uso humano, la estructura y el entorno.',
        AppLang.fr:
            'Discipline universitaire dédiée à la conception de bâtiments et d’espaces selon l’usage, la structure et le site.',
      },
      skills: {
        AppLang.en: ['Spatial & Design Thinking', 'Sketching & Visual Presentation', 'Structural & Climate Awareness'],
        AppLang.ar: ['التفكير الفراغي والتصميمي', 'الرسم المعماري وعرض الأفكار', 'الوعي الإنشائي والمناخي'],
        AppLang.es: ['Pensamiento Espacial', 'Dibujo y Representación', 'Criterio Constructivo y Climático'],
        AppLang.fr: ['Esprit Spatial & Projet', 'Dessin & Représentation', 'Culture Constructive & Climatique'],
      },
      careers: {
        AppLang.en: ['Architect', 'Urban / Spatial Designer', 'Building & Interior Concept Specialist'],
        AppLang.ar: ['مهندس معماري', 'مصمم عمراني أو فراغي', 'مختص تصميم وتخطيط المباني'],
        AppLang.es: ['Arquitecto', 'Diseñador Urbano', 'Especialista en Proyecto Arquitectónico'],
        AppLang.fr: ['Architecte', 'Concepteur Urbain / Espace', 'Chef de Projet Architectural'],
      },
      courses: {
        AppLang.en: [
          'Architectural Design Studios',
          'History & Theory of Architecture',
          'Building Construction & Materials',
          'Structural Principles',
          'Environmental & Climate Design',
          'CAD, 3D Modeling & Technical Drawing',
        ],
        AppLang.ar: [
          'استوديوهات التصميم المعماري',
          'تاريخ ونظريات العمارة',
          'إنشاء المباني ومواد البناء',
          'المبادئ الإنشائية للمباني',
          'التصميم البيئي والمناخي',
          'الرسم الهندسي والنمذجة ثلاثية الأبعاد',
        ],
        AppLang.es: [
          'Talleres de Diseño Arquitectónico',
          'Historia y Teoría de la Arquitectura',
          'Construcción y Materiales',
          'Principios Estructurales',
          'Diseño Ambiental y Climático',
          'Dibujo Técnico y Modelado 3D',
        ],
        AppLang.fr: [
          'Ateliers de Projet Architectural',
          'Histoire & Théorie de l’Architecture',
          'Construction & Matériaux',
          'Principes de Structure',
          'Conception Bioclimatique',
          'Dessin Technique & Modélisation 3D',
        ],
      },
      advice: {
        AppLang.en:
            'Start sketching by hand—plans, sections, and everyday scenes—and pay attention to how natural light, movement, and proportions feel in real spaces. Be ready for studio critiques and iterative revisions, which are central to architectural growth.',
        AppLang.ar:
            'ابدأ بالرسم اليدوي للمساقط والواجهات والمشاهد اليومية، ولاحظ كيف يؤثر الضوء الطبيعي والحركة والنسب في راحة الناس داخل المكان. تهيّأ لطبيعة الاستوديو وتعديلات التصميم المتكررة؛ فهي التي تصقل رؤيتك المعمارية.',
        AppLang.es:
            'Practica el dibujo a mano y observa cómo influyen la luz, la escala y el recorrido en los espacios. Prepárate para iterar y defender tus ideas en taller.',
        AppLang.fr:
            'Exercez le croquis à main levée et observez la lumière, les proportions et les usages dans les lieux. Acceptez la démarche d’itération propre au projet.',
      },
      icon: Icons.architecture,
    ),
    CareerTrack(
      categoryKey: 'engineering',
      title: {
        AppLang.en: 'Agricultural & Environmental Engineering',
        AppLang.ar: 'الهندسة الزراعية والبيئية',
        AppLang.es: 'Ingeniería Agrícola y Ambiental',
        AppLang.fr: 'Génie Agricole et Environnemental',
      },
      category: {
        AppLang.en: 'Engineering & Architecture',
        AppLang.ar: 'الهندسة والعمارة',
        AppLang.es: 'Ingeniería y Arquitectura',
        AppLang.fr: 'Ingénierie & Architecture',
      },
      trackType: {
        AppLang.en: 'University Engineering Major',
        AppLang.ar: 'تخصص هندسي جامعي',
        AppLang.es: 'Ingeniería Universitaria',
        AppLang.fr: 'Filière d’Ingénierie Universitaire',
      },
      summary: {
        AppLang.en:
            'Applies engineering, water and soil science, and resource planning to irrigation, crops, greenhouses, and sustainability.',
        AppLang.ar:
            'يطبّق الهندسة وعلوم المياه والتربة وتخطيط الموارد في أنظمة الري، المحاصيل، البيوت المحمية، والاستدامة الزراعية.',
        AppLang.es:
            'Aplica ingeniería, suelos, agua y gestión de recursos al riego, cultivos, invernaderos y sostenibilidad.',
        AppLang.fr:
            'Applique l’ingénierie, l’eau, les sols et la gestion des ressources à l’irrigation, aux cultures et à la durabilité.',
      },
      skills: {
        AppLang.en: ['Water & Soil Systems Thinking', 'Applied Math & Science', 'Resource & Field Planning'],
        AppLang.ar: ['فهم أنظمة المياه والتربة', 'تطبيق العلوم والرياضيات', 'تخطيط الموارد والمتابعة الميدانية'],
        AppLang.es: ['Sistemas de Agua y Suelo', 'Ciencia Aplicada', 'Planificación de Recursos'],
        AppLang.fr: ['Systèmes Eau & Sols', 'Sciences Appliquées', 'Gestion des Ressources'],
      },
      careers: {
        AppLang.en: ['Agricultural Engineer', 'Irrigation & Water Systems Specialist', 'Protected / Sustainable Agri Engineer'],
        AppLang.ar: ['مهندس زراعي', 'مختص أنظمة الري والمياه', 'مهندس زراعة محمية ومستدامة'],
        AppLang.es: ['Ingeniero Agrícola', 'Especialista en Riego y Agua', 'Ingeniero Agroambiental'],
        AppLang.fr: ['Ingénieur Agricole', 'Spécialiste Irrigation & Eau', 'Ingénieur Agro-Environnement'],
      },
      courses: {
        AppLang.en: [
          'Soil Science & Soil Mechanics',
          'Hydraulics & Irrigation Systems',
          'Plant Physiology & Crop Production',
          'Agricultural Machinery & Structures',
          'Water Conservation & Salinity',
          'Sustainable Land & Resource Management',
        ],
        AppLang.ar: [
          'علوم التربة وخواصها',
          'الهيدروليكا وأنظمة الري الحديثة',
          'فسيولوجيا النبات وإنتاج المحاصيل',
          'الآلات والمنشآت الزراعية',
          'حفظ المياه ومعالجة الملوحة',
          'إدارة الموارد الزراعية والبيئية',
        ],
        AppLang.es: [
          'Ciencia y Propiedades del Suelo',
          'Hidráulica y Sistemas de Riego',
          'Fisiología Vegetal y Cultivos',
          'Maquinaria e Instalaciones Agrícolas',
          'Conservación del Agua',
          'Gestión Sostenible de Recursos',
        ],
        AppLang.fr: [
          'Sciences des Sols',
          'Hydraulique & Systèmes d’Irrigation',
          'Physiologie Végétale & Cultures',
          'Équipements & Serres Agricoles',
          'Économie de l’Eau',
          'Gestion Durable des Ressources',
        ],
      },
      advice: {
        AppLang.en:
            'Build a strong base in math, physics, biology, and chemistry, and connect engineering concepts to real local climate and water challenges. Notice the difference between designing agricultural systems as an engineer and hands-on day-to-day farming.',
        AppLang.ar:
            'قوِّ أساسك في الرياضيات والفيزياء والأحياء والكيمياء، واربط المفاهيم الهندسية بواقع المناخ والمياه في منطقتك. وفرّق بين دراسة الهندسة الزراعية وتصميم الأنظمة وبين ممارسة الزراعة العملية اليومية.',
        AppLang.es:
            'Refuerza matemáticas, física, biología y química y conecta la ingeniería con el agua y el clima local. Distingue entre la ingeniería de sistemas agrícolas y el cultivo práctico diario.',
        AppLang.fr:
            'Consolidez maths, physique, biologie et chimie en lien avec l’eau et le climat. Distinguez l’ingénierie des systèmes agricoles de la pratique quotidienne du terrain.',
      },
      icon: Icons.agriculture,
    ),
    CareerTrack(
      categoryKey: 'engineering',
      title: {
        AppLang.en: 'Sustainable & Energy Engineering',
        AppLang.ar: 'هندسة الطاقة المستدامة',
        AppLang.es: 'Ingeniería Energética y Sostenible',
        AppLang.fr: 'Ingénierie Énergétique et Durable',
      },
      category: {
        AppLang.en: 'Engineering & Architecture',
        AppLang.ar: 'الهندسة والعمارة',
        AppLang.es: 'Ingeniería y Arquitectura',
        AppLang.fr: 'Ingénierie & Architecture',
      },
      trackType: {
        AppLang.en: 'University Engineering Major',
        AppLang.ar: 'تخصص هندسي جامعي',
        AppLang.es: 'Ingeniería Universitaria',
        AppLang.fr: 'Filière d’Ingénierie Universitaire',
      },
      summary: {
        AppLang.en:
            'Focuses on energy conversion, renewable power systems, thermal efficiency, and sustainable infrastructure.',
        AppLang.ar:
            'يركّز على تحولات الطاقة، أنظمة الطاقة المتجددة، الكفاءة الحرارية، والبنية التحتية المستدامة.',
        AppLang.es:
            'Centrada en conversión energética, energías renovables, eficiencia térmica e infraestructuras sostenibles.',
        AppLang.fr:
            'Axée sur la conversion énergétique, les énergies renouvelables, l’efficacité et la durabilité.',
      },
      skills: {
        AppLang.en: ['Thermodynamics & Math', 'Energy Efficiency Analysis', 'Technical Project Planning'],
        AppLang.ar: ['الديناميكا الحرارية والرياضيات', 'تحليل كفاءة الطاقة', 'تخطيط المشاريع الفنية'],
        AppLang.es: ['Termodinámica y Cálculo', 'Análisis de Eficiencia', 'Planificación Técnica'],
        AppLang.fr: ['Thermodynamique & Calcul', 'Analyse d’Efficacité', 'Planification Technique'],
      },
      careers: {
        AppLang.en: ['Renewable Energy Engineer', 'Energy Efficiency / Systems Engineer', 'Sustainability & Grid Specialist'],
        AppLang.ar: ['مهندس طاقة متجددة', 'مهندس كفاءة وأنظمة طاقة', 'مختص استدامة وأنظمة طاقة'],
        AppLang.es: ['Ingeniero de Energías Renovables', 'Ingeniero de Eficiencia Energética', 'Especialista en Sostenibilidad'],
        AppLang.fr: ['Ingénieur Énergies Renouvelables', 'Ingénieur Efficacité Énergétique', 'Spécialiste Durabilité'],
      },
      courses: {
        AppLang.en: [
          'Engineering Thermodynamics',
          'Fluid Mechanics & Heat Transfer',
          'Solar & Wind Energy Systems',
          'Energy Storage & Smart Grids',
          'Building Energy Efficiency',
          'Environmental Impact & Sustainability',
        ],
        AppLang.ar: [
          'الديناميكا الحرارية الهندسية',
          'ميكانيكا الموائع وانتقال الحرارة',
          'أنظمة الطاقة الشمسية والرياح',
          'تخزين الطاقة والشبكات الذكية',
          'كفاءة الطاقة في المباني',
          'الأثر البيئي والتنمية المستدامة',
        ],
        AppLang.es: [
          'Termodinámica Aplicada',
          'Mecánica de Fluidos y Calor',
          'Sistemas Solares y Eólicos',
          'Almacenamiento y Redes',
          'Eficiencia Energética',
          'Sostenibilidad e Impacto Ambiental',
        ],
        AppLang.fr: [
          'Thermodynamique Appliquée',
          'Mécanique des Fluides & Thermique',
          'Énergies Solaire & Éolienne',
          'Stockage & Réseaux Intelligents',
          'Efficacité Énergétique',
          'Impact Environnemental & Durabilité',
        ],
      },
      advice: {
        AppLang.en:
            'Strengthen calculus, physics, and energy conservation concepts, and pay attention to real climate and economic feasibility alongside technology. Joining engineering or sustainability teams gives practical context early.',
        AppLang.ar:
            'قوِّ أساسك في الرياضيات والفيزياء ومفاهيم حفظ الطاقة، وانظر إلى الجدوى الاقتصادية والبيئية إلى جانب التقنية. المشاركة في فرق طلابية هندسية أو بيئية تمنحك فهماً واقعياً مبكراً.',
        AppLang.es:
            'Refuerza cálculo, física y eficiencia energética, valorando también la viabilidad real y ambiental. Participar en proyectos técnicos ayuda a ganar contexto.',
        AppLang.fr:
            'Renforcez maths, physique et efficacité énergétique en tenant compte des réalités économiques et environnementales. Les projets techniques apportent un repère concret.',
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
      trackType: {
        AppLang.en: 'University Major',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.en:
            'Covers organizational management, marketing, operations, strategy, and starting or growing sustainable businesses.',
        AppLang.ar:
            'يغطي إدارة المؤسسات، التسويق، العمليات، التخطيط الاستراتيجي، وتأسيس وتنمية المشاريع التجارية المستدامة.',
        AppLang.es:
            'Abarca gestión organizacional, marketing, operaciones, estrategia y creación o crecimiento de negocios.',
        AppLang.fr:
            'Couvre la gestion d’entreprise, le marketing, les opérations, la stratégie et l’entrepreneuriat.',
      },
      skills: {
        AppLang.en: ['Clear Communication & Teamwork', 'Basic Financial & Cost Sense', 'Planning & Customer Empathy'],
        AppLang.ar: ['وضوح التواصل والعمل الجماعي', 'فهم التكاليف والميزانيات', 'التخطيط وفهم احتياج العميل'],
        AppLang.es: ['Comunicación y Trabajo en Equipo', 'Criterio de Costos y Presupuesto', 'Planificación y Empatía'],
        AppLang.fr: ['Communication & Esprit d’Équipe', 'Sens des Coûts & Budgets', 'Organisation & Écoute Client'],
      },
      careers: {
        AppLang.en: ['Operations / Business Coordinator', 'Marketing / Product Associate', 'Small Venture / Project Founder'],
        AppLang.ar: ['منسق عمليات أو أعمال', 'مختص تسويق أو تطوير منتجات', 'مؤسس مشروع صغير أو مبادرة'],
        AppLang.es: ['Coordinador de Operaciones', 'Especialista en Marketing / Producto', 'Emprendedor / Gestor'],
        AppLang.fr: ['Coordinateur Opérations', 'Chargé Marketing / Produit', 'Entrepreneur / Chef de Projet'],
      },
      courses: {
        AppLang.en: [
          'Principles of Management',
          'Marketing & Customer Behavior',
          'Accounting & Business Finance',
          'Operations & Supply Chain Basics',
          'Organizational Behavior',
          'Business Strategy & Entrepreneurship',
        ],
        AppLang.ar: [
          'مبادئ الإدارة والتنظيم',
          'التسويق وفهم سلوك المستهلك',
          'أساسيات المحاسبة والتمويل',
          'إدارة العمليات وسلاسل الإمداد',
          'السلوك التنظيمي وإدارة الفرق',
          'الاستراتيجية وريادة المشاريع',
        ],
        AppLang.es: [
          'Principios de Administración',
          'Marketing y Comportamiento del Cliente',
          'Contabilidad y Finanzas',
          'Operaciones y Cadena de Suministro',
          'Comportamiento Organizacional',
          'Estrategia y Emprendimiento',
        ],
        AppLang.fr: [
          'Principes de Gestion',
          'Marketing & Comportement Client',
          'Comptabilité & Finance',
          'Opérations & Logistique',
          'Comportement Organisationnel',
          'Stratégie & Entrepreneuriat',
        ],
      },
      advice: {
        AppLang.en:
            'Test business ideas on a small, low-risk scale first so you learn how costs, pricing, and customers work in practice. Build strong writing and presentation habits, and never underestimate disciplined execution over grand ideas.',
        AppLang.ar:
            'جرّب أفكار المشاريع بنطاق صغير ومدروس أولاً لتفهم التكاليف والتسعير وسلوك العملاء على أرض الواقع. طوّر مهارة الكتابة والعرض الواضح، وتذكّر أن التنفيذ المنضبط أهم من كثرة الأفكار.',
        AppLang.es:
            'Valida ideas a pequeña escala para aprender de costos, precios y clientes reales. Refuerza tu comunicación escrita y prioriza la ejecución constante.',
        AppLang.fr:
            'Testez vos idées à petite échelle pour comprendre coûts, prix et besoins réels. Soignez votre expression et privilégiez la mise en œuvre régulière.',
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
      trackType: {
        AppLang.en: 'University Major',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.en:
            'Examines economics, financial analysis, risk, budgeting, and digital payment and financial technologies.',
        AppLang.ar:
            'يدرس الاقتصاد، التحليل المالي، إدارة المخاطر، الميزانيات، والتقنيات المالية والمدفوعات الرقمية.',
        AppLang.es:
            'Analiza economía, finanzas, riesgo, presupuestos y tecnologías financieras digitales.',
        AppLang.fr:
            'Étudie l’économie, l’analyse financière, les risques, les budgets et les technologies financières.',
      },
      skills: {
        AppLang.en: ['Quantitative & Spreadsheet Skills', 'Economic & Risk Reasoning', 'Analytical Clarity'],
        AppLang.ar: ['المهارات الرقمية والجداول الحسابية', 'التفكير الاقتصادي وإدارة المخاطر', 'الوضوح التحليلي'],
        AppLang.es: ['Habilidad Cuantitativa y Hojas de Cálculo', 'Criterio Económico', 'Claridad Analítica'],
        AppLang.fr: ['Calcul & Tableurs', 'Raisonnement Économique', 'Clarté d’Analyse'],
      },
      careers: {
        AppLang.en: ['Financial / Budget Analyst', 'Banking / Risk Associate', 'FinTech & Digital Commerce Analyst'],
        AppLang.ar: ['محلل مالي أو موازنات', 'مختص ائتمان أو مخاطر مالية', 'محلل تقنيات مالية وتجارة رقمية'],
        AppLang.es: ['Analista Financiero', 'Especialista en Riesgos', 'Analista FinTech / Digital'],
        AppLang.fr: ['Analyste Financier', 'Chargé des Risques', 'Analyste FinTech / Numérique'],
      },
      courses: {
        AppLang.en: [
          'Microeconomics & Macroeconomics',
          'Financial & Managerial Accounting',
          'Corporate Finance & Valuation',
          'Statistics & Financial Modeling',
          'Risk Management & Markets',
          'Digital Payments & FinTech Systems',
        ],
        AppLang.ar: [
          'الاقتصاد الجزئي والكلي',
          'المحاسبة المالية والإدارية',
          'التمويل المؤسسي والتقييم',
          'الإحصاء والنمذجة المالية',
          'إدارة المخاطر والأسواق المالية',
          'المدفوعات الرقمية والتقنيات المالية',
        ],
        AppLang.es: [
          'Microeconomía y Macroeconomía',
          'Contabilidad Financiera',
          'Finanzas Corporativas',
          'Estadística y Modelado Financiero',
          'Gestión de Riesgos',
          'Pagos Digitales y FinTech',
        ],
        AppLang.fr: [
          'Microéconomie & Macroéconomie',
          'Comptabilité Financière',
          'Finance d’Entreprise',
          'Statistiques & Modélisation Financière',
          'Gestion des Risques',
          'Paiements Numériques & FinTech',
        ],
      },
      advice: {
        AppLang.en:
            'Build comfort with numbers, percentages, and spreadsheets, and read economic news calmly to understand causes rather than headlines. Always focus on sustainable value and risk awareness rather than shortcuts.',
        AppLang.ar:
            'نمِّ ارتياحك مع الأرقام والنسب والجداول الحسابية، واقرأ الأخبار الاقتصادية بهدوء لتفهم الأسباب لا العناوين فقط. احرص دائماً على فهم المخاطر وبناء قيمة مستدامة بعيداً عن المجازفات غير المدروسة.',
        AppLang.es:
            'Gana soltura con números, porcentajes y hojas de cálculo, y analiza la economía más allá de los titulares. Prioriza siempre el criterio de riesgo y la sostenibilidad.',
        AppLang.fr:
            'Renforcez votre aisance avec les chiffres et les tableurs, et lisez l’actualité économique avec recul. Gardez toujours le sens du risque et de la durabilité.',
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
      trackType: {
        AppLang.en: 'University / Digital Design Track',
        AppLang.ar: 'تخصص تصميم رقمي وإعلامي',
        AppLang.es: 'Ruta de Diseño Digital',
        AppLang.fr: 'Parcours Design Numérique & Médias',
      },
      summary: {
        AppLang.en:
            'Focuses on user-friendly interfaces, digital product usability, visual hierarchy, and clear multimedia storytelling.',
        AppLang.ar:
            'يركّز على تصميم الواجهات سهلة الاستخدام، تجربة المستخدم، التسلسل البصري، والسرد الإعلامي الرقمي الواضح.',
        AppLang.es:
            'Centrado en interfaces claras, usabilidad de productos digitales, jerarquía visual y narrativa multimedia.',
        AppLang.fr:
            'Axé sur les interfaces intuitives, l’ergonomie numérique, la hiérarchie visuelle et les médias.',
      },
      skills: {
        AppLang.en: ['User Empathy & Wireframing', 'Visual Hierarchy & Typography', 'Prototyping & Feedback'],
        AppLang.ar: ['فهم المستخدم وبناء النماذج الأولية', 'التسلسل البصري والخطوط', 'النماذج التفاعلية وتقبّل الملاحظات'],
        AppLang.es: ['Empatía y Wireframes', 'Jerarquía Visual y Tipografía', 'Prototipado y Mejora'],
        AppLang.fr: ['Empathie & Maquettage', 'Hiérarchie Visuelle & Typo', 'Prototypage & Itération'],
      },
      careers: {
        AppLang.en: ['UX / UI Designer', 'Digital Product Designer', 'Visual & Digital Media Specialist'],
        AppLang.ar: ['مصمم تجربة وواجهة مستخدم (UX/UI)', 'مصمم منتجات رقمية', 'مختص تصميم ومحتوى رقمي'],
        AppLang.es: ['Diseñador UX / UI', 'Diseñador de Producto Digital', 'Especialista en Medios Digitales'],
        AppLang.fr: ['Designer UX / UI', 'Designer Produit Numérique', 'Spécialiste Médias Numériques'],
      },
      courses: {
        AppLang.en: [
          'User Experience & Usability Principles',
          'Information Architecture & Wireframing',
          'Visual Design, Color & Typography',
          'Interactive Prototyping & Design Systems',
          'Digital Media & Visual Storytelling',
          'Accessibility & Responsive Interfaces',
        ],
        AppLang.ar: [
          'مبادئ تجربة المستخدم وسهولة الاستخدام',
          'هيكلة المعلومات والنماذج الأولية',
          'التصميم البصري والألوان والخطوط',
          'النماذج التفاعلية وأنظمة التصميم',
          'الإعلام الرقمي والسرد البصري',
          'إتاحة الوصول وتجاوب الواجهات',
        ],
        AppLang.es: [
          'Principios de UX y Usabilidad',
          'Arquitectura de Información y Wireframes',
          'Diseño Visual, Color y Tipografía',
          'Prototipado y Sistemas de Diseño',
          'Medios Digitales y Narrativa',
          'Accesibilidad e Interfaces Adaptables',
        ],
        AppLang.fr: [
          'Principes UX & Ergonomie',
          'Architecture de l’Information & Wireframes',
          'Design Visuel, Couleur & Typographie',
          'Prototypage & Design Systems',
          'Médias Numériques & Narration',
          'Accessibilité & Interfaces Responsives',
        ],
      },
      advice: {
        AppLang.en:
            'Good design is about clarity and helping people complete tasks smoothly, not just decoration. Practice observing where users get confused in apps or websites, build a small portfolio of clear case studies, and welcome constructive critique.',
        AppLang.ar:
            'التصميم الجيد جوهره الوضوح ومساعدة الناس على إنجاز مهامهم بسلاسة، وليس التزيين فقط. راقب أين يواجه المستخدمون صعوبة في التطبيقات والمواقع، وابنِ معرض أعمال يوضّح سبب كل قرار تصميمي، وتقبّل الملاحظات بصدر رحب.',
        AppLang.es:
            'El buen diseño busca claridad y facilitar tareas, no solo decorar. Observa dónde dudan los usuarios, arma casos prácticos explicando tus decisiones y aprende del feedback.',
        AppLang.fr:
            'Un bon design privilégie la clarté et l’usage avant l’effet décoratif. Repérez les points de friction, constituez un portfolio expliqué et accueillez les retours.',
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
      trackType: {
        AppLang.en: 'University Major',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.en:
            'Explores language structure, literary works, cultural context, and faithful translation across languages.',
        AppLang.ar:
            'يستكشف بنية اللغة، النصوص الأدبية، السياق الثقافي، والترجمة الدقيقة الأمينة للمعنى بين اللغات.',
        AppLang.es:
            'Explora la estructura del lenguaje, las obras literarias, el contexto cultural y la traducción fiel.',
        AppLang.fr:
            'Explore la langue, les textes littéraires, les contextes culturels et la traduction fidèle.',
      },
      skills: {
        AppLang.en: ['Deep Reading & Nuance', 'Accurate Expression & Editing', 'Cross-Cultural Context'],
        AppLang.ar: ['القراءة المتأنية وفهم الدلالات', 'دقة الصياغة والتحرير اللغوي', 'فهم السياق الثقافي'],
        AppLang.es: ['Lectura Fina y Matices', 'Redacción y Edición', 'Contexto Intercultural'],
        AppLang.fr: ['Lecture Fine & Nuances', 'Rédaction & Révision', 'Repères Interculturels'],
      },
      careers: {
        AppLang.en: ['Translator / Localization Specialist', 'Editorial / Language Reviewer', 'Content & Cultural Writer'],
        AppLang.ar: ['مترجم أو مختص تعريب', 'مدقق لغوي ومحرر نصوص', 'كاتب ومعد محتوى ثقافي أو تعليمي'],
        AppLang.es: ['Traductor / Especialista en Localización', 'Editor o Corrector de Estilo', 'Redactor Cultural'],
        AppLang.fr: ['Traducteur / Chargé de Localisation', 'Réviseur / Éditeur', 'Rédacteur Culturel'],
      },
      courses: {
        AppLang.en: [
          'Grammar, Syntax & Semantics',
          'Classical & Modern Literature',
          'Literary Criticism & Text Analysis',
          'Translation Principles & Practice',
          'Stylistics & Academic Writing',
          'Language & Cultural Studies',
        ],
        AppLang.ar: [
          'النحو والصرف والدلالة اللغوية',
          'الأدب القديم والحديث',
          'النقد الأدبي وتحليل النصوص',
          'أسس وتطبيقات الترجمة',
          'الأسلوبية والكتابة والتحرير',
          'الدراسات اللغوية والثقافية',
        ],
        AppLang.es: [
          'Gramática, Sintaxis y Semántica',
          'Literatura Clásica y Moderna',
          'Crítica y Análisis Textual',
          'Principios y Práctica de Traducción',
          'Estilística y Redacción',
          'Estudios Lingüísticos y Culturales',
        ],
        AppLang.fr: [
          'Grammaire, Syntaxe & Sémantique',
          'Littérature Classique & Moderne',
          'Analyse & Critique Littéraire',
          'Principes & Pratique de Traduction',
          'Stylistique & Rédaction',
          'Études Linguistiques & Culturelles',
        ],
      },
      advice: {
        AppLang.en:
            'Read widely across genres and eras, and build strong mastery of your native language alongside any foreign language—accurate translation depends on both. Keep a notebook of idioms, tone differences, and your own edited drafts.',
        AppLang.ar:
            'وسّع قراءاتك في مختلف الفنون والعصور، واحرص على إتقان لغتك الأم إلى جانب اللغة الأجنبية؛ فالترجمة الجيدة تقوم على فهم عميق للغتين معاً. احتفظ بدفتر للمصطلحات والفروق الدلالية وتدرب على إعادة صياغة النصوص بدقة.',
        AppLang.es:
            'Lee con amplitud y cuida tanto el idioma origen como el de llegada; traducir bien exige dominio real de ambos. Anota matices y practica la reescritura cuidadosa.',
        AppLang.fr:
            'Lisez largement et soignez la maîtrise des deux langues, y compris votre langue maternelle. Notez les nuances de sens et entraînez-vous à réécrire avec précision.',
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
      trackType: {
        AppLang.en: 'University Major',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.en:
            'Studies human cognition, emotions, development, motivation, and behavior through scientific research and ethical standards.',
        AppLang.ar:
            'يدرس الإدراك البشري، الانفعالات، النمو، الدافعية، والسلوك الإنساني وفق منهج علمي وأخلاقيات مهنية راسخة.',
        AppLang.es:
            'Estudia cognición, emociones, desarrollo y conducta humana mediante método científico y ética.',
        AppLang.fr:
            'Étudie les processus cognitifs, les émotions, le développement et les comportements avec rigueur.',
      },
      skills: {
        AppLang.en: ['Attentive Listening & Empathy', 'Scientific & Statistical Literacy', 'Ethical Judgment'],
        AppLang.ar: ['الإنصات الواعي والتعاطف المتزن', 'فهم البحث العلمي والإحصاء', 'الالتزام الأخلاقي والمهني'],
        AppLang.es: ['Escucha Atenta y Empatía', 'Base de Investigación y Estadística', 'Criterio Ético'],
        AppLang.fr: ['Écoute Attentive & Empathie', 'Rigueur Méthodologique', 'Sens Éthique'],
      },
      careers: {
        AppLang.en: ['HR / Learning & Development Specialist', 'Behavioral / Educational Researcher', 'Clinical / Counseling Path (with licensure)'],
        AppLang.ar: ['أخصائي موارد بشرية أو تطوير وتعلّم', 'باحث سلوكي أو تربوي', 'مسار الإرشاد أو العيادي (بعد التراخيص)'],
        AppLang.es: ['Especialista en RR. HH. / Aprendizaje', 'Investigador Conductual', 'Orientación / Clínica (con habilitación)'],
        AppLang.fr: ['Spécialiste RH / Accompagnement', 'Chercheur en Psychologie', 'Pratique Clinique / Conseil (selon cadre)'],
      },
      courses: {
        AppLang.en: [
          'General & Cognitive Psychology',
          'Developmental Psychology',
          'Social & Personality Psychology',
          'Research Methods & Behavioral Statistics',
          'Biological Bases of Behavior',
          'Psychological Ethics & Assessment Basics',
        ],
        AppLang.ar: [
          'علم النفس العام والمعرفي',
          'علم نفس النمو عبر المراحل العمرية',
          'علم النفس الاجتماعي والشخصية',
          'مناهج البحث والإحصاء السلوكي',
          'الأسس البيولوجية للسلوك',
          'أخلاقيات المهنة ومبادئ القياس النفسي',
        ],
        AppLang.es: [
          'Psicología General y Cognitiva',
          'Psicología del Desarrollo',
          'Psicología Social y de la Personalidad',
          'Métodos de Investigación y Estadística',
          'Bases Biológicas de la Conducta',
          'Ética Profesional y Evaluación',
        ],
        AppLang.fr: [
          'Psychologie Générale & Cognitive',
          'Psychologie du Développement',
          'Psychologie Sociale & de la Personnalité',
          'Méthodes de Recherche & Statistiques',
          'Bases Biologiques du Comportement',
          'Éthique & Fondamentaux de l’Évaluation',
        ],
      },
      advice: {
        AppLang.en:
            'Approach psychology with scientific curiosity and humility rather than self-diagnosis or labeling others. Remember that clinical or therapy roles require specialized graduate training and official licensing in your country.',
        AppLang.ar:
            'تعامل مع علم النفس بروح علمية متواضعة وتساؤل موضوعي بعيداً عن التشخيص العشوائي أو إطلاق الأحكام على الآخرين. وتذكّر أن الممارسة الإرشادية أو العلاجية المتخصصة تتطلب دراسات عليا وترخيصاً رسمياً.',
        AppLang.es:
            'Aborda la psicología con rigor y prudencia, evitando diagnósticos informales. Ten en cuenta que la práctica clínica requiere formación de posgrado y habilitación oficial.',
        AppLang.fr:
            'Abordez la psychologie avec rigueur et mesure, sans poser d’étiquettes hâtives. Gardez à l’esprit que l’exercice clinique exige un cursus supérieur et un cadre officiel.',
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
      trackType: {
        AppLang.en: 'University Major',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.en:
            'Investigates social groups, institutions, cultural norms, family and community dynamics, and social change.',
        AppLang.ar:
            'يدرس الجماعات والمؤسسات الاجتماعية، الأعراف والتحولات الثقافية، قضايا الأسرة والمجتمع، والتغير الاجتماعي.',
        AppLang.es:
            'Investiga grupos, instituciones, normas culturales, dinámicas comunitarias y cambio social.',
        AppLang.fr:
            'Analyse les groupes, institutions, dynamiques sociales, évolutions culturelles et enjeux collectifs.',
      },
      skills: {
        AppLang.en: ['Objective Social Observation', 'Qualitative & Survey Research', 'Clear Analytical Writing'],
        AppLang.ar: ['الملاحظة الاجتماعية الموضوعية', 'البحث الميداني والاستبيانات', 'كتابة التحليلات والتقارير'],
        AppLang.es: ['Observación Social Objetiva', 'Investigación y Encuestas', 'Redacción Analítica'],
        AppLang.fr: ['Observation Objective', 'Enquêtes & Méthodes Sociales', 'Rédaction Analytique'],
      },
      careers: {
        AppLang.en: ['Social / Community Researcher', 'Nonprofit / Program Coordinator', 'Policy & Social Impact Analyst'],
        AppLang.ar: ['باحث اجتماعي أو ميداني', 'منسق برامج مجتمعية أو تنموية', 'محلل قضايا وسياسات اجتماعية'],
        AppLang.es: ['Investigador Social', 'Coordinador de Programas Sociales', 'Analista de Políticas Sociales'],
        AppLang.fr: ['Chargé d’Études Sociales', 'Coordinateur de Projets Associatifs', 'Analyste des Politiques Sociales'],
      },
      courses: {
        AppLang.en: [
          'Foundations of Sociological Theory',
          'Qualitative & Quantitative Social Research',
          'Family, Youth & Community Studies',
          'Culture, Media & Social Change',
          'Urban & Work Sociology',
          'Social Policy & Program Evaluation',
        ],
        AppLang.ar: [
          'أسس النظرية الاجتماعية',
          'مناهج البحث الاجتماعي الكمي والكيفي',
          'دراسات الأسرة والشباب والمجتمع',
          'الثقافة والإعلام والتغير الاجتماعي',
          'علم الاجتماع الحضري والعمل',
          'السياسات الاجتماعية وتقييم البرامج',
        ],
        AppLang.es: [
          'Teoría Sociológica',
          'Métodos de Investigación Social',
          'Familia, Comunidad y Juventud',
          'Cultura, Medios y Cambio Social',
          'Sociología Urbana y del Trabajo',
          'Política Social y Evaluación',
        ],
        AppLang.fr: [
          'Théories Sociologiques',
          'Méthodes d’Enquête Qualitatives & Quantitatives',
          'Famille, Jeunesse & Lien Social',
          'Culture, Médias & Changement Social',
          'Sociologie Urbaine & du Travail',
          'Politiques Sociales & Évaluation',
        ],
      },
      advice: {
        AppLang.en:
            'Practice separating personal assumptions from evidence when looking at social questions. Reading well-structured studies and practicing clear, respectful writing will serve you across research, education, and community work.',
        AppLang.ar:
            'تدرّب على التمييز بين الانطباع الشخصي وبين المعطيات والأدلة عند دراسة الظواهر الاجتماعية. القراءة المنهجية والكتابة التحليلية المتزنة تفتح لكِ مجالات واسعة في البحث والعمل المجتمعي.',
        AppLang.es:
            'Distingue entre opiniones previas y evidencias al analizar temas sociales. Leer estudios rigurosos y redactar con claridad te ayudará en múltiples ámbitos.',
        AppLang.fr:
            'Distinguez impressions personnelles et faits observés dans l’analyse sociale. La lecture rigoureuse et l’écriture claire sont des atouts durables.',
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
      trackType: {
        AppLang.en: 'University Degree',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.en:
            'Prepares educators to design lessons, understand how students learn, manage classrooms, and support educational growth.',
        AppLang.ar:
            'يؤهّل المربين والمعلمين لتصميم الدروس، فهم كيفية تعلّم الطلبة، إدارة الصف الدراسي، ودعم نمو المتعلمين.',
        AppLang.es:
            'Prepara docentes para diseñar clases, comprender el aprendizaje, gestionar el aula y acompañar el progreso.',
        AppLang.fr:
            'Forme à la conception de séances, à la compréhension des apprentissages et à l’accompagnement des élèves.',
      },
      skills: {
        AppLang.en: ['Clear & Patient Explanation', 'Lesson & Activity Design', 'Classroom Empathy & Structure'],
        AppLang.ar: ['وضوح الشرح والصبر التربوي', 'تصميم الدروس والأنشطة التعليمية', 'الاحتواء التربوي وتنظيم الصف'],
        AppLang.es: ['Explicación Clara y Paciencia', 'Diseño de Clases y Actividades', 'Gestión de Aula y Empatía'],
        AppLang.fr: ['Clarté & Patience Pédagogique', 'Préparation de Séances', 'Cadre Bienveillant'],
      },
      careers: {
        AppLang.en: ['School / Subject Teacher', 'Curriculum & Educational Content Specialist', 'Learning Support / Academic Mentor'],
        AppLang.ar: ['معلم مادة أو مرحلة دراسية', 'مختص مناهج ومحتوى تعليمي', 'ميسّر تعلّم أو مرشد أكاديمي'],
        AppLang.es: ['Docente / Profesor de Asignatura', 'Especialista en Contenidos Educativos', 'Apoyo Escolar / Mentoría'],
        AppLang.fr: ['Enseignant', 'Concepteur de Ressources Pédagogiques', 'Accompagnant / Tuteur'],
      },
      courses: {
        AppLang.en: [
          'Educational Psychology & Learning',
          'Teaching Methods & Classroom Practice',
          'Curriculum & Lesson Planning',
          'Student Assessment & Feedback',
          'Inclusive Education & Diverse Learners',
          'Teaching Practicum / Field Training',
        ],
        AppLang.ar: [
          'علم النفس التربوي ونظريات التعلّم',
          'طرق التدريس والتطبيق الصفي',
          'تخطيط المناهج وإعداد الدروس',
          'تقويم التعلّم والتغذية الراجعة',
          'التربية الدامجة ومراعاة الفروق الفردية',
          'التدريب الميداني والتربية العملية',
        ],
        AppLang.es: [
          'Psicología Educativa',
          'Didáctica y Práctica en el Aula',
          'Diseño Curricular y Planificación',
          'Evaluación y Retroalimentación',
          'Atención a la Diversidad',
          'Prácticas Docentes',
        ],
        AppLang.fr: [
          'Psychologie de l’Éducation',
          'Didactique & Conduite de Classe',
          'Préparation de Cours & Programmes',
          'Évaluation & Retour d’Apprentissage',
          'Prise en Compte de la Diversité',
          'Stage Pratique d’Enseignement',
        ],
      },
      advice: {
        AppLang.en:
            'Great teaching starts with noticing where a learner gets stuck and adjusting how you explain—not repeating the same words louder. Practice explaining concepts simply, pair strong subject knowledge with patience, and check local teacher qualification requirements.',
        AppLang.ar:
            'التعليم الفعّال يبدأ بملاحظة موضع اللبس لدى المتعلّم وتغيير طريقة الشرح لا تكرار العبارة نفسها. تدرّب على تبسيط الأفكار بوضوح، واجمع بين إتقان المادة وسعة الصدر، وتعرّف على متطلبات التأهيل التربوي في بلدك.',
        AppLang.es:
            'Enseñar bien exige detectar dónde se bloquea el alumno y cambiar el enfoque, no solo repetir. Practica explicaciones claras y revisa los requisitos docentes locales.',
        AppLang.fr:
            'Bien enseigner suppose de repérer où l’élève bloque et d’adapter l’explication. Entraînez-vous à vulgariser clairement et informez-vous sur les certifications locales.',
      },
      icon: Icons.cast_for_education,
    ),
    CareerTrack(
      categoryKey: 'crafts_agri',
      title: {
        AppLang.en: 'Fine Arts & Applied Crafts',
        AppLang.ar: 'الفنون التشكيلية والحرف اليدوية',
        AppLang.es: 'Bellas Artes y Artes Aplicadas',
        AppLang.fr: 'Beaux-Arts et Métiers d’Art',
      },
      category: {
        AppLang.en: 'Arts, Trades & Farming',
        AppLang.ar: 'الفنون، الحرف والزراعة العملية',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      trackType: {
        AppLang.en: 'Art & Craft Track',
        AppLang.ar: 'مسار فني وحرفي تطبيقي',
        AppLang.es: 'Ruta Artística y Artesanal',
        AppLang.fr: 'Parcours Artistique & Artisanal',
      },
      summary: {
        AppLang.en:
            'Hands-on visual and craft work across drawing, painting, sculpture, ceramics, and decorative handmade pieces.',
        AppLang.ar:
            'عمل فني وحرفي تطبيقي يشمل الرسم، التلوين، النحت، الخزف، وتشكيل القطع اليدوية والزخرفية بإتقان.',
        AppLang.es:
            'Trabajo práctico y artístico en dibujo, pintura, escultura, cerámica y piezas artesanales.',
        AppLang.fr:
            'Pratique artistique et artisanale en dessin, peinture, sculpture, céramique et créations manuelles.',
      },
      skills: {
        AppLang.en: ['Observation & Proportion', 'Color, Form & Material Craft', 'Consistent Studio Practice'],
        AppLang.ar: ['الملاحظة والنسب والمنظور', 'إتقان اللون والشكل والخامة', 'الاستمرارية في الممارسة'],
        AppLang.es: ['Observación y Proporción', 'Color, Forma y Materiales', 'Constancia de Taller'],
        AppLang.fr: ['Observation & Proportions', 'Couleur, Forme & Matières', 'Pratique Régulière'],
      },
      careers: {
        AppLang.en: ['Visual Artist / Illustrator', 'Ceramicist / Sculptor / Crafter', 'Art & Craft Workshop Facilitator'],
        AppLang.ar: ['فنان تشكيلي أو رسام توضيحي', 'خزّاف أو نحّات أو حرفي أعمال فنية', 'ميسّر أو مدرب ورش فنية وحرفية'],
        AppLang.es: ['Artista Visual / Ilustrador', 'Ceramista / Escultor / Artesano', 'Facilitador de Talleres'],
        AppLang.fr: ['Artiste Plasticien / Illustrateur', 'Céramiste / Sculpteur / Artisan', 'Animateur d’Ateliers'],
      },
      courses: {
        AppLang.en: [
          'Observation Drawing & Proportions',
          'Color Mixing, Value & Painting',
          'Sculpture, Clay & Ceramics',
          'Decorative & Handmade Crafts',
          'Material Handling & Studio Safety',
          'Portfolio Building & Presentation',
        ],
        AppLang.ar: [
          'الرسم من الملاحظة والنسب والتكوين',
          'مزج الألوان والقيم الضوئية والتصوير',
          'النحت والطين والخزف',
          'الحرف والأشغال اليدوية والزخرفية',
          'التعامل مع الخامات وسلامة الورشة',
          'بناء ملف الأعمال وتقديمها',
        ],
        AppLang.es: [
          'Dibujo de Observación y Proporción',
          'Color, Valor y Pintura',
          'Escultura, Barro y Cerámica',
          'Artesanía y Oficios Decorativos',
          'Manejo de Materiales y Seguridad',
          'Preparación de Portafolio',
        ],
        AppLang.fr: [
          'Dessin d’Observation & Proportions',
          'Couleurs, Valeurs & Peinture',
          'Sculpture, Terre & Céramique',
          'Métiers d’Art & Créations Manuelles',
          'Matières & Sécurité d’Atelier',
          'Constitution d’un Portfolio',
        ],
      },
      advice: {
        AppLang.en:
            'Keep a daily or weekly sketch and craft habit without waiting for perfection—skill grows through repetition and honest observation. Learn basic material care and ventilation/safety rules so your workspace stays healthy.',
        AppLang.ar:
            'اجعلي الرسم أو العمل الحرفي عادة منتظمة دون انتظار الكمال؛ فالمهارة تتطوّر بالتكرار والملاحظة الصادقة. وتعرّفي على خصائص الخامات وقواعد السلامة والتهوية في مكان العمل.',
        AppLang.es:
            'Mantén una práctica constante sin buscar la perfección inmediata; el oficio crece con repetición. Cuida las normas de seguridad y ventilación con cada material.',
        AppLang.fr:
            'Gardez une pratique régulière sans attendre la perfection ; le geste s’affine avec le temps. Respectez les règles de sécurité et d’aération selon les matières.',
      },
      icon: Icons.brush,
    ),
    CareerTrack(
      categoryKey: 'crafts_agri',
      title: {
        AppLang.en: 'Carpentry, Electrical, Plumbing & Trades',
        AppLang.ar: 'النجارة، التمديدات الكهربائية، السباكة والحرف',
        AppLang.es: 'Carpintería, Electricidad, Fontanería y Oficios',
        AppLang.fr: 'Menuiserie, Électricité, Plomberie & Métiers',
      },
      category: {
        AppLang.en: 'Arts, Trades & Farming',
        AppLang.ar: 'الفنون، الحرف والزراعة العملية',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      trackType: {
        AppLang.en: 'Vocational & Trade Track',
        AppLang.ar: 'مسار مهني وحرفي تطبيقي',
        AppLang.es: 'Ruta de Oficio y Formación Práctica',
        AppLang.fr: 'Parcours Métier & Pratique',
      },
      summary: {
        AppLang.en:
            'Practical trade skills in woodworking/carpentry, electrical wiring, plumbing, and everyday home/building maintenance.',
        AppLang.ar:
            'مهارات حرفية ومهنية عملية في النجارة، التمديدات الكهربائية، السباكة، والصيانة اليومية وفق معايير السلامة.',
        AppLang.es:
            'Oficios prácticos en carpintería, instalaciones eléctricas, fontanería y mantenimiento con seguridad.',
        AppLang.fr:
            'Métiers pratiques en menuiserie, installations électriques, plomberie et entretien dans le respect des règles.',
      },
      skills: {
        AppLang.en: ['Safety Discipline & PPE', 'Accurate Measuring & Layout', 'Practical Fault Diagnosis'],
        AppLang.ar: ['الالتزام الصارم بالسلامة والوقاية', 'دقة القياس والتخطيط قبل التنفيذ', 'تشخيص الأعطال وحلها عملياً'],
        AppLang.es: ['Seguridad y Prevención', 'Medición y Trazado Preciso', 'Diagnóstico Práctico'],
        AppLang.fr: ['Sécurité & Prévention', 'Mesures & Traçage Précis', 'Diagnostic Pratique'],
      },
      careers: {
        AppLang.en: ['Carpenter / Woodworker', 'Electrical / Plumbing Technician', 'Maintenance & Trade Specialist'],
        AppLang.ar: ['نجّار أو حرفي خشب', 'فني تمديدات كهربائية أو فني سباكة', 'فني صيانة وأعمال حرفية'],
        AppLang.es: ['Carpintero / Ebanista', 'Técnico Electricista / Fontanero', 'Especialista en Mantenimiento'],
        AppLang.fr: ['Menuisier', 'Électricien / Plombier', 'Technicien d’Entretien'],
      },
      courses: {
        AppLang.en: [
          'Workshop Safety & Hazard Prevention',
          'Measuring, Blueprints & Hand/Power Tools',
          'Woodworking, Joinery & Carpentry Basics',
          'Electrical Circuits, Wiring & Protection',
          'Plumbing Pipes, Valves & Water Flow',
          'Preventive Maintenance & Repair',
        ],
        AppLang.ar: [
          'السلامة المهنية والوقاية من المخاطر',
          'القياس وقراءة المخططات واستخدام العدد',
          'أعمال الخشب والنجارة والوصلات',
          'التمديدات الكهربائية والدوائر والحماية',
          'السباكة والمواسير والصمامات وتصريف المياه',
          'الصيانة الوقائية وإصلاح الأعطال الشائعة',
        ],
        AppLang.es: [
          'Seguridad Laboral y Prevención',
          'Medición, Planos y Herramientas',
          'Carpintería y Uniones en Madera',
          'Instalaciones Eléctricas y Protección',
          'Fontanería, Tuberías y Válvulas',
          'Mantenimiento y Reparación',
        ],
        AppLang.fr: [
          'Sécurité & Prévention des Risques',
          'Mesures, Plans & Outillage',
          'Menuiserie & Assemblages Bois',
          'Installations Électriques & Protection',
          'Plomberie, Canalisations & Évacuation',
          'Maintenance & Réparation',
        ],
      },
      advice: {
        AppLang.en:
            'Safety comes first in every trade: always turn off power or water sources before working, wear proper protection, and measure twice before cutting or fitting. Train through accredited vocational programs and experienced mentors rather than trial-and-error on live systems.',
        AppLang.ar:
            'السلامة أولاً في كل حرفة: افصل التيار أو مصدر المياه دائماً قبل العمل، والتزم بوسائل الحماية، وقِس مرّتين قبل القص أو التركيب. وتدرّب عبر برامج مهنية معتمدة أو بإشراف فنيين مختصين لتكتسب الأصول الصحيحة بأمان.',
        AppLang.es:
            'La seguridad es lo primero: corta corriente o agua antes de intervenir, usa protección y mide dos veces. Fórmate mediante programas prácticos o supervisión técnica.',
        AppLang.fr:
            'La sécurité prime toujours : coupez courant ou eau avant intervention, portez les protections et mesurez deux fois. Formez-vous avec un encadrement qualifié.',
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
        AppLang.en: 'Arts, Trades & Farming',
        AppLang.ar: 'الفنون، الحرف والزراعة العملية',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      trackType: {
        AppLang.en: 'Craft & Textile Track',
        AppLang.ar: 'مسار حرفي وتطبيقي',
        AppLang.es: 'Ruta Artesanal y Textil',
        AppLang.fr: 'Parcours Artisanat & Textile',
      },
      summary: {
        AppLang.en:
            'Hands-on craft in taking measurements, drafting patterns, sewing garments, doing alterations, and finishing textiles.',
        AppLang.ar:
            'حرفة عملية في أخذ المقاسات، رسم البترون، خياطة الملابس، إجراء التعديلات، وتشطيب الأقمشة بإتقان.',
        AppLang.es:
            'Oficio práctico en toma de medidas, patronaje, confección, arreglos y acabados textiles.',
        AppLang.fr:
            'Savoir-faire pratique en prise de mesures, patronage, confection, retouches et finitions textiles.',
      },
      skills: {
        AppLang.en: ['Accurate Measuring & Pattern Sense', 'Fabric & Stitch Control', 'Neat Seam & Hem Finishing'],
        AppLang.ar: ['دقة أخذ المقاسات وفهم البترون', 'التحكم بالغرز ونوع القماش', 'إتقان التشطيب والحواف والكي'],
        AppLang.es: ['Medidas Precisas y Patronaje', 'Control de Puntada y Tejido', 'Acabados y Planchado'],
        AppLang.fr: ['Mesures Précises & Patronage', 'Maîtrise du Point & du Tissu', 'Finitions & Repassage'],
      },
      careers: {
        AppLang.en: ['Tailor / Garment Seamstress', 'Alterations & Fitting Specialist', 'Pattern / Handmade Textile Crafter'],
        AppLang.ar: ['خياط أو منفذ ملابس وأزياء', 'مختص تعديلات ومقاسات', 'مختص بترون أو حرف نسيجية وتطريز'],
        AppLang.es: ['Sastre / Confeccionista', 'Especialista en Arreglos', 'Patronista / Artesano Textil'],
        AppLang.fr: ['Couturier / Confectionneur', 'Spécialiste Retouches', 'Modéliste / Artisan Textile'],
      },
      courses: {
        AppLang.en: [
          'Body Measurements & Basic Pattern Drafting',
          'Fabrics, Grainline & Thread Selection',
          'Hand Stitches & Sewing Machine Control',
          'Seams, Zippers, Collars & Hems',
          'Garment Alterations & Resizing',
          'Pressing, Finishing & Quality Check',
        ],
        AppLang.ar: [
          'أخذ المقاسات ورسم البترون الأساسي',
          'أنواع الأقمشة واتجاه النسيج واختيار الخيوط',
          'الغرز اليدوية وضبط ماكينة الخياطة',
          'الخياطات، السحابات، الياقات، والحواف',
          'تعديلات الملابس وتضييق أو تقصير القطع',
          'الكي والتشطيب وفحص جودة التنفيذ',
        ],
        AppLang.es: [
          'Medidas y Patronaje Base',
          'Tejidos, Hilo y Elección de Agujas',
          'Costura a Mano y Manejo de Máquina',
          'Costuras, Cremalleras y Dobladillos',
          'Arreglos y Ajustes de Prendas',
          'Planchado y Acabado Final',
        ],
        AppLang.fr: [
          'Prise de Mesures & Patronage de Base',
          'Tissus, Droit Fil & Choix des Fils',
          'Points Main & Réglage Machine',
          'Coutures, Fermetures & Ourlets',
          'Retouches & Ajustements',
          'Repassage & Contrôle des Finitions',
        ],
      },
      advice: {
        AppLang.en:
            'Begin with cotton or linen scraps to learn straight stitching, tension, and seam allowances before cutting expensive fabric. Good pressing and patience with small details make a clear difference in how finished garments look.',
        AppLang.ar:
            'ابدئي بقطع قماش بسيطة مثل القطن أو الكتان للتدرّب على استقامة الغرز وشدّ الخيط وترك هوامش الخياطة قبل قص أقمشة مكلفة. والاهتمام بالكي والتشطيب الهادئ يصنع فرقاً واضحاً في جودة القطعة النهائية.',
        AppLang.es:
            'Empieza con retales de algodón o lino para practicar costuras rectas y márgenes antes de cortar telas costosas. El planchado y el detalle elevan el acabado.',
        AppLang.fr:
            'Commencez sur des chutes de coton ou lin pour maîtriser points droits, tension et marges avant de couper vos tissus. Le repassage et le soin des finitions font la différence.',
      },
      icon: Icons.checkroom,
    ),
    CareerTrack(
      categoryKey: 'crafts_agri',
      title: {
        AppLang.en: 'Practical Farming & Crop Care',
        AppLang.ar: 'الزراعة العملية ورعاية المحاصيل',
        AppLang.es: 'Agricultura Práctica y Cultivo',
        AppLang.fr: 'Agriculture Pratique & Culture',
      },
      category: {
        AppLang.en: 'Arts, Trades & Farming',
        AppLang.ar: 'الفنون، الحرف والزراعة العملية',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      trackType: {
        AppLang.en: 'Practical & Field Track',
        AppLang.ar: 'مسار زراعي وميداني عملي',
        AppLang.es: 'Ruta Práctica y Agrícola',
        AppLang.fr: 'Parcours Pratique & Agricole',
      },
      summary: {
        AppLang.en:
            'Hands-on care for soil, seeds, seedlings, watering, sunlight, and seasonal crops in gardens, farms, or greenhouses.',
        AppLang.ar:
            'ممارسة عملية للعناية بالتربة، البذور والشتلات، الري، الإضاءة، والمحاصيل الموسمية في الحدائق أو المزارع أو البيوت المحمية.',
        AppLang.es:
            'Cuidado práctico de suelos, semillas, plántulas, riego, luz y cultivos en huertos, fincas o invernaderos.',
        AppLang.fr:
            'Soin pratique des sols, semis, plants, arrosage, lumière et cultures en jardin, parcelle ou serre.',
      },
      skills: {
        AppLang.en: ['Soil & Moisture Observation', 'Watering & Light Balance', 'Patience & Seasonal Care'],
        AppLang.ar: ['ملاحظة التربة والرطوبة وحالة النبات', 'توازن الري والإضاءة والتهوية', 'الصبر ومتابعة الدورات الموسمية'],
        AppLang.es: ['Observación de Suelo y Humedad', 'Equilibrio de Riego y Luz', 'Paciencia y Seguimiento'],
        AppLang.fr: ['Observation Sol & Humidité', 'Équilibre Arrosage & Lumière', 'Patience & Suivi Saisonnier'],
      },
      careers: {
        AppLang.en: ['Crop / Greenhouse Grower', 'Garden & Nursery Caretaker', 'Small Farm / Urban Garden Operator'],
        AppLang.ar: ['مزارع أو منتج محاصيل وحاصلات', 'مشرف أو فني حدائق ومشاتل وبيوت محمية', 'مشغّل مزرعة صغيرة أو مشروع زراعي'],
        AppLang.es: ['Cultivador / Horticultor', 'Encargado de Vivero o Huerto', 'Operador de Pequeña Explotación'],
        AppLang.fr: ['Maraîcher / Cultivateur', 'Jardinier / Pépiniériste', 'Exploitant de Petite Ferme'],
      },
      courses: {
        AppLang.en: [
          'Soil Preparation, Drainage & Compost',
          'Seed Selection, Sowing & Transplanting',
          'Watering Schedules & Drip Basics',
          'Sunlight, Temperature & Shading Care',
          'Healthy Plant Monitoring & Common Pests',
          'Harvesting, Handling & Crop Log',
        ],
        AppLang.ar: [
          'تجهيز التربة والصرف والسماد العضوي',
          'اختيار البذور والزراعة ونقل الشتلات',
          'تنظيم مواعيد الري وأساسيات التنقيط',
          'مراعاة الشمس والحرارة والتظليل',
          'متابعة صحة النبات والوقاية من الآفات',
          'الحصاد والتداول وتدوين ملاحظات المحصول',
        ],
        AppLang.es: [
          'Preparación de Suelo y Compost',
          'Siembra y Trasplante de Plántulas',
          'Riego y Conceptos de Goteo',
          'Luz Solar, Temperatura y Sombra',
          'Seguimiento Sanitario del Cultivo',
          'Cosecha y Registro de Campo',
        ],
        AppLang.fr: [
          'Préparation du Sol & Compost',
          'Semis & Repiquage des Plants',
          'Arrosage & Bases de l’Irrigation',
          'Lumière, Chaleur & Ombrage',
          'Suivi Sanitaire des Cultures',
          'Récolte & Carnet de Culture',
        ],
      },
      advice: {
        AppLang.en:
            'Start small—with a few pots, a small bed, or a local farm visit—and keep simple notes on watering, sun exposure, and plant changes. Overwatering is a common beginner mistake, so check soil moisture before adding water.',
        AppLang.ar:
            'ابدئي بمشروع صغير مثل أحواض أو نباتات متنوعة أو زيارة مزرعة، ودوّني ملاحظات بسيطة عن الري والتعرض للشمس ونمو النبات؛ فالإفراط في الري من أكثر أخطاء البداية شيوعاً، لذا تحقّقي من رطوبة التربة قبل السقاية.',
        AppLang.es:
            'Empieza con pocas plantas o un huerto pequeño y anota riego, luz y evolución. Evita regar en exceso comprobando siempre la humedad del sustrato.',
        AppLang.fr:
            'Commencez petit avec quelques bacs ou une parcelle et notez arrosages, lumière et évolution. Évitez l’excès d’eau en vérifiant l’humidité du sol.',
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
    final category = track.category[lang]!.toLowerCase();
    final trackType = track.trackType[lang]!.toLowerCase();
    final summary = track.summary[lang]!.toLowerCase();
    final skills = track.skills[lang]!.join(' ').toLowerCase();
    final careers = track.careers[lang]!.join(' ').toLowerCase();
    final courses = track.courses[lang]!.join(' ').toLowerCase();
    return title.contains(q) ||
        category.contains(q) ||
        trackType.contains(q) ||
        summary.contains(q) ||
        skills.contains(q) ||
        careers.contains(q) ||
        courses.contains(q);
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
                                    '${item.trackType[lang]!} • ${item.careers[lang]!.join(' • ')}',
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      track.title[lang]!,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      track.trackType[lang]!,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Colors.blueGrey.shade600,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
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
                    Expanded(
                      child: Text(
                        t['coursesLabel']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Color(0xFF1E3A8A),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...track.courses[lang]!.map(
                  (course) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                        Expanded(child: Text(course, style: const TextStyle(fontSize: 13.5))),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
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
                          Expanded(
                            child: Text(
                              t['adviceLabel']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E3A8A),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        track.advice[lang]!,
                        style: const TextStyle(fontSize: 14, height: 1.55),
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
                      style: const TextStyle(fontSize: 16, color: Colors.white70, height: 1.45),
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
                  final trackType = track.trackType[lang]!;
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
                                    const SizedBox(height: 4),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 4,
                                      crossAxisAlignment: WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          category,
                                          style: TextStyle(
                                            color: Colors.blueGrey.shade600,
                                            fontSize: 13,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFEFF6FF),
                                            borderRadius: BorderRadius.circular(8),
                                            border: Border.all(
                                              color: const Color(0xFFBFDBFE),
                                            ),
                                          ),
                                          child: Text(
                                            trackType,
                                            style: const TextStyle(
                                              color: Color(0xFF1E3A8A),
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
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
