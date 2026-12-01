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
      'heroTitle': 'Academic Degrees, Law, Business & Practical Trades',
      'heroSubtitle':
          'Explore university disciplines and hands-on trades through clear academic descriptions, core subjects, career paths, and practical preparation advice.',
      'startQuiz': 'Take Interest Quiz',
      'searchHint': 'Search majors, law, business, trades, skills, or courses...',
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
      'heroTitle': 'التخصصات الجامعية، القانون، الأعمال، والحرف التطبيقية',
      'heroSubtitle':
          'استكشف التخصصات الجامعية والمسارات الحرفية عبر وصف أكاديمي واضح يبيّن طبيعة الدراسة، والمواد النموذجية، والمسارات المهنية، وخطوات الاستعداد العملي.',
      'startQuiz': 'ابدأ اختبار الميول',
      'searchHint': 'ابحث عن تخصص، قانون، محاسبة، تمويل، تسويق، حرفة، أو مادة...',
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
      'heroTitle': 'Grados Universitarios, Derecho, Negocios y Oficios Prácticos',
      'heroSubtitle':
          'Explora disciplinas universitarias y oficios prácticos con descripciones académicas claras, asignaturas típicas, salidas y preparación práctica.',
      'startQuiz': 'Hacer Test Vocacional',
      'searchHint': 'Buscar carreras, derecho, finanzas, marketing, oficios o cursos...',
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
      'heroTitle': 'Filières Universitaires, Droit, Gestion & Métiers Pratiques',
      'heroSubtitle':
          'Explorez disciplines universitaires et métiers pratiques avec des présentations académiques claires, cours types, débouchés et conseils.',
      'startQuiz': 'Faire le Quiz d’Orientation',
      'searchHint': 'Rechercher filière, droit, finance, marketing, métier ou cours...',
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
        AppLang.en: 'Which academic or practical subject draws your curiosity most?',
        AppLang.ar: 'أي مجال دراسي أو عملي يشدّ فضولك واهتمامك أكثر؟',
        AppLang.es: '¿Qué ámbito académico o práctico despierta más tu interés?',
        AppLang.fr: 'Quel domaine académique ou pratique attire le plus votre intérêt ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'Computing, algorithms, software systems, and data analysis',
            AppLang.ar: 'الحوسبة، الخوارزميات، الأنظمة البرمجية، وتحليل البيانات',
            AppLang.es: 'Informática, algoritmos, sistemas de software y análisis de datos',
            AppLang.fr: 'Informatique, algorithmes, systèmes logiciels et analyse de données',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'Human biology, clinical reasoning, medicine, and pharmaceutical science',
            AppLang.ar: 'بيولوجيا الإنسان، التفكير السريري، الطب، والعلوم الصيدلانية والحيوية',
            AppLang.es: 'Biología humana, razonamiento clínico, medicina y farmacia',
            AppLang.fr: 'Biologie humaine, raisonnement clinique, médecine et pharmacie',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'University engineering: electrical systems, architecture, and agricultural engineering',
            AppLang.ar: 'هندسة جامعية: أنظمة كهربائية، عمارة، هندسة زراعية، وطاقة',
            AppLang.es: 'Ingeniería universitaria: eléctrica, arquitectura, agrícola y energía',
            AppLang.fr: 'Ingénierie universitaire : électrique, architecture, agricole et énergie',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'Management, accounting, finance, and marketing in organizations',
            AppLang.ar: 'الإدارة، المحاسبة، التمويل، والتسويق في المؤسسات والأسواق',
            AppLang.es: 'Gestión, contabilidad, finanzas y marketing en organizaciones',
            AppLang.fr: 'Gestion, comptabilité, finance et marketing dans les organisations',
          },
        ),
        QuizOption(
          categoryKey: 'law_policy',
          text: {
            AppLang.en: 'Legal reasoning, statutes, rights, contracts, and public governance',
            AppLang.ar: 'التفكير القانوني، القوانين والنصوص، الحقوق والعقود، والحوكمة',
            AppLang.es: 'Razonamiento jurídico, normas, derechos, contratos y gobernanza',
            AppLang.fr: 'Raisonnement juridique, règles, droits, contrats et gouvernance',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'User experience, interface design, visual systems, and digital media',
            AppLang.ar: 'تجربة المستخدم، تصميم الواجهات، الأنظمة البصرية، والإعلام الرقمي',
            AppLang.es: 'Experiencia de usuario, diseño de interfaces y medios digitales',
            AppLang.fr: 'Expérience utilisateur, design d’interfaces et médias numériques',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'Languages, literature, psychology, sociology, and education',
            AppLang.ar: 'اللغات، الأدب، علم النفس، علم الاجتماع، والتربية والتعليم',
            AppLang.es: 'Idiomas, literatura, psicología, sociología y educación',
            AppLang.fr: 'Langues, littérature, psychologie, sociologie et éducation',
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
        AppLang.en: 'How do you prefer to examine a question or problem?',
        AppLang.ar: 'كيف تفضّل دراسة مسألة أو قضية للوصول إلى فهم واضح؟',
        AppLang.es: '¿Cómo prefieres analizar una cuestión o problema?',
        AppLang.fr: 'Comment préférez-vous analyser une question ou un problème ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'Formal models, structured logic, code, and empirical testing',
            AppLang.ar: 'النماذج المنطقية المنظمة، الخوارزميات والبرمجة، والاختبار التجريبي',
            AppLang.es: 'Modelos formales, lógica estructurada, código y pruebas',
            AppLang.fr: 'Modèles formels, logique structurée, code et expérimentation',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'Biological evidence, clinical signs, lab data, and patient context',
            AppLang.ar: 'الأدلة الحيوية، المؤشرات السريرية، البيانات المخبرية، وحال الإنسان',
            AppLang.es: 'Evidencia biológica, signos clínicos, datos de laboratorio y contexto',
            AppLang.fr: 'Preuves biologiques, signes cliniques, données de labo et contexte',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'Quantitative modeling, physical/spatial principles, and system constraints',
            AppLang.ar: 'النمذجة الكمية، المبادئ الفيزيائية أو الفراغية أو البيئية، وقيود التنفيذ',
            AppLang.es: 'Modelado cuantitativo, principios físicos o espaciales y restricciones',
            AppLang.fr: 'Modélisation quantitative, principes physiques ou spatiaux et contraintes',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'Financial statements, market behavior, incentives, and resource allocation',
            AppLang.ar: 'القوائم المالية، سلوك السوق، الحوافز، وتخصيص الموارد والقرارات',
            AppLang.es: 'Estados financieros, comportamiento de mercado, incentivos y recursos',
            AppLang.fr: 'États financiers, marchés, incitations et allocation des ressources',
          },
        ),
        QuizOption(
          categoryKey: 'law_policy',
          text: {
            AppLang.en: 'Interpreting rules, precedents, legal definitions, and structured arguments',
            AppLang.ar: 'تفسير النصوص والسوابق القانونية، تحرير الحجج، والموازنة بين الحقوق والالتزامات',
            AppLang.es: 'Interpretar normas, precedentes, definiciones jurídicas y argumentos',
            AppLang.fr: 'Interpréter les textes, précédents, qualifications juridiques et arguments',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'Observing human interaction, visual structure, and iterative prototyping',
            AppLang.ar: 'ملاحظة تفاعل الناس، البناء البصري، وتطوير النماذج واختبارها',
            AppLang.es: 'Observar la interacción humana, estructura visual y prototipado',
            AppLang.fr: 'Observer l’usage, la structure visuelle et le prototypage itératif',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'Close reading of texts, human behavior, social institutions, and pedagogy',
            AppLang.ar: 'القراءة التحليلية للنصوص، السلوك البشري، البنى الاجتماعية، وأساليب التعلّم',
            AppLang.es: 'Lectura atenta de textos, conducta humana, sociedad y pedagogía',
            AppLang.fr: 'Lecture attentive des textes, comportements, société et pédagogie',
          },
        ),
        QuizOption(
          categoryKey: 'crafts_agri',
          text: {
            AppLang.en: 'Direct hands-on work with materials, tools, soil, or plants under safety rules',
            AppLang.ar: 'العمل اليدوي المباشر بالخامات والعدد أو التربة والنبات مع مراعاة السلامة',
            AppLang.es: 'Trabajo directo con materiales, herramientas, suelo o plantas con seguridad',
            AppLang.fr: 'Travail direct sur matières, outils, sols ou plantes dans le respect des règles',
          },
        ),
      ],
    ),
    QuizQuestion(
      question: {
        AppLang.en: 'Which skill set do you want to cultivate steadily?',
        AppLang.ar: 'أي مجموعة مهارات تطمح إلى بنائها وتطويرها باستمرار؟',
        AppLang.es: '¿Qué conjunto de habilidades deseas desarrollar de forma constante?',
        AppLang.fr: 'Quel ensemble de compétences souhaitez-vous développer durablement ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'Software architecture, programming, data modeling, and technical debugging',
            AppLang.ar: 'بناء البرمجيات، البرمجة، نمذجة البيانات، وتشخيص المشكلات التقنية',
            AppLang.es: 'Arquitectura de software, programación, datos y depuración técnica',
            AppLang.fr: 'Architecture logicielle, programmation, données et débogage',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'Clinical care, biomedical knowledge, lab precision, and patient communication',
            AppLang.ar: 'الرعاية السريرية، العلوم الحيوية، الدقة المخبرية، والتواصل مع المرضى',
            AppLang.es: 'Atención clínica, biomedicina, precisión en laboratorio y comunicación',
            AppLang.fr: 'Soins cliniques, biomédecine, rigueur en laboratoire et écoute',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'Engineering analysis, architectural or electrical design, and resource/water planning',
            AppLang.ar: 'التحليل الهندسي، التصميم الكهربائي أو المعماري، وتخطيط المياه والأنظمة',
            AppLang.es: 'Análisis de ingeniería, diseño eléctrico o arquitectónico y recursos',
            AppLang.fr: 'Analyse d’ingénierie, conception électrique ou architecturale et ressources',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'Accounting records, financial valuation, market research, and leadership',
            AppLang.ar: 'القوائم المحاسبية، التقييم المالي، دراسة الأسواق، والقيادة الإدارية',
            AppLang.es: 'Contabilidad, valoración financiera, investigación de mercados y liderazgo',
            AppLang.fr: 'Comptabilité, évaluation financière, études de marché et leadership',
          },
        ),
        QuizOption(
          categoryKey: 'law_policy',
          text: {
            AppLang.en: 'Legal research, contract drafting, statutory analysis, and persuasive advocacy',
            AppLang.ar: 'البحث القانوني، صياغة العقود والمذكرات، تحليل النصوص، والمرافعة المنظمة',
            AppLang.es: 'Investigación jurídica, redacción de contratos, análisis legal y argumentación',
            AppLang.fr: 'Recherche juridique, rédaction de contrats, analyse des textes et plaidoirie',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'UX research, interface prototyping, visual hierarchy, and digital media craft',
            AppLang.ar: 'أبحاث المستخدم، النماذج التفاعلية، التنسيق البصري، وصناعة المحتوى الرقمي',
            AppLang.es: 'Investigación UX, prototipado, jerarquía visual y medios digitales',
            AppLang.fr: 'Recherche UX, prototypage, hiérarchie visuelle et médias numériques',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'Language mastery, critical writing, behavioral/social research, and teaching',
            AppLang.ar: 'إتقان اللغات، الكتابة النقدية، البحث النفسي أو الاجتماعي، والتدريس',
            AppLang.es: 'Dominio de idiomas, escritura crítica, investigación social y docencia',
            AppLang.fr: 'Maîtrise des langues, écriture critique, recherche sociale et pédagogie',
          },
        ),
        QuizOption(
          categoryKey: 'crafts_agri',
          text: {
            AppLang.en: 'Artistic craft, safe trade execution, garment tailoring, or practical crop care',
            AppLang.ar: 'الحرف الفنية، التنفيذ المهني الآمن، التفصيل والخياطة، أو رعاية المحاصيل',
            AppLang.es: 'Oficio artístico, ejecución técnica segura, costura o cultivo práctico',
            AppLang.fr: 'Artisanat, exécution technique sûre, couture ou culture pratique',
          },
        ),
      ],
    ),
    QuizQuestion(
      question: {
        AppLang.en: 'What kind of preparation path are you looking to follow?',
        AppLang.ar: 'ما طبيعة مسار الإعداد والتأهيل الذي تتطلع إليه؟',
        AppLang.es: '¿Qué tipo de itinerario formativo buscas seguir?',
        AppLang.fr: 'Quel type de parcours de formation souhaitez-vous suivre ?',
      },
      options: [
        QuizOption(
          categoryKey: 'tech',
          text: {
            AppLang.en: 'University computing degree combined with coding and software projects',
            AppLang.ar: 'دراسة حوسبة جامعية مقرونة بالتطبيق البرمجي وبناء المشاريع',
            AppLang.es: 'Grado universitario en informática con práctica y proyectos de software',
            AppLang.fr: 'Cursus universitaire informatique allié à la pratique et aux projets',
          },
        ),
        QuizOption(
          categoryKey: 'health',
          text: {
            AppLang.en: 'University health or pharmaceutical degree with disciplined science and lab study',
            AppLang.ar: 'دراسة صحية أو صيدلانية جامعية تتطلب التزاماً علمياً ومخبرياً مستمراً',
            AppLang.es: 'Grado universitario en salud o farmacia con rigor científico y de laboratorio',
            AppLang.fr: 'Cursus santé ou pharmacie avec rigueur scientifique et pratique de labo',
          },
        ),
        QuizOption(
          categoryKey: 'engineering',
          text: {
            AppLang.en: 'University engineering or architecture program with math, labs, and studio work',
            AppLang.ar: 'برنامج هندسي أو معماري جامعي يجمع بين الرياضيات والمختبر والاستوديو',
            AppLang.es: 'Programa universitario de ingeniería o arquitectura con cálculo y taller',
            AppLang.fr: 'Cursus ingénierie ou architecture alliant maths, labo et atelier',
          },
        ),
        QuizOption(
          categoryKey: 'business',
          text: {
            AppLang.en: 'University business, accounting, finance, or marketing degree with case analysis',
            AppLang.ar: 'دراسة جامعية في الإدارة أو المحاسبة أو التمويل أو التسويق مع تحليل الحالات',
            AppLang.es: 'Grado en administración, contabilidad, finanzas o marketing con casos',
            AppLang.fr: 'Cursus gestion, comptabilité, finance ou marketing avec études de cas',
          },
        ),
        QuizOption(
          categoryKey: 'law_policy',
          text: {
            AppLang.en: 'University law degree focused on legal analysis, statutes, and case reasoning',
            AppLang.ar: 'دراسة جامعية في القانون تركّز على تحليل النصوص والقضايا والحجج القانونية',
            AppLang.es: 'Grado en Derecho centrado en análisis normativo, jurisprudencia y casos',
            AppLang.fr: 'Cursus de Droit centré sur l’analyse des textes, la jurisprudence et les cas',
          },
        ),
        QuizOption(
          categoryKey: 'design',
          text: {
            AppLang.en: 'Digital design and media study paired with a portfolio of user-focused work',
            AppLang.ar: 'دراسة أو تعلم تصميم رقمي وإعلامي مع بناء معرض أعمال يبرز الحلول العملية',
            AppLang.es: 'Formación en diseño digital y medios con un portafolio de casos reales',
            AppLang.fr: 'Formation design numérique et médias avec un portfolio de projets',
          },
        ),
        QuizOption(
          categoryKey: 'humanities',
          text: {
            AppLang.en: 'University humanities, social sciences, or education degree with research and practice',
            AppLang.ar: 'دراسة إنسانية أو اجتماعية أو تربوية جامعية مع القراءة والبحث والتطبيق',
            AppLang.es: 'Grado en humanidades, ciencias sociales o educación con investigación',
            AppLang.fr: 'Cursus lettres, sciences humaines ou éducation avec recherche et pratique',
          },
        ),
        QuizOption(
          categoryKey: 'crafts_agri',
          text: {
            AppLang.en: 'Vocational or craft training with hands-on practice, safety care, and guidance',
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
        AppLang.en: 'Business, Finance & Accounting',
        AppLang.ar: 'الأعمال، التمويل والمحاسبة',
        AppLang.es: 'Negocios, Finanzas y Contabilidad',
        AppLang.fr: 'Gestion, Finance & Comptabilité',
      },
    ),
    CategoryItem(
      key: 'law_policy',
      labels: {
        AppLang.en: 'Law & Legal Studies',
        AppLang.ar: 'القانون والدراسات القانونية',
        AppLang.es: 'Derecho y Estudios Jurídicos',
        AppLang.fr: 'Droit & Études Juridiques',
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
            'Concentrates on the foundations of computation, algorithms, data structures, software systems, and machine intelligence, preparing students to analyze problems formally and build reliable computing solutions.',
        AppLang.ar:
            'يركّز على أسس الحوسبة، الخوارزميات، هياكل البيانات، النظم البرمجية، وتعلّم الآلة؛ لتمكين الطالب من صياغة المشكلات بمنهج تحليلي وبناء أنظمة برمجية موثوقة.',
        AppLang.es:
            'Se centra en los fundamentos de la computación, algoritmos, estructuras de datos, sistemas de software e inteligencia artificial para resolver problemas con rigor.',
        AppLang.fr:
            'Porte sur les fondements de l’informatique, l’algorithmique, les structures de données, les systèmes logiciels et l’apprentissage automatique.',
      },
      skills: {
        AppLang.en: ['Algorithmic & Logical Reasoning', 'Software Design & Coding', 'Data & Statistical Literacy'],
        AppLang.ar: ['التفكير الخوارزمي والمنطقي', 'تصميم البرمجيات والبرمجة', 'فهم البيانات والأسس الإحصائية'],
        AppLang.es: ['Razonamiento Algorítmico', 'Diseño y Programación', 'Análisis de Datos'],
        AppLang.fr: ['Raisonnement Algorithmique', 'Conception Logicielle & Code', 'Analyse de Données'],
      },
      careers: {
        AppLang.en: ['Software / Systems Engineer', 'Machine Learning / Data Specialist', 'Application & Backend Developer'],
        AppLang.ar: ['مهندس برمجيات أو أنظمة', 'مختص تعلّم آلة أو بيانات', 'مطور تطبيقات وخدمات خلفية'],
        AppLang.es: ['Ingeniero de Software / Sistemas', 'Especialista en Datos / IA', 'Desarrollador de Aplicaciones'],
        AppLang.fr: ['Ingénieur Logiciel / Systèmes', 'Spécialiste Données / IA', 'Développeur d’Applications'],
      },
      courses: {
        AppLang.en: [
          'Introduction to Programming & Problem Solving',
          'Data Structures & Algorithms',
          'Computer Organization & Operating Systems',
          'Database Management Systems',
          'Discrete Mathematics, Probability & Linear Algebra',
          'Machine Learning & Software Engineering',
        ],
        AppLang.ar: [
          'مقدمة في البرمجة وحل المشكلات',
          'هياكل البيانات والخوارزميات',
          'تنظيم الحاسوب ونظم التشغيل',
          'نظم إدارة قواعد البيانات',
          'الرياضيات المتقطعة والاحتمالات والجبر الخطي',
          'تعلّم الآلة وهندسة البرمجيات',
        ],
        AppLang.es: [
          'Introducción a la Programación',
          'Estructuras de Datos y Algoritmos',
          'Arquitectura de Computadores y Sistemas Operativos',
          'Sistemas de Bases de Datos',
          'Matemática Discreta, Probabilidad y Álgebra Lineal',
          'Aprendizaje Automático e Ingeniería de Software',
        ],
        AppLang.fr: [
          'Introduction à la Programmation',
          'Structures de Données & Algorithmique',
          'Architecture des Ordinateurs & Systèmes',
          'Systèmes de Bases de Données',
          'Mathématiques Discrètes, Probabilités & Algèbre',
          'Apprentissage Automatique & Génie Logiciel',
        ],
      },
      advice: {
        AppLang.en:
            'Begin with one clear programming language such as Python and focus on problem decomposition, testing, and reading error messages rather than memorizing code. Build small projects regularly to connect theoretical algorithms with working software.',
        AppLang.ar:
            'ابدأ بلغة برمجة واضحة مثل Python وركّز على تقسيم المسألة، واختبار الحالات، وفهم رسائل الخطأ بدلاً من حفظ الشيفرات. ابنِ مشاريع صغيرة باستمرار لربط المفاهيم النظرية ببرمجيات عملية قابلة للتشغيل.',
        AppLang.es:
            'Empieza con un lenguaje claro como Python y céntrate en descomponer problemas, probar casos y leer errores. Desarrolla proyectos pequeños con regularidad.',
        AppLang.fr:
            'Commencez par un langage clair comme Python et concentrez-vous sur la décomposition des problèmes, les tests et la lecture des erreurs via de petits projets réguliers.',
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
        AppLang.en: 'University / Technical Major',
        AppLang.ar: 'تخصص أكاديمي وتقني',
        AppLang.es: 'Grado / Ruta Técnica',
        AppLang.fr: 'Filière Universitaire & Technique',
      },
      summary: {
        AppLang.en:
            'Examines how distributed systems, networks, and cloud infrastructures are built, secured against threats, and maintained under resilience and compliance requirements.',
        AppLang.ar:
            'يبحث في كيفية بناء الأنظمة الموزّعة والشبكات والبنى السحابية، وتحصينها ضد المخاطر، وتشغيلها وفق متطلبات الموثوقية والامتثال الأمني.',
        AppLang.es:
            'Estudia cómo se diseñan, protegen y mantienen redes, sistemas distribuidos e infraestructuras en la nube bajo criterios de resiliencia y seguridad.',
        AppLang.fr:
            'Étudie la conception, la sécurisation et la maintenance des réseaux, systèmes distribués et infrastructures cloud dans une logique de résilience.',
      },
      skills: {
        AppLang.en: ['Network & OS Architecture', 'Threat & Risk Analysis', 'Cloud & Access Governance'],
        AppLang.ar: ['فهم بنية الشبكات وأنظمة التشغيل', 'تحليل التهديدات والمخاطر', 'إدارة الصلاحيات والأنظمة السحابية'],
        AppLang.es: ['Arquitectura de Redes y Sistemas', 'Análisis de Riesgos', 'Gestión de Accesos y Nube'],
        AppLang.fr: ['Architecture Réseaux & Systèmes', 'Analyse des Risques', 'Gestion des Accès & Cloud'],
      },
      careers: {
        AppLang.en: ['Information Security Analyst', 'Cloud Systems / Infrastructure Engineer', 'Security & Resilience Specialist'],
        AppLang.ar: ['محلل أمن معلومات', 'مهندس أنظمة وبنية سحابية', 'مختص حماية وموثوقية الأنظمة'],
        AppLang.es: ['Analista de Seguridad de la Información', 'Ingeniero de Sistemas / Cloud', 'Especialista en Resiliencia'],
        AppLang.fr: ['Analyste Sécurité de l’Information', 'Ingénieur Systèmes / Cloud', 'Spécialiste Résilience & Sécurité'],
      },
      courses: {
        AppLang.en: [
          'Computer Networks & Internet Protocols',
          'Operating Systems & System Administration',
          'Applied Cryptography & Authentication',
          'Network & Application Security',
          'Cloud Computing & Distributed Systems',
          'Risk Assessment, Policy & Incident Handling',
        ],
        AppLang.ar: [
          'شبكات الحاسب وبروتوكولات الإنترنت',
          'أنظمة التشغيل وإدارة الأنظمة',
          'التشفير التطبيقي وآليات التحقق',
          'أمن الشبكات والتطبيقات',
          'الحوسبة السحابية والأنظمة الموزّعة',
          'تقييم المخاطر والسياسات والاستجابة للحوادث',
        ],
        AppLang.es: [
          'Redes de Computadoras y Protocolos',
          'Sistemas Operativos y Administración',
          'Criptografía Aplicada y Autenticación',
          'Seguridad en Redes y Aplicaciones',
          'Computación en la Nube',
          'Gestión de Riesgos y Respuesta a Incidentes',
        ],
        AppLang.fr: [
          'Réseaux Informatiques & Protocoles',
          'Systèmes d’Exploitation & Administration',
          'Cryptographie Appliquée & Authentification',
          'Sécurité des Réseaux & Applications',
          'Informatique en Nuage & Systèmes Distribués',
          'Gestion des Risques & Réponse aux Incidents',
        ],
      },
      advice: {
        AppLang.en:
            'Build a firm command of networking, permissions, and operating systems before focusing on defensive or offensive tooling. Practice exclusively in authorized lab environments and keep clear records of configurations and findings.',
        AppLang.ar:
            'أتقن أولاً أساسيات الشبكات والصلاحيات وأنظمة التشغيل قبل التعمق في أدوات الفحص والحماية. وتدرّب حصراً في بيئات مختبرية مصرّحة مع توثيق الخطوات والنتائج بدقة.',
        AppLang.es:
            'Domina primero redes, permisos y sistemas operativos antes de centrarte en herramientas específicas. Practica solo en entornos autorizados y documenta tus pruebas.',
        AppLang.fr:
            'Maîtrisez d’abord les réseaux, les droits d’accès et les systèmes avant d’explorer les outils spécialisés. Entraînez-vous uniquement en environnement autorisé.',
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
            'Integrates biomedical sciences, human anatomy and physiology, clinical reasoning, and patient-centered care to understand health, disease, and prevention.',
        AppLang.ar:
            'يجمع بين العلوم الحيوية الطبية، التشريح ووظائف الأعضاء، التفكير السريري، والرعاية المرتكزة على المريض لفهم الصحة والمرض والوقاية.',
        AppLang.es:
            'Integra ciencias biomédicas, anatomía y fisiología, razonamiento clínico y atención centrada en el paciente para abordar salud y enfermedad.',
        AppLang.fr:
            'Associe sciences biomédicales, anatomie et physiologie, raisonnement clinique et soin centré sur le patient.',
      },
      skills: {
        AppLang.en: ['Biomedical & Clinical Reasoning', 'Careful Observation & Ethics', 'Clear Patient Communication'],
        AppLang.ar: ['التفكير الحيوي والسريري', 'الدقة والملاحظة والالتزام الأخلاقي', 'التواصل الواضح مع المرضى'],
        AppLang.es: ['Razonamiento Clínico', 'Observación y Ética', 'Comunicación con el Paciente'],
        AppLang.fr: ['Raisonnement Clinique', 'Observation & Éthique', 'Communication avec le Patient'],
      },
      careers: {
        AppLang.en: ['Physician / Clinical Practitioner', 'Biomedical / Public Health Researcher', 'Healthcare & Clinical Specialist'],
        AppLang.ar: ['طبيب أو ممارس سريري (وفق مسار التخصص)', 'باحث في العلوم الطبية أو الصحة العامة', 'أخصائي في المجال الصحي والسريري'],
        AppLang.es: ['Médico / Profesional Clínico', 'Investigador Biomédico o de Salud Pública', 'Especialista Sanitario'],
        AppLang.fr: ['Médecin / Praticien Clinique', 'Chercheur Biomédical ou Santé Publique', 'Spécialiste de Santé'],
      },
      courses: {
        AppLang.en: [
          'Human Anatomy & Embryology',
          'Human Physiology & Biochemistry',
          'Microbiology, Immunology & Pathology',
          'General & Systemic Pharmacology',
          'Clinical Methods & Patient History',
          'Evidence-Based Medicine & Medical Ethics',
        ],
        AppLang.ar: [
          'علم التشريح وعلم الأجنة',
          'علم وظائف الأعضاء والكيمياء الحيوية',
          'الأحياء الدقيقة والمناعة وعلم الأمراض',
          'علم الأدوية العام والجهازي',
          'المهارات السريرية وأخذ التاريخ المرضي',
          'الطب المبني على الدليل وأخلاقيات المهنة',
        ],
        AppLang.es: [
          'Anatomía Humana y Embriología',
          'Fisiología Humana y Bioquímica',
          'Microbiología, Inmunología y Patología',
          'Farmacología General y Clínica',
          'Propedéutica y Habilidades Clínicas',
          'Medicina Basada en Evidencia y Ética',
        ],
        AppLang.fr: [
          'Anatomie Humaine & Embryologie',
          'Physiologie Humaine & Biochimie',
          'Microbiologie, Immunologie & Pathologie',
          'Pharmacologie Générale & Clinique',
          'Sémiologie & Approche Clinique',
          'Médecine Fondée sur les Preuves & Éthique',
        ],
      },
      advice: {
        AppLang.en:
            'Approach medical study as a long-term commitment to scientific understanding and human care. Build steady weekly study habits in biology and chemistry, and maintain balanced rest and wellbeing throughout demanding training years.',
        AppLang.ar:
            'تعامل مع الدراسة الطبية بوصفها التزاماً علمياً وإنسانياً طويل النفس لفهم الجسم والرعاية الصحية. ابنِ عادة مراجعة أسبوعية ثابتة في الأحياء والكيمياء، وحافظ على توازنك الصحي والذهني خلال سنوات التحصيل الطويلة.',
        AppLang.es:
            'Afronta el estudio médico como un compromiso sostenido con la ciencia y el cuidado humano. Mantén hábitos constantes y cuida tu descanso y equilibrio.',
        AppLang.fr:
            'Abordez les études médicales comme un engagement durable envers la science et le soin. Gardez un rythme régulier et préservez votre équilibre.',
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
            'Focuses on medicinal and analytical chemistry, molecular biology, drug formulation, safe therapy management, and biological laboratory investigation.',
        AppLang.ar:
            'يركّز على الكيمياء الدوائية والتحليلية، البيولوجيا الجزيئية، تركيب الأشكال الدوائية، سلامة العلاج، والبحث المخبري الحيوي.',
        AppLang.es:
            'Se centra en química farmacéutica y analítica, biología molecular, formulación de medicamentos, seguridad terapéutica e investigación.',
        AppLang.fr:
            'Porte sur la chimie analytique et médicinale, la biologie moléculaire, la formulation, la sécurité thérapeutique et la recherche.',
      },
      skills: {
        AppLang.en: ['Chemical & Molecular Literacy', 'Laboratory Method & Precision', 'Medication Safety Guidance'],
        AppLang.ar: ['فهم الكيمياء والعلوم الجزيئية', 'الدقة والمنهجية في المختبر', 'إرشاد الاستخدام الآمن للدواء'],
        AppLang.es: ['Química y Biología Molecular', 'Precisión de Laboratorio', 'Seguridad Farmacoterapéutica'],
        AppLang.fr: ['Chimie & Biologie Moléculaire', 'Rigueur au Laboratoire', 'Bon Usage du Médicament'],
      },
      careers: {
        AppLang.en: ['Pharmacist (Clinical / Community)', 'Biotechnology / Lab Researcher', 'Quality & Drug Safety Specialist'],
        AppLang.ar: ['صيدلي (سريري أو مجتمعي)', 'باحث أو محلل في التقنية الحيوية', 'أخصائي جودة وسلامة دوائية'],
        AppLang.es: ['Farmacéutico Clínico / Comunitario', 'Investigador en Biotecnología', 'Especialista en Calidad / Seguridad'],
        AppLang.fr: ['Pharmacien Clinicien / d’Officine', 'Chercheur en Biotechnologie', 'Spécialiste Qualité / Vigilance'],
      },
      courses: {
        AppLang.en: [
          'Organic & Medicinal Chemistry',
          'Pharmaceutical Analysis & Instrumentation',
          'Molecular & Cellular Biology',
          'Pharmacology & Pharmacotherapy',
          'Pharmaceutics & Dosage Forms',
          'Biotechnology & Quality Assurance',
        ],
        AppLang.ar: [
          'الكيمياء العضوية والدوائية',
          'التحليل الصيدلاني والأجهزة',
          'البيولوجيا الجزيئية والخلوية',
          'علم الأدوية والعلاج الدوائي',
          'الصيدلانيات والأشكال الصيدلانية',
          'التقنية الحيوية وضمان الجودة',
        ],
        AppLang.es: [
          'Química Orgánica y Farmacéutica',
          'Análisis Farmacéutico',
          'Biología Molecular y Celular',
          'Farmacología y Farmacoterapia',
          'Tecnología Farmacéutica',
          'Biotecnología y Control de Calidad',
        ],
        AppLang.fr: [
          'Chimie Organique & Médicinale',
          'Analyse Pharmaceutique',
          'Biologie Moléculaire & Cellulaire',
          'Pharmacologie & Pharmacothérapie',
          'Pharmacie Galénique',
          'Biotechnologie & Assurance Qualité',
        ],
      },
      advice: {
        AppLang.en:
            'Strengthen your grasp of chemistry, molecular structures, and quantitative lab calculations. Precision in units, concentrations, and interactions is vital both in laboratory analysis and in safe medication counseling.',
        AppLang.ar:
            'قوِّ فهمك للكيمياء والبنى الجزيئية والحسابات المخبرية؛ فالدقة في الوحدات والتراكيز والتداخلات الدوائية أساسية سواء في التحليل المخبري أو في الإرشاد الدوائي الآمن.',
        AppLang.es:
            'Refuerza química, estructura molecular y cálculos de laboratorio. La precisión en unidades y dosis es clave tanto en el laboratorio como en la farmacia.',
        AppLang.fr:
            'Renforcez chimie, biologie moléculaire et calculs de laboratoire. La rigueur sur les dosages et les unités est indispensable.',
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
            'Applies mathematics, electromagnetism, and circuit theory to electrical power generation and distribution, electronics, control systems, and signal processing.',
        AppLang.ar:
            'يطبّق الرياضيات والكهرومغناطيسية ونظرية الدوائر في توليد ونقل الطاقة الكهربائية، الإلكترونيات، أنظمة التحكم، ومعالجة الإشارات.',
        AppLang.es:
            'Aplica matemáticas, electromagnetismo y teoría de circuitos a potencia eléctrica, electrónica, control y procesamiento de señales.',
        AppLang.fr:
            'Applique mathématiques, électromagnétisme et théorie des circuits à l’énergie électrique, l’électronique, l’automatique et le traitement du signal.',
      },
      skills: {
        AppLang.en: ['Mathematical & Circuit Analysis', 'Electromagnetic & System Design', 'Engineering Safety & Testing'],
        AppLang.ar: ['التحليل الرياضي وتحليل الدوائر', 'تصميم الأنظمة الكهرومغناطيسية', 'السلامة والفحص الهندسي'],
        AppLang.es: ['Análisis Matemático y de Circuitos', 'Diseño de Sistemas', 'Seguridad y Ensayo Técnico'],
        AppLang.fr: ['Analyse Mathématique & Circuits', 'Conception de Systèmes', 'Sécurité & Essais Techniques'],
      },
      careers: {
        AppLang.en: ['Electrical / Power Systems Engineer', 'Electronics / Control Engineer', 'Signal / Grid Systems Engineer'],
        AppLang.ar: ['مهندس كهربائي أو أنظمة طاقة', 'مهندس إلكترونيات أو تحكم', 'مهندس إشارات أو شبكات كهربائية'],
        AppLang.es: ['Ingeniero Eléctrico / de Potencia', 'Ingeniero Electrónico / de Control', 'Ingeniero de Redes / Señales'],
        AppLang.fr: ['Ingénieur Électricien / Réseaux', 'Ingénieur Électronique / Contrôle', 'Ingénieur Signaux / Énergie'],
      },
      courses: {
        AppLang.en: [
          'Calculus, Linear Algebra & Differential Equations',
          'Electric Circuits & Network Theory',
          'Electromagnetic Fields & Waves',
          'Analog & Digital Electronics',
          'Signals, Systems & Automatic Control',
          'Electric Machines & Power Systems',
        ],
        AppLang.ar: [
          'التفاضل والتكامل والجبر الخطي والمعادلات التفاضلية',
          'الدوائر الكهربائية ونظرية الشبكات',
          'المجالات الكهرومغناطيسية والموجات',
          'الإلكترونيات التماثلية والرقمية',
          'الإشارات والنظم والتحكم الآلي',
          'الآلات الكهربائية وأنظمة القوى',
        ],
        AppLang.es: [
          'Cálculo, Álgebra Lineal y Ecuaciones Diferenciales',
          'Circuitos Eléctricos',
          'Electromagnetismo y Ondas',
          'Electrónica Analógica y Digital',
          'Señales, Sistemas y Control Automático',
          'Máquinas Eléctricas y Sistemas de Potencia',
        ],
        AppLang.fr: [
          'Calcul, Algèbre Linéaire & Équations Différentielles',
          'Circuits Électriques',
          'Électromagnétisme & Ondes',
          'Électronique Analogique & Numérique',
          'Signaux, Systèmes & Automatique',
          'Machines Électriques & Réseaux de Puissance',
        ],
      },
      advice: {
        AppLang.en:
            'Build solid foundations in calculus, physics, and circuit laws early. Use simulation tools to verify designs safely, and distinguish between university electrical engineering and hands-on electrical trade installation.',
        AppLang.ar:
            'قوِّ أساسك المبكر في التفاضل والتكامل والفيزياء وقوانين الدوائر. استخدم برامج المحاكاة للتحقق من التصميمات بأمان، وفرّق بين دراسة الهندسة الكهربائية وتصميم الأنظمة وبين أعمال التمديد والتركيب الحرفية.',
        AppLang.es:
            'Refuerza cálculo, física y leyes de circuitos desde el inicio. Usa simuladores con seguridad y distingue entre ingeniería eléctrica y oficio de instalación.',
        AppLang.fr:
            'Consolidez calcul, physique et lois des circuits dès le début. Utilisez des simulateurs sans risque et distinguez ingénierie et métier d’installation.',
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
            'Combines spatial design, architectural theory, structural principles, building materials, and environmental performance to shape buildings and civic spaces for human activity.',
        AppLang.ar:
            'يجمع بين التصميم الفراغي، النظرية المعمارية، المبادئ الإنشائية، مواد البناء، والأداء البيئي لتشكيل المباني والفراغات العمرانية بما يخدم الإنسان.',
        AppLang.es:
            'Combina diseño espacial, teoría arquitectónica, principios estructurales, materiales y entorno para proyectar edificios y espacios habitables.',
        AppLang.fr:
            'Associe conception spatiale, théorie architecturale, logique constructive, matériaux et environnement pour façonner espaces et édifices.',
      },
      skills: {
        AppLang.en: ['Spatial & Architectural Design', 'Freehand, CAD & 3D Representation', 'Structural & Environmental Judgment'],
        AppLang.ar: ['التصميم الفراغي والمعماري', 'الرسم اليدوي والرقمي والنمذجة', 'الوعي الإنشائي والبيئي'],
        AppLang.es: ['Diseño Espacial', 'Dibujo y Modelado 3D', 'Criterio Constructivo y Ambiental'],
        AppLang.fr: ['Conception Spatiale', 'Dessin & Modélisation 3D', 'Culture Constructive & Environnement'],
      },
      careers: {
        AppLang.en: ['Architect', 'Urban / Spatial Design Specialist', 'Architectural / Building Design Consultant'],
        AppLang.ar: ['مهندس معماري', 'مختص تصميم عمراني أو فراغي', 'مصمم ومستشار معماري للمباني'],
        AppLang.es: ['Arquitecto', 'Especialista en Diseño Urbano', 'Consultor de Proyecto Arquitectónico'],
        AppLang.fr: ['Architecte', 'Spécialiste d’Aménagement / Espace', 'Concepteur de Projet Architectural'],
      },
      courses: {
        AppLang.en: [
          'Architectural Design Studio',
          'Architectural History & Theory',
          'Building Construction & Materials',
          'Structures & Tectonics',
          'Environmental Systems & Daylight',
          'Architectural Drawing, CAD & Modeling',
        ],
        AppLang.ar: [
          'استوديو التصميم المعماري',
          'تاريخ ونظريات العمارة',
          'إنشاء المباني ومواد البناء',
          'المنشآت والأنظمة الإنشائية',
          'البيئة والإضاءة الطبيعية والراحة الحرارية',
          'الرسم المعماري والحاسوبي والنمذجة',
        ],
        AppLang.es: [
          'Taller de Proyecto Arquitectónico',
          'Historia y Teoría de la Arquitectura',
          'Construcción y Materiales',
          'Estructuras',
          'Acondicionamiento Ambiental y Luz',
          'Dibujo Arquitectónico y Modelado',
        ],
        AppLang.fr: [
          'Atelier de Projet Architectural',
          'Histoire & Théorie de l’Architecture',
          'Construction & Matériaux',
          'Structures',
          'Ambiances, Lumière & Environnement',
          'Dessin d’Architecture & Modélisation',
        ],
      },
      advice: {
        AppLang.en:
            'Practice freehand sketching regularly and study how daylight, circulation, scale, and materials shape how people experience a room or street. Expect iterative studio critiques and revisions as an essential part of developing architectural judgment.',
        AppLang.ar:
            'تدرّب بانتظام على الرسم اليدوي وادرس كيف تؤثر الإضاءة الطبيعية والحركة والمقياس والخامات في تجربة الناس داخل الفراغ أو الشارع. وتقبّل المراجعة المستمرة وتطوير المسودات بوصفهما جوهر النضج المعماري.',
        AppLang.es:
            'Practica el dibujo a mano y analiza cómo luz, escala, circulación y materiales configuran los espacios. Acepta la revisión iterativa del taller.',
        AppLang.fr:
            'Pratiquez le croquis à main levée et observez comment lumière, échelle, parcours et matériaux façonnent l’espace. Accueillez l’itération de projet.',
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
            'Applies engineering science, hydrology, soil mechanics, and biological systems knowledge to irrigation, soil conservation, controlled environments, and sustainable food production.',
        AppLang.ar:
            'يطبّق العلوم الهندسية، الهيدرولوجيا، خواص التربة، والنظم الحيوية في الري، حفظ التربة، البيئات الزراعية المتحكّم بها، وإنتاج الغذاء المستدام.',
        AppLang.es:
            'Aplica ciencia de la ingeniería, hidrología, suelos y sistemas biológicos al riego, conservación de suelos, entornos controlados y producción sostenible.',
        AppLang.fr:
            'Applique sciences de l’ingénieur, hydrologie, sols et systèmes biologiques à l’irrigation, la conservation des sols et la production durable.',
      },
      skills: {
        AppLang.en: ['Irrigation, Soil & Water Modeling', 'Applied Math, Physics & Biology', 'Resource & Land Planning'],
        AppLang.ar: ['نمذجة الري والتربة والمياه', 'تطبيق الرياضيات والفيزياء والعلوم الحيوية', 'تخطيط الموارد والأراضي'],
        AppLang.es: ['Modelado de Riego, Suelo y Agua', 'Ciencia Aplicada', 'Planificación de Recursos'],
        AppLang.fr: ['Modélisation Eau, Sol & Irrigation', 'Sciences Appliquées', 'Gestion des Ressources'],
      },
      careers: {
        AppLang.en: ['Agricultural Engineer', 'Irrigation & Water Systems Engineer', 'Agro-Environmental / Controlled-Environment Specialist'],
        AppLang.ar: ['مهندس زراعي', 'مهندس أنظمة ري ومياه', 'مختص أنظمة زراعية وبيئية أو بيوت محمية'],
        AppLang.es: ['Ingeniero Agrícola', 'Ingeniero de Riego y Agua', 'Especialista Agroambiental'],
        AppLang.fr: ['Ingénieur Agricole', 'Ingénieur Irrigation & Eau', 'Spécialiste Agro-Environnement'],
      },
      courses: {
        AppLang.en: [
          'Soil Physics & Soil Mechanics',
          'Hydraulics & Irrigation Engineering',
          'Crop Physiology & Soil-Plant-Water Relations',
          'Agricultural Structures & Greenhouses',
          'Water Conservation & Salinity Control',
          'Environmental & Land Resource Management',
        ],
        AppLang.ar: [
          'فيزياء التربة وميكانيك التربة',
          'الهيدروليكا وهندسة الري',
          'فسيولوجيا المحاصيل وعلاقات التربة والنبات والماء',
          'المنشآت الزراعية والبيوت المحمية',
          'حفظ المياه ومعالجة الملوحة',
          'إدارة الموارد البيئية والأراضي الزراعية',
        ],
        AppLang.es: [
          'Física y Mecánica de Suelos',
          'Hidráulica e Ingeniería de Riego',
          'Fisiología de Cultivos y Relación Agua-Suelo',
          'Estructuras Agrícolas e Invernaderos',
          'Conservación del Agua y Salinidad',
          'Gestión de Recursos Ambientales',
        ],
        AppLang.fr: [
          'Physique & Mécanique des Sols',
          'Hydraulique & Génie de l’Irrigation',
          'Physiologie Végétale & Relations Eau-Sol',
          'Équipements & Serres Agricoles',
          'Économie de l’Eau & Salinité',
          'Gestion des Ressources Environnementales',
        ],
      },
      advice: {
        AppLang.en:
            'Build strong foundations in math, physics, chemistry, and biology, and examine real water and soil conditions in your region. Keep a clear distinction between designing agricultural systems as an engineer and performing hands-on day-to-day farming.',
        AppLang.ar:
            'قوِّ أساسك في الرياضيات والفيزياء والكيمياء والأحياء، وادرس واقع المياه والتربة في بيئتك. وفرّق بوضوح بين تصميم الأنظمة والمنشآت الزراعية كمهندس وبين الزراعة العملية اليومية المباشرة.',
        AppLang.es:
            'Refuerza matemáticas, física, química y biología y analiza el agua y el suelo locales. Distingue entre diseñar sistemas agrícolas y el cultivo práctico diario.',
        AppLang.fr:
            'Consolidez maths, physique, chimie et biologie en lien avec l’eau et les sols. Distinguez l’ingénierie des systèmes agricoles du travail quotidien de culture.',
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
            'Addresses energy conversion, thermal and fluid transport, renewable power technologies, storage, and energy efficiency across buildings and systems.',
        AppLang.ar:
            'يعالج تحولات الطاقة، انتقال الحرارة والموائع، تقنيات الطاقة المتجددة، التخزين، وكفاءة الطاقة في المباني والمنظومات.',
        AppLang.es:
            'Aborda conversión energética, transferencia térmica y de fluidos, renovables, almacenamiento y eficiencia energética.',
        AppLang.fr:
            'Traite de la conversion énergétique, de la thermique et des fluides, des renouvelables, du stockage et de l’efficacité.',
      },
      skills: {
        AppLang.en: ['Thermodynamics & Energy Analysis', 'Renewable & Efficiency Systems', 'Quantitative Problem Solving'],
        AppLang.ar: ['الديناميكا الحرارية وتحليل الطاقة', 'أنظمة الطاقة المتجددة والكفاءة', 'حل المسائل الكمية'],
        AppLang.es: ['Termodinámica y Análisis Energético', 'Renovables y Eficiencia', 'Resolución Cuantitativa'],
        AppLang.fr: ['Thermodynamique & Analyse Énergétique', 'Renouvelables & Efficacité', 'Résolution Quantitative'],
      },
      careers: {
        AppLang.en: ['Renewable Energy Engineer', 'Energy Efficiency / Systems Engineer', 'Energy & Sustainability Analyst'],
        AppLang.ar: ['مهندس طاقة متجددة', 'مهندس كفاءة وأنظمة طاقة', 'محلل طاقة واستدامة'],
        AppLang.es: ['Ingeniero de Energías Renovables', 'Ingeniero de Eficiencia Energética', 'Analista de Energía y Sostenibilidad'],
        AppLang.fr: ['Ingénieur Énergies Renouvelables', 'Ingénieur Efficacité Énergétique', 'Analyste Énergie & Durabilité'],
      },
      courses: {
        AppLang.en: [
          'Engineering Thermodynamics',
          'Fluid Mechanics & Heat Transfer',
          'Solar & Wind Energy Engineering',
          'Energy Storage & Grid Integration',
          'Building Energy Performance',
          'Life-Cycle & Environmental Assessment',
        ],
        AppLang.ar: [
          'الديناميكا الحرارية الهندسية',
          'ميكانيكا الموائع وانتقال الحرارة',
          'هندسة الطاقة الشمسية والرياح',
          'تخزين الطاقة والربط بالشبكات',
          'الأداء وكفاءة الطاقة في المباني',
          'تحليل دورة الحياة والأثر البيئي',
        ],
        AppLang.es: [
          'Termodinámica de Ingeniería',
          'Mecánica de Fluidos y Transferencia de Calor',
          'Ingeniería Solar y Eólica',
          'Almacenamiento Energético y Redes',
          'Eficiencia Energética en Edificación',
          'Análisis Ambiental y Ciclo de Vida',
        ],
        AppLang.fr: [
          'Thermodynamique de l’Ingénieur',
          'Mécanique des Fluides & Transferts Thermiques',
          'Génie Solaire & Éolien',
          'Stockage d’Énergie & Réseaux',
          'Performance Énergétique du Bâti',
          'Analyse Environnementale & Cycle de Vie',
        ],
      },
      advice: {
        AppLang.en:
            'Build strong foundations in calculus, physics, and conservation laws, and evaluate energy technologies through both technical performance and real environmental/economic context.',
        AppLang.ar:
            'قوِّ أساسك في الرياضيات والفيزياء وقوانين حفظ الطاقة، وقيّم تقنيات الطاقة من زاوية الأداء الفني والواقع البيئي والاقتصادي معاً.',
        AppLang.es:
            'Refuerza cálculo, física y leyes de conservación, evaluando las tecnologías energéticas tanto en lo técnico como en lo ambiental y económico.',
        AppLang.fr:
            'Renforcez calcul, physique et lois de conservation en évaluant les solutions énergétiques sous l’angle technique, environnemental et économique.',
      },
      icon: Icons.engineering,
    ),
    CareerTrack(
      categoryKey: 'business',
      title: {
        AppLang.en: 'Business Administration',
        AppLang.ar: 'إدارة الأعمال',
        AppLang.es: 'Administración de Empresas',
        AppLang.fr: 'Administration des Affaires',
      },
      category: {
        AppLang.en: 'Business, Finance & Accounting',
        AppLang.ar: 'الأعمال، التمويل والمحاسبة',
        AppLang.es: 'Negocios, Finanzas y Contabilidad',
        AppLang.fr: 'Gestion, Finance & Comptabilité',
      },
      trackType: {
        AppLang.en: 'University Major',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.en:
            'Examines how organizations are structured, led, and operated across strategy, operations, human behavior, markets, and resource allocation to achieve sustainable performance.',
        AppLang.ar:
            'يدرس كيفية هيكلة المؤسسات وقيادتها وتشغيلها عبر الاستراتيجية، العمليات، السلوك التنظيمي، الأسواق، وتخصيص الموارد لتحقيق أداء مستدام.',
        AppLang.es:
            'Analiza cómo se estructuran, dirigen y gestionan las organizaciones en estrategia, operaciones, personas y recursos para lograr un desempeño sostenible.',
        AppLang.fr:
            'Analyse la structuration, le pilotage et l’exploitation des organisations à travers la stratégie, les opérations, l’humain et les ressources.',
      },
      skills: {
        AppLang.en: ['Strategic & Operational Judgment', 'Organizational & Team Leadership', 'Decision & Resource Analysis'],
        AppLang.ar: ['التقدير الاستراتيجي والتشغيلي', 'قيادة الفرق وتنظيم العمل', 'تحليل القرارات وتخصيص الموارد'],
        AppLang.es: ['Criterio Estratégico y Operativo', 'Liderazgo y Gestión de Equipos', 'Análisis de Decisiones'],
        AppLang.fr: ['Cadrage Stratégique & Opérationnel', 'Animation d’Équipe & Gestion', 'Analyse Décisionnelle'],
      },
      careers: {
        AppLang.en: ['Operations / Business Manager', 'Strategy / Project Coordinator', 'Business Development / Venture Manager'],
        AppLang.ar: ['مدير أو منسق عمليات وأعمال', 'منسق استراتيجية أو مشاريع', 'مختص تطوير أعمال أو إدارة مشاريع'],
        AppLang.es: ['Gestor de Operaciones / Negocio', 'Coordinador de Estrategia o Proyectos', 'Desarrollo de Negocio'],
        AppLang.fr: ['Responsable Opérations / Gestion', 'Coordinateur Stratégie ou Projets', 'Développement d’Activité'],
      },
      courses: {
        AppLang.en: [
          'Foundations of Management & Strategy',
          'Organizational Behavior & Leadership',
          'Operations & Supply Chain Management',
          'Microeconomics & Managerial Economics',
          'Accounting & Corporate Finance Basics',
          'Business Ethics & Decision Analysis',
        ],
        AppLang.ar: [
          'أسس الإدارة والتخطيط الاستراتيجي',
          'السلوك التنظيمي والقيادة المؤسسية',
          'إدارة العمليات وسلاسل الإمداد',
          'الاقتصاد الجزئي والاقتصاد الإداري',
          'أساسيات المحاسبة والتمويل المؤسسي',
          'أخلاقيات الأعمال وتحليل القرارات',
        ],
        AppLang.es: [
          'Fundamentos de Gestión y Estrategia',
          'Comportamiento Organizacional y Liderazgo',
          'Gestión de Operaciones y Cadena de Suministro',
          'Microeconomía y Economía de la Empresa',
          'Contabilidad y Finanzas Básicas',
          'Ética Empresarial y Toma de Decisiones',
        ],
        AppLang.fr: [
          'Fondamentaux de Gestion & Stratégie',
          'Comportement Organisationnel & Leadership',
          'Gestion des Opérations & Supply Chain',
          'Microéconomie & Économie de l’Entreprise',
          'Bases de Comptabilité & Finance',
          'Éthique des Affaires & Décision',
        ],
      },
      advice: {
        AppLang.en:
            'Develop both quantitative literacy (numbers, costs, incentives) and clear written/oral communication. Studying real case studies and running small-scale projects helps you see how decisions trade off across departments.',
        AppLang.ar:
            'اجمع بين فهم الأرقام والتكاليف والحوافز وبين وضوح الكتابة والحوار. ودراسة الحالات الواقعية وإدارة مشاريع صغيرة تساعدك على رؤية كيف تؤثر القرارات في مختلف جوانب المؤسسة.',
        AppLang.es:
            'Combina rigor con los números y claridad de comunicación. Analizar casos reales y gestionar proyectos pequeños muestra cómo interactúan las áreas.',
        AppLang.fr:
            'Alliez rigueur chiffrée et clarté d’expression. L’étude de cas et la conduite de petits projets éclairent les arbitrages de gestion.',
      },
      icon: Icons.business_center,
    ),
    CareerTrack(
      categoryKey: 'business',
      title: {
        AppLang.en: 'Accounting',
        AppLang.ar: 'المحاسبة',
        AppLang.es: 'Contabilidad',
        AppLang.fr: 'Comptabilité',
      },
      category: {
        AppLang.en: 'Business, Finance & Accounting',
        AppLang.ar: 'الأعمال، التمويل والمحاسبة',
        AppLang.es: 'Negocios, Finanzas y Contabilidad',
        AppLang.fr: 'Gestion, Finance & Comptabilité',
      },
      trackType: {
        AppLang.en: 'University Major',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.en:
            'Focuses on measuring, recording, verifying, and reporting financial and managerial information according to accounting standards, auditing principles, and tax and governance rules.',
        AppLang.ar:
            'يركّز على قياس وتسجيل وتدقيق وعرض المعلومات المالية والإدارية وفق المعايير المحاسبية، وأصول المراجعة، وقواعد الضرائب والحوكمة المؤسسية.',
        AppLang.es:
            'Se centra en medir, registrar, verificar e informar datos financieros y de gestión conforme a normas contables, auditoría y regulación.',
        AppLang.fr:
            'Porte sur la mesure, l’enregistrement, le contrôle et la présentation de l’information financière selon les normes comptables, l’audit et la réglementation.',
      },
      skills: {
        AppLang.en: ['Financial Statement & Ledger Accuracy', 'Audit, Standards & Tax Literacy', 'Cost & Internal Control Analysis'],
        AppLang.ar: ['دقة القوائم المالية والسجلات', 'فهم المعايير والمراجعة والضرائب', 'تحليل التكاليف والرقابة الداخلية'],
        AppLang.es: ['Precisión Contable y Estados Financieros', 'Normativa, Auditoría y Fiscalidad', 'Costos y Control Interno'],
        AppLang.fr: ['Rigueur Comptable & États Financiers', 'Normes, Audit & Fiscalité', 'Coûts & Contrôle Interne'],
      },
      careers: {
        AppLang.en: ['Financial / Cost Accountant', 'Internal / External Auditor', 'Tax / Financial Reporting Specialist'],
        AppLang.ar: ['محاسب مالي أو محاسب تكاليف', 'مدقق أو مراجع حسابات', 'أخصائي ضرائب أو تقارير مالية'],
        AppLang.es: ['Contador Financiero / de Costos', 'Auditor Interno o Externo', 'Especialista Fiscal o de Reporte'],
        AppLang.fr: ['Comptable Financier / Analytique', 'Auditeur Interne ou Externe', 'Spécialiste Fiscalité / Reporting'],
      },
      courses: {
        AppLang.en: [
          'Financial Accounting & Reporting',
          'Managerial & Cost Accounting',
          'Intermediate & Advanced Accounting',
          'Auditing & Assurance Principles',
          'Taxation & Regulatory Compliance',
          'Accounting Information Systems & Controls',
        ],
        AppLang.ar: [
          'المحاسبة المالية والتقارير المالية',
          'محاسبة التكاليف والمحاسبة الإدارية',
          'المحاسبة المتوسطة والمتقدمة',
          'أصول المراجعة والتدقيق',
          'الضرائب والالتزام التنظيمي',
          'نظم المعلومات المحاسبية والرقابة',
        ],
        AppLang.es: [
          'Contabilidad Financiera e Informes',
          'Contabilidad de Costos y de Gestión',
          'Contabilidad Intermedia y Avanzada',
          'Auditoría y Aseguramiento',
          'Fiscalidad y Cumplimiento Normativo',
          'Sistemas de Información Contable',
        ],
        AppLang.fr: [
          'Comptabilité Financière & Reporting',
          'Comptabilité de Gestion & Coûts',
          'Comptabilité Approfondie',
          'Audit & Contrôle des Comptes',
          'Fiscalité & Conformité Réglementaire',
          'Systèmes d’Information Comptable',
        ],
      },
      advice: {
        AppLang.en:
            'Understand the logic behind accounting rules rather than treating entries as mechanical memorization—knowing why an asset, liability, revenue, or cost is recognized builds lasting mastery. Accuracy, integrity, and patience with reconciliation are essential.',
        AppLang.ar:
            'افهم المنطق وراء القواعد المحاسبية ولا تكتفِ بالحفظ الآلي للقيود؛ فمعرفة سبب إثبات الأصل أو الالتزام أو الإيراد أو المصروف تبني فهماً راسخاً. والدقة والنزاهة والصبر في المطابقة من أهم سمات المحاسب.',
        AppLang.es:
            'Comprende la lógica detrás de cada norma contable en lugar de memorizar asientos de forma mecánica. La precisión, la integridad y el orden son clave.',
        AppLang.fr:
            'Comprenez la logique des normes plutôt que de mémoriser des écritures mécaniquement. Rigueur, probité et méthode sont indispensables.',
      },
      icon: Icons.calculate,
    ),
    CareerTrack(
      categoryKey: 'business',
      title: {
        AppLang.en: 'Finance',
        AppLang.ar: 'التمويل',
        AppLang.es: 'Finanzas',
        AppLang.fr: 'Finance',
      },
      category: {
        AppLang.en: 'Business, Finance & Accounting',
        AppLang.ar: 'الأعمال، التمويل والمحاسبة',
        AppLang.es: 'Negocios, Finanzas y Contabilidad',
        AppLang.fr: 'Gestion, Finance & Comptabilité',
      },
      trackType: {
        AppLang.en: 'University Major',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.en:
            'Studies how individuals, firms, and institutions allocate capital over time, evaluate risk and return, price assets and projects, and manage funding and financial markets.',
        AppLang.ar:
            'يدرس كيفية تخصيص رأس المال عبر الزمن لدى الأفراد والشركات والمؤسسات، وتقييم العائد والمخاطر، وتقويم الأصول والمشاريع، وإدارة التمويل والأسواق المالية.',
        AppLang.es:
            'Estudia cómo se asigna el capital en el tiempo, se evalúan riesgo y rentabilidad, se valoran activos y proyectos y funcionan los mercados financieros.',
        AppLang.fr:
            'Étudie l’allocation du capital dans le temps, l’arbitrage risque-rendement, l’évaluation d’actifs et de projets ainsi que les marchés financiers.',
      },
      skills: {
        AppLang.en: ['Valuation & Financial Modeling', 'Risk, Return & Capital Analysis', 'Quantitative & Economic Reasoning'],
        AppLang.ar: ['التقييم والنمذجة المالية', 'تحليل المخاطر والعائد ورأس المال', 'التفكير الكمي والاقتصادي'],
        AppLang.es: ['Valoración y Modelado Financiero', 'Análisis de Riesgo y Capital', 'Razonamiento Cuantitativo'],
        AppLang.fr: ['Évaluation & Modélisation Financière', 'Analyse du Risque & du Capital', 'Raisonnement Quantitatif'],
      },
      careers: {
        AppLang.en: ['Financial / Corporate Finance Analyst', 'Investment / Credit Risk Analyst', 'Treasury / Portfolio Associate'],
        AppLang.ar: ['محلل مالي أو تمويل مؤسسي', 'محلل استثمار أو ائتمان ومخاطر', 'مختص خزينة أو محافظ مالية'],
        AppLang.es: ['Analista Financiero / Corporativo', 'Analista de Inversiones o Riesgo', 'Especialista en Tesorería'],
        AppLang.fr: ['Analyste Financier / Corporate', 'Analyste Investissement ou Risques', 'Chargé de Trésorerie'],
      },
      courses: {
        AppLang.en: [
          'Corporate Finance & Capital Budgeting',
          'Investments & Asset Valuation',
          'Financial Markets & Institutions',
          'Financial Risk Management',
          'Financial Modeling & Quantitative Methods',
          'Microeconomics & Macroeconomics',
        ],
        AppLang.ar: [
          'التمويل المؤسسي وموازنة رأس المال',
          'الاستثمار وتقييم الأصول',
          'الأسواق والمؤسسات المالية',
          'إدارة المخاطر المالية',
          'النمذجة المالية والأساليب الكمية',
          'الاقتصاد الجزئي والكلي',
        ],
        AppLang.es: [
          'Finanzas Corporativas y Presupuesto de Capital',
          'Inversiones y Valoración de Activos',
          'Mercados e Instituciones Financieras',
          'Gestión del Riesgo Financiero',
          'Modelado Financiero y Métodos Cuantitativos',
          'Microeconomía y Macroeconomía',
        ],
        AppLang.fr: [
          'Finance d’Entreprise & Choix d’Investissement',
          'Investissements & Évaluation d’Actifs',
          'Marchés & Institutions Financières',
          'Gestion des Risques Financiers',
          'Modélisation Financière & Méthodes Quantitatives',
          'Microéconomie & Macroéconomie',
        ],
      },
      advice: {
        AppLang.en:
            'Build strong comfort with time value of money, probability, cash flows, and spreadsheets, and read financial statements carefully before looking at market narratives. Always weigh downside risk and liquidity alongside potential return.',
        AppLang.ar:
            'أتقن مفاهيم القيمة الزمنية للنقود والاحتمالات والتدفقات النقدية والجداول الحسابية، واقرأ القوائم المالية بتأنٍّ قبل الانسياق وراء التحليلات السريعة. ووازن دائماً بين المخاطر والسيولة وبين العائد المتوقع.',
        AppLang.es:
            'Domina valor temporal del dinero, probabilidad, flujos de caja y hojas de cálculo, y revisa los estados financieros con calma. Evalúa siempre el riesgo y la liquidez.',
        AppLang.fr:
            'Maîtrisez valeur temps de l’argent, probabilités, flux de trésorerie et tableurs, et lisez les états financiers avec recul en pesant toujours les risques.',
      },
      icon: Icons.trending_up,
    ),
    CareerTrack(
      categoryKey: 'business',
      title: {
        AppLang.en: 'Marketing',
        AppLang.ar: 'التسويق',
        AppLang.es: 'Marketing',
        AppLang.fr: 'Marketing',
      },
      category: {
        AppLang.en: 'Business, Finance & Accounting',
        AppLang.ar: 'الأعمال، التمويل والمحاسبة',
        AppLang.es: 'Negocios, Finanzas y Contabilidad',
        AppLang.fr: 'Gestion, Finance & Comptabilité',
      },
      trackType: {
        AppLang.en: 'University Major',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.en:
            'Studies how organizations understand customer needs and behavior, position offerings, design value propositions, communicate across channels, and evaluate market performance.',
        AppLang.ar:
            'يدرس كيف تفهم المؤسسات احتياجات العملاء وسلوكهم، وتحدّد تموضع منتجاتها أو خدماتها، وتصوغ القيمة المقدّمة، وتتواصل عبر القنوات، وتقيس الأداء في السوق.',
        AppLang.es:
            'Estudia cómo las organizaciones comprenden a los clientes, posicionan su oferta, comunican valor y evalúan su desempeño en el mercado.',
        AppLang.fr:
            'Étudie la compréhension des besoins clients, le positionnement de l’offre, la communication de valeur et l’évaluation des résultats commerciaux.',
      },
      skills: {
        AppLang.en: ['Consumer & Market Research', 'Brand Positioning & Messaging', 'Campaign & Funnel Analytics'],
        AppLang.ar: ['أبحاث المستهلك والسوق', 'تحديد التموضع وصياغة الرسائل', 'تحليل الحملات ومؤشرات الأداء'],
        AppLang.es: ['Investigación de Mercado y Cliente', 'Posicionamiento y Mensaje', 'Analítica de Campañas'],
        AppLang.fr: ['Études Client & Marché', 'Positionnement & Message', 'Analyse des Performances'],
      },
      careers: {
        AppLang.en: ['Marketing / Brand Specialist', 'Market Research / Growth Analyst', 'Digital / Communications Coordinator'],
        AppLang.ar: ['أخصائي تسويق أو علامة تجارية', 'محلل أبحاث سوق أو نمو', 'منسق تسويق رقمي أو اتصالات'],
        AppLang.es: ['Especialista en Marketing / Marca', 'Analista de Mercado o Crecimiento', 'Coordinador de Marketing Digital'],
        AppLang.fr: ['Spécialiste Marketing / Marque', 'Analyste Marché ou Croissance', 'Coordinateur Marketing Digital'],
      },
      courses: {
        AppLang.en: [
          'Principles of Marketing & Value Creation',
          'Consumer Behavior & Decision Making',
          'Market Research & Data Analysis',
          'Brand Strategy & Positioning',
          'Integrated & Digital Marketing Channels',
          'Marketing Analytics & Pricing Strategy',
        ],
        AppLang.ar: [
          'مبادئ التسويق وصناعة القيمة',
          'سلوك المستهلك واتخاذ القرار',
          'أبحاث السوق وتحليل البيانات',
          'استراتيجية العلامة التجارية والتموضع',
          'قنوات الاتصال والتسويق الرقمي',
          'تحليلات التسويق واستراتيجيات التسعير',
        ],
        AppLang.es: [
          'Principios de Marketing y Valor',
          'Comportamiento del Consumidor',
          'Investigación de Mercados y Datos',
          'Estrategia de Marca y Posicionamiento',
          'Canales de Comunicación y Marketing Digital',
          'Analítica de Marketing y Precios',
        ],
        AppLang.fr: [
          'Principes du Marketing & Valeur',
          'Comportement du Consommateur',
          'Études de Marché & Analyse',
          'Stratégie de Marque & Positionnement',
          'Canaux de Communication & Marketing Digital',
          'Analytique Marketing & Tarification',
        ],
      },
      advice: {
        AppLang.en:
            'Ground marketing in genuine customer needs and clear value rather than slogans alone. Practice listening to real buyers, testing messages carefully, and reading basic metrics alongside qualitative feedback.',
        AppLang.ar:
            'اجعل التسويق قائماً على فهم حاجة حقيقية لدى العميل وتقديم قيمة واضحة لا على الشعارات وحدها. تدرّب على الإنصات للعملاء الفعليين، واختبار الرسائل بهدوء، والجمع بين الأرقام والملاحظات النوعية.',
        AppLang.es:
            'Basa el marketing en necesidades reales y valor claro, no solo en eslóganes. Escucha a los clientes y combina métricas con observaciones cualitativas.',
        AppLang.fr:
            'Ancrez le marketing dans des besoins réels et une proposition claire plutôt que dans les slogans. Croisez données chiffrées et retours qualitatifs.',
      },
      icon: Icons.campaign,
    ),
    CareerTrack(
      categoryKey: 'law_policy',
      title: {
        AppLang.en: 'Law',
        AppLang.ar: 'القانون',
        AppLang.es: 'Derecho',
        AppLang.fr: 'Droit',
      },
      category: {
        AppLang.en: 'Law & Legal Studies',
        AppLang.ar: 'القانون والدراسات القانونية',
        AppLang.es: 'Derecho y Estudios Jurídicos',
        AppLang.fr: 'Droit & Études Juridiques',
      },
      trackType: {
        AppLang.en: 'University Degree',
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Cursus Universitaire',
      },
      summary: {
        AppLang.en:
            'Examines legal systems, statutes, rights, obligations, contracts, and judicial or administrative reasoning to understand how rules govern conduct, resolve disputes, and protect justice.',
        AppLang.ar:
            'يدرس الأنظمة القانونية، النصوص التشريعية، الحقوق والالتزامات، العقود، والتفكير القانوني لفهم كيفية تنظيم السلوك وحل المنازعات وحماية الحقوق.',
        AppLang.es:
            'Estudia ordenamientos jurídicos, normas, derechos, obligaciones, contratos y razonamiento legal para analizar cómo se regulan conductas y se resuelven conflictos.',
        AppLang.fr:
            'Étudie les systèmes juridiques, les textes, les droits, les obligations, les contrats et le raisonnement juridique dans l’organisation des rapports et des litiges.',
      },
      skills: {
        AppLang.en: ['Statutory & Case Analysis', 'Legal Writing & Argumentation', 'Structured Fact & Rule Reasoning'],
        AppLang.ar: ['تحليل النصوص والسوابق القانونية', 'الصياغة القانونية وبناء الحجج', 'الربط المنظم بين الوقائع والقاعدة'],
        AppLang.es: ['Análisis Normativo y Jurisprudencial', 'Redacción y Argumentación Jurídica', 'Razonamiento de Hechos y Normas'],
        AppLang.fr: ['Analyse des Textes & Jurisprudence', 'Rédaction & Argumentation Juridiques', 'Qualification des Faits'],
      },
      careers: {
        AppLang.en: ['Legal Advisor / Counsel', 'Contract / Compliance Specialist', 'Litigation / Legal Researcher (per local rules)'],
        AppLang.ar: ['مستشار قانوني', 'مختص عقود أو التزام قانوني', 'باحث قانوني أو محامٍ (وفق الضوابط المحلية)'],
        AppLang.es: ['Asesor Jurídico / Abogado', 'Especialista en Contratos o Cumplimiento', 'Investigador Jurídico (según normativa)'],
        AppLang.fr: ['Conseiller Juridique / Avocat', 'Spécialiste Contrats ou Conformité', 'Juriste / Chercheur (selon cadre)'],
      },
      courses: {
        AppLang.en: [
          'Introduction to Law & Legal Reasoning',
          'Constitutional & Administrative Law',
          'Civil Law, Contracts & Obligations',
          'Commercial & Corporate Law',
          'Criminal Law & Procedure',
          'Legal Research, Writing & Evidence',
        ],
        AppLang.ar: [
          'مقدمة في القانون والمنهجية القانونية',
          'القانون الدستوري والقانون الإداري',
          'القانون المدني والعقود والالتزامات',
          'القانون التجاري وقانون الشركات',
          'القانون الجزائي والإجراءات',
          'البحث القانوني والصياغة والإثبات',
        ],
        AppLang.es: [
          'Introducción al Derecho y Razonamiento Jurídico',
          'Derecho Constitucional y Administrativo',
          'Derecho Civil, Contratos y Obligaciones',
          'Derecho Mercantil y Sociedades',
          'Derecho Penal y Procesal',
          'Investigación Jurídica y Redacción',
        ],
        AppLang.fr: [
          'Introduction au Droit & Méthodologie',
          'Droit Constitutionnel & Administratif',
          'Droit Civil, Contrats & Obligations',
          'Droit Commercial & des Sociétés',
          'Droit Pénal & Procédure',
          'Recherche Juridique & Rédaction',
        ],
      },
      advice: {
        AppLang.en:
            'Cultivate careful reading of every word and condition in a text, and practice organizing arguments clearly and objectively. Note that legal systems and licensing to practice law or appear in court vary by country and require formal qualification.',
        AppLang.ar:
            'نمِّ عادة القراءة الدقيقة لكل لفظ وقيد داخل النص القانوني، وتدرّب على ترتيب الحجج بوضوح وموضوعية. وتذكّر أن الأنظمة القانونية وقواعد القيد أو المرافعة تختلف من بلد إلى آخر وتخضع لضوابط رسمية.',
        AppLang.es:
            'Cultiva la lectura minuciosa de cada término y condición, y redacta argumentos claros y objetivos. Ten en cuenta que los marcos legales y de colegiación varían según el país.',
        AppLang.fr:
            'Cultivez la lecture attentive de chaque notion et condition, et structurez vos arguments avec rigueur. Gardez à l’esprit que le cadre juridique et professionnel varie selon les pays.',
      },
      icon: Icons.gavel,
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
        AppLang.en: 'University / Digital Design Major',
        AppLang.ar: 'تخصص تصميم رقمي وإعلامي',
        AppLang.es: 'Grado / Ruta de Diseño Digital',
        AppLang.fr: 'Filière Design Numérique & Médias',
      },
      summary: {
        AppLang.en:
            'Focuses on human-computer interaction, information architecture, visual hierarchy, interactive prototyping, and digital media communication to make interfaces usable, accessible, and clear.',
        AppLang.ar:
            'يركّز على التفاعل بين الإنسان والحاسوب، هيكلة المعلومات، التسلسل البصري، النماذج التفاعلية، والإعلام الرقمي لجعل الواجهات واضحة وميسّرة وسهلة الاستخدام.',
        AppLang.es:
            'Se centra en interacción persona-computadora, arquitectura de información, jerarquía visual, prototipado y medios digitales para lograr claridad y usabilidad.',
        AppLang.fr:
            'Porte sur l’interaction humain-machine, l’architecture de l’information, la hiérarchie visuelle, le prototypage et les médias numériques.',
      },
      skills: {
        AppLang.en: ['Usability & Information Structure', 'Visual Hierarchy & Typography', 'Interactive Prototyping & Testing'],
        AppLang.ar: ['سهولة الاستخدام وهيكلة المعلومات', 'التسلسل البصري والخطوط', 'النماذج التفاعلية واختبار الفهم'],
        AppLang.es: ['Usabilidad y Estructura', 'Jerarquía Visual y Tipografía', 'Prototipado y Validación'],
        AppLang.fr: ['Ergonomie & Structure', 'Hiérarchie Visuelle & Typo', 'Prototypage & Test'],
      },
      careers: {
        AppLang.en: ['UX / UI Designer', 'Digital Product Designer', 'Visual / Digital Media Specialist'],
        AppLang.ar: ['مصمم تجربة وواجهة مستخدم (UX/UI)', 'مصمم منتجات رقمية', 'مختص تصميم ومحتوى إعلامي رقمي'],
        AppLang.es: ['Diseñador UX / UI', 'Diseñador de Producto Digital', 'Especialista en Medios Digitales'],
        AppLang.fr: ['Designer UX / UI', 'Designer Produit Numérique', 'Spécialiste Médias Numériques'],
      },
      courses: {
        AppLang.en: [
          'Human-Computer Interaction & Usability',
          'Information Architecture & User Flows',
          'Visual Design, Typography & Color',
          'Wireframing, Prototyping & Design Systems',
          'Digital Media & Visual Communication',
          'Accessibility & Responsive Design',
        ],
        AppLang.ar: [
          'التفاعل بين الإنسان والحاسوب وسهولة الاستخدام',
          'هيكلة المعلومات ومسارات المستخدم',
          'التصميم البصري والخطوط والألوان',
          'المخططات الأولية والنماذج وأنظمة التصميم',
          'الإعلام الرقمي والاتصال البصري',
          'إتاحة الوصول والتصميم المتجاوب',
        ],
        AppLang.es: [
          'Interacción Persona-Computadora y Usabilidad',
          'Arquitectura de Información y Flujos',
          'Diseño Visual, Tipografía y Color',
          'Wireframes, Prototipado y Sistemas de Diseño',
          'Medios Digitales y Comunicación Visual',
          'Accesibilidad y Diseño Adaptable',
        ],
        AppLang.fr: [
          'Interaction Humain-Machine & Ergonomie',
          'Architecture de l’Information & Parcours',
          'Design Visuel, Typographie & Couleur',
          'Wireframes, Prototypage & Design Systems',
          'Médias Numériques & Communication Visuelle',
          'Accessibilité & Design Adaptatif',
        ],
      },
      advice: {
        AppLang.en:
            'Evaluate design choices by how clearly people understand and complete tasks, not by visual complexity alone. Document why each layout or interaction decision was made, and test early prototypes with real users.',
        AppLang.ar:
            'قيّم قرارات التصميم بمدى وضوح المهمة وسهولة إتمامها لدى المستخدم لا بكثافة العناصر البصرية وحدها. ووثّق سبب اختيار كل تخطيط أو تفاعل، واختبر النماذج الأولية مع مستخدمين فعليين.',
        AppLang.es:
            'Evalúa tus decisiones por la claridad y facilidad de uso, no solo por lo decorativo. Explica el porqué de cada solución y prueba prototipos con usuarios.',
        AppLang.fr:
            'Évaluez vos choix par la clarté d’usage plutôt que par le seul effet visuel. Justifiez vos décisions et testez vos prototypes auprès d’utilisateurs.',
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
            'Investigates language structure, literary traditions, close text analysis, and translation across languages, examining how meaning, style, and cultural context shape communication.',
        AppLang.ar:
            'يبحث في بنية اللغة، التقاليد الأدبية، التحليل الدقيق للنصوص، والترجمة بين اللغات؛ لفهم كيف يشكّل المعنى والأسلوب والسياق الثقافي عملية التواصل.',
        AppLang.es:
            'Investiga la estructura de la lengua, tradiciones literarias, análisis de textos y traducción, examinando cómo sentido, estilo y contexto moldean el lenguaje.',
        AppLang.fr:
            'Étudie la structure des langues, les traditions littéraires, l’analyse des textes et la traduction en examinant le rôle du sens, du style et du contexte.',
      },
      skills: {
        AppLang.en: ['Close Reading & Textual Analysis', 'Precision in Writing & Translation', 'Linguistic & Cultural Awareness'],
        AppLang.ar: ['القراءة التحليلية وفحص النصوص', 'الدقة في الكتابة والترجمة', 'الوعي اللغوي والثقافي'],
        AppLang.es: ['Lectura Atenta y Análisis Textual', 'Precisión al Redactar y Traducir', 'Criterio Lingüístico y Cultural'],
        AppLang.fr: ['Lecture Attentive & Analyse de Texte', 'Précision d’Écriture & Traduction', 'Repères Linguistiques & Culturels'],
      },
      careers: {
        AppLang.en: ['Translator / Localization Specialist', 'Editor / Language Specialist', 'Writer / Cultural & Educational Content Specialist'],
        AppLang.ar: ['مترجم أو مختص تعريب', 'محرر أو مدقق لغوي', 'كاتب أو مختص محتوى ثقافي وتعليمي'],
        AppLang.es: ['Traductor / Especialista en Localización', 'Editor / Corrector Lingüístico', 'Redactor y Especialista en Contenidos'],
        AppLang.fr: ['Traducteur / Spécialiste Localisation', 'Éditeur / Réviseur Linguistique', 'Rédacteur / Chargé de Contenus'],
      },
      courses: {
        AppLang.en: [
          'Grammar, Syntax & Semantics',
          'Literary History & Textual Analysis',
          'Literary Criticism & Rhetoric',
          'Theory & Practice of Translation',
          'Academic & Stylistic Writing',
          'Language in Cultural Context',
        ],
        AppLang.ar: [
          'النحو والصرف والدلالة اللغوية',
          'تاريخ الأدب وتحليل النصوص',
          'النقد الأدبي والبلاغة والأسلوب',
          'نظريات وممارسات الترجمة',
          'الكتابة الأكاديمية والتحرير الأسلوبي',
          'اللغة في سياقها الثقافي',
        ],
        AppLang.es: [
          'Gramática, Sintaxis y Semántica',
          'Historia Literaria y Análisis de Textos',
          'Crítica Literaria y Retórica',
          'Teoría y Práctica de la Traducción',
          'Escritura Académica y Estilística',
          'Lengua y Contexto Cultural',
        ],
        AppLang.fr: [
          'Grammaire, Syntaxe & Sémantique',
          'Histoire Littéraire & Analyse de Textes',
          'Critique Littéraire & Rhétorique',
          'Théorie & Pratique de la Traduction',
          'Écriture Académique & Stylistique',
          'Langue & Contexte Culturel',
        ],
      },
      advice: {
        AppLang.en:
            'Read carefully across different periods and genres, and pay equal attention to your native language and any second language—clear rendering requires command of both. Revise your own drafts critically and note subtle shifts in tone.',
        AppLang.ar:
            'اقرأ بتأنٍّ في نصوص متنوعة، واهتم بلغتك الأم بقدر اهتمامك باللغة الأخرى؛ فدقة النقل والكتابة تعتمد على إتقان كليهما. راجع مسوداتك بانتظام ولاحظ الفروق الدقيقة في النبرة والدلالة.',
        AppLang.es:
            'Lee con atención distintos géneros y cuida tanto tu lengua materna como el otro idioma. Revisa tus textos con rigor y observa los matices de tono.',
        AppLang.fr:
            'Lisez attentivement des textes variés en soignant autant votre langue maternelle que l’autre langue. Relisez vos brouillons et repérez les nuances de registre.',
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
            'Investigates perception, cognition, emotion, human development, social behavior, and research methods through empirical evidence and ethical practice.',
        AppLang.ar:
            'يبحث في الإدراك، المعرفة، الانفعال، النمو الإنساني، السلوك الاجتماعي، ومناهج البحث بالاعتماد على الأدلة التجريبية والممارسة الأخلاقية.',
        AppLang.es:
            'Investiga percepción, cognición, emoción, desarrollo humano, conducta social y métodos de investigación con evidencia empírica y ética.',
        AppLang.fr:
            'Étudie perception, cognition, émotion, développement, comportements sociaux et méthodes de recherche selon une démarche empirique et éthique.',
      },
      skills: {
        AppLang.en: ['Empirical & Statistical Reasoning', 'Empathetic & Objective Listening', 'Ethical & Methodological Care'],
        AppLang.ar: ['التفكير التجريبي والإحصائي', 'الإنصات المتعاطف والموضوعي', 'الدقة المنهجية والالتزام الأخلاقي'],
        AppLang.es: ['Razonamiento Empírico y Estadístico', 'Escucha Empática y Objetiva', 'Rigor Ético y Metodológico'],
        AppLang.fr: ['Raisonnement Empirique & Statistique', 'Écoute Empathique & Objective', 'Rigueur Éthique & Méthodologique'],
      },
      careers: {
        AppLang.en: ['Behavioral / Educational Researcher', 'HR / Learning Specialist', 'Counseling / Clinical Path (with licensure)'],
        AppLang.ar: ['باحث سلوكي أو تربوي', 'أخصائي موارد بشرية أو تطوير', 'مسار إرشادي أو عيادي (بعد التراخيص)'],
        AppLang.es: ['Investigador Conductual / Educativo', 'Especialista en RR. HH. / Aprendizaje', 'Ámbito Clínico / Orientación (con habilitación)'],
        AppLang.fr: ['Chercheur en Psychologie / Éducation', 'Spécialiste RH / Accompagnement', 'Exercice Clinique / Conseil (selon cadre)'],
      },
      courses: {
        AppLang.en: [
          'General & Cognitive Psychology',
          'Human Development Across the Lifespan',
          'Social Psychology & Group Dynamics',
          'Research Design & Behavioral Statistics',
          'Biological Foundations of Behavior',
          'Ethics & Principles of Assessment',
        ],
        AppLang.ar: [
          'علم النفس العام والمعرفي',
          'نمو الإنسان عبر المراحل العمرية',
          'علم النفس الاجتماعي وديناميات الجماعة',
          'تصميم البحوث والإحصاء السلوكي',
          'الأسس الحيوية للسلوك',
          'الأخلاقيات ومبادئ القياس النفسي',
        ],
        AppLang.es: [
          'Psicología General y Cognitiva',
          'Desarrollo Humano',
          'Psicología Social',
          'Métodos de Investigación y Estadística',
          'Bases Biológicas de la Conducta',
          'Ética y Fundamentos de Evaluación',
        ],
        AppLang.fr: [
          'Psychologie Générale & Cognitive',
          'Développement Humain',
          'Psychologie Sociale',
          'Méthodes de Recherche & Statistiques',
          'Bases Biologiques du Comportement',
          'Éthique & Principes d’Évaluation',
        ],
      },
      advice: {
        AppLang.en:
            'Approach psychological questions with empirical evidence and humility rather than casual labels or self-diagnosis. Note that clinical or therapeutic practice requires formal graduate study and official licensing.',
        AppLang.ar:
            'تعامل مع قضايا علم النفس بالأدلة والمنهجية والتواضع العلمي بعيداً عن التسميات الجاهزة أو التشخيص الذاتي. وتذكّر أن الممارسة الإرشادية أو العلاجية تتطلب تأهيلاً أكاديمياً متقدماً وترخيصاً رسمياً.',
        AppLang.es:
            'Aborda la psicología con evidencia y prudencia, evitando etiquetas o autodiagnósticos. Recuerda que la práctica clínica requiere formación avanzada y habilitación.',
        AppLang.fr:
            'Abordez la psychologie avec méthode et mesure, sans étiquettes hâtives. L’exercice clinique suppose un cursus supérieur et un cadre officiel.',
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
            'Examines how social institutions, family and community structures, cultural norms, and economic or technological shifts shape collective life and social change.',
        AppLang.ar:
            'يدرس كيف تشكّل المؤسسات الاجتماعية، والبنى الأسرية والمجتمعية، والأعراف الثقافية، والتحولات الاقتصادية أو التقنية حياة الجماعات والتغير الاجتماعي.',
        AppLang.es:
            'Analiza cómo instituciones sociales, familias, comunidades, normas culturales y cambios históricos configuran la vida colectiva y el cambio social.',
        AppLang.fr:
            'Analyse comment institutions, structures familiales et sociales, normes culturelles et mutations façonnent la vie collective et le changement social.',
      },
      skills: {
        AppLang.en: ['Institutional & Social Analysis', 'Qualitative & Survey Methods', 'Evidence-Based Writing'],
        AppLang.ar: ['تحليل المؤسسات والظواهر الاجتماعية', 'مناهج البحث النوعي والمسحي', 'الكتابة المبنية على الأدلة'],
        AppLang.es: ['Análisis Social e Institucional', 'Métodos Cualitativos y Encuestas', 'Redacción Basada en Evidencia'],
        AppLang.fr: ['Analyse Sociale & Institutionnelle', 'Enquêtes Qualitatives & Quantitatives', 'Rédaction Argumentée'],
      },
      careers: {
        AppLang.en: ['Social / Policy Researcher', 'Community / Program Specialist', 'Nonprofit / Social Impact Analyst'],
        AppLang.ar: ['باحث اجتماعي أو سياسات', 'أخصائي برامج أو مبادرات مجتمعية', 'محلل أثر اجتماعي وتنموي'],
        AppLang.es: ['Investigador Social / de Políticas', 'Especialista Comunitario o de Programas', 'Analista de Impacto Social'],
        AppLang.fr: ['Chercheur en Sciences Sociales', 'Chargé de Programmes Sociaux', 'Analyste d’Impact Social'],
      },
      courses: {
        AppLang.en: [
          'Classical & Contemporary Sociological Theory',
          'Qualitative & Quantitative Social Research',
          'Family, Community & Social Institutions',
          'Culture, Inequality & Social Change',
          'Urban, Work & Media Sociology',
          'Social Policy & Program Evaluation',
        ],
        AppLang.ar: [
          'النظرية الاجتماعية الكلاسيكية والمعاصرة',
          'مناهج البحث الاجتماعي النوعي والكمي',
          'الأسرة والمجتمع والمؤسسات الاجتماعية',
          'الثقافة والتفاوت الاجتماعي والتغير',
          'علم الاجتماع الحضري والعمل والإعلام',
          'السياسات الاجتماعية وتقييم البرامج',
        ],
        AppLang.es: [
          'Teoría Sociológica',
          'Investigación Social Cualitativa y Cuantitativa',
          'Familia, Comunidad e Instituciones',
          'Cultura, Desigualdad y Cambio Social',
          'Sociología Urbana, del Trabajo y Medios',
          'Política Social y Evaluación',
        ],
        AppLang.fr: [
          'Théories Sociologiques',
          'Enquêtes Sociales Qualitatives & Quantitatives',
          'Famille, Communauté & Institutions',
          'Culture, Inégalités & Changement Social',
          'Sociologie Urbaine, du Travail & Médias',
          'Politique Sociale & Évaluation',
        ],
      },
      advice: {
        AppLang.en:
            'Distinguish carefully between personal impressions and systematic evidence when studying social trends. Reading empirical studies and practicing clear, balanced writing builds strong analytical grounding.',
        AppLang.ar:
            'فرّق بدقة بين الانطباع الشخصي والمعطيات المنهجية عند دراسة الظواهر الاجتماعية. فقراءة الدراسات الميدانية والكتابة المتزنة الواضحة تبني أساساً تحليلياً متيناً.',
        AppLang.es:
            'Distingue entre opiniones personales y evidencia sistemática al estudiar temas sociales. Leer estudios y redactar con claridad fortalece tu análisis.',
        AppLang.fr:
            'Distinguez impressions personnelles et données méthodiques dans l’analyse sociale. La lecture d’études et la clarté d’écriture sont essentielles.',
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
            'Examines how people learn across developmental stages, how curricula and instructional methods are designed, and how teaching practices support understanding and equity in classrooms.',
        AppLang.ar:
            'يبحث في كيفية تعلّم الأفراد عبر المراحل النمائية، وكيفية تصميم المناهج وطرائق التدريس، وكيف تدعم الممارسات التعليمية الفهم والإنصاف في البيئة الصفية.',
        AppLang.es:
            'Estudia cómo aprenden las personas, cómo se diseñan currículos y métodos didácticos y cómo la enseñanza favorece la comprensión en el aula.',
        AppLang.fr:
            'Étudie les processus d’apprentissage, la conception des programmes et des méthodes pédagogiques ainsi que la conduite des apprentissages.',
      },
      skills: {
        AppLang.en: ['Pedagogical Clarity & Adaptability', 'Curriculum & Lesson Design', 'Assessment & Learner Support'],
        AppLang.ar: ['الوضوح التربوي والمرونة في الشرح', 'تصميم المناهج وإعداد الدروس', 'التقويم ودعم المتعلّمين'],
        AppLang.es: ['Claridad Pedagógica y Adaptación', 'Diseño Curricular y de Clases', 'Evaluación y Apoyo al Aprendizaje'],
        AppLang.fr: ['Clarté Pédagogique & Adaptation', 'Conception de Séances & Programmes', 'Évaluation & Accompagnement'],
      },
      careers: {
        AppLang.en: ['School / Subject Teacher', 'Curriculum / Learning Designer', 'Educational / Academic Support Specialist'],
        AppLang.ar: ['معلم مادة أو مرحلة دراسية', 'مصمم مناهج أو برامج تعليمية', 'أخصائي دعم تعليمي أو أكاديمي'],
        AppLang.es: ['Docente de Asignatura', 'Diseñador Curricular / Instruccional', 'Especialista en Apoyo Educativo'],
        AppLang.fr: ['Enseignant', 'Concepteur Pédagogique', 'Spécialiste Accompagnement Éducatif'],
      },
      courses: {
        AppLang.en: [
          'Educational Psychology & Learning Theories',
          'Instructional Methods & Classroom Practice',
          'Curriculum Development & Lesson Planning',
          'Educational Assessment & Feedback',
          'Inclusive Teaching & Learning Needs',
          'Supervised Teaching Practicum',
        ],
        AppLang.ar: [
          'علم النفس التربوي ونظريات التعلّم',
          'طرائق التدريس والممارسة الصفية',
          'تطوير المناهج وتخطيط الدروس',
          'التقويم التربوي والتغذية الراجعة',
          'التعليم الدامج واحتياجات المتعلّمين',
          'التدريب الميداني والتربية العملية',
        ],
        AppLang.es: [
          'Psicología Educativa y Teorías del Aprendizaje',
          'Didáctica y Práctica en el Aula',
          'Desarrollo Curricular y Planificación',
          'Evaluación Educativa y Retroalimentación',
          'Enseñanza Inclusiva',
          'Práctica Docente Supervisada',
        ],
        AppLang.fr: [
          'Psychologie de l’Éducation & Apprentissages',
          'Méthodes Pédagogiques & Pratique de Classe',
          'Conception de Programmes & Séances',
          'Évaluation & Retour Pédagogique',
          'Pédagogie Inclusive',
          'Stage Pratique Encadré',
        ],
      },
      advice: {
        AppLang.en:
            'Focus on diagnosing where a learner’s mental model needs a different example or explanation rather than repeating the same phrasing. Combine solid command of your subject with patience and check local teaching credentials.',
        AppLang.ar:
            'ركّز على تشخيص موضع الإشكال لدى المتعلّم وتقديم مثال أو زاوية شرح مختلفة بدلاً من تكرار العبارة نفسها. واجمع بين التمكّن من المادة والصبر، وتعرّف على متطلبات التأهيل التربوي المحلية.',
        AppLang.es:
            'Identifica dónde necesita el alumno otro ejemplo o enfoque en lugar de repetir lo mismo. Une dominio de la materia, paciencia y requisitos docentes.',
        AppLang.fr:
            'Repérez où l’élève a besoin d’un autre exemple ou angle d’explication plutôt que de répéter à l’identique. Alliez maîtrise disciplinaire, patience et cadre requis.',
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
            'Hands-on visual and craft work across drawing, painting, sculpture, ceramics, and handmade decorative objects, emphasizing direct observation, material behavior, and studio discipline.',
        AppLang.ar:
            'عمل فني وحرفي تطبيقي في الرسم، التلوين، النحت، الخزف، وتشكيل القطع اليدوية والزخرفية؛ يعتمد على الملاحظة المباشرة وفهم طبيعة الخامات وانضباط الورشة.',
        AppLang.es:
            'Práctica artística y artesanal en dibujo, pintura, escultura, cerámica y objetos decorativos, basada en la observación, el material y el trabajo de taller.',
        AppLang.fr:
            'Pratique artistique et artisanale en dessin, peinture, sculpture, céramique et objets façonnés, fondée sur l’observation, la matière et le travail d’atelier.',
      },
      skills: {
        AppLang.en: ['Observation, Form & Proportion', 'Color, Material & Tool Craft', 'Regular Studio Practice'],
        AppLang.ar: ['الملاحظة والشكل والنسب', 'إتقان اللون والخامة والأداة', 'الانتظام في العمل التطبيقي'],
        AppLang.es: ['Observación, Forma y Proporción', 'Color, Material y Oficio', 'Práctica Regular de Taller'],
        AppLang.fr: ['Observation, Forme & Proportions', 'Couleur, Matière & Geste', 'Pratique Régulière d’Atelier'],
      },
      careers: {
        AppLang.en: ['Visual Artist / Illustrator', 'Ceramicist / Sculptor / Crafter', 'Art & Craft Workshop Facilitator'],
        AppLang.ar: ['فنان تشكيلي أو رسام توضيحي', 'خزّاف أو نحّات أو حرفي أعمال فنية', 'ميسّر أو مدرب ورش فنية وحرفية'],
        AppLang.es: ['Artista Visual / Ilustrador', 'Ceramista / Escultor / Artesano', 'Facilitador de Talleres'],
        AppLang.fr: ['Artiste Plasticien / Illustrateur', 'Céramiste / Sculpteur / Artisan', 'Animateur d’Ateliers'],
      },
      courses: {
        AppLang.en: [
          'Observation Drawing, Value & Composition',
          'Color Theory & Painting Media',
          'Sculpture, Clay & Ceramics',
          'Applied & Decorative Crafts',
          'Material Care & Studio Safety',
          'Portfolio Assembly & Presentation',
        ],
        AppLang.ar: [
          'الرسم من الملاحظة والظل والنور والتكوين',
          'نظرية اللون وخامات التصوير',
          'النحت والطين والخزف',
          'الحرف والأشغال التطبيقية والزخرفية',
          'العناية بالخامات وسلامة الورشة',
          'تنظيم ملف الأعمال وعرضه',
        ],
        AppLang.es: [
          'Dibujo de Observación, Valor y Composición',
          'Teoría del Color y Pintura',
          'Escultura, Barro y Cerámica',
          'Artesanía y Oficios Aplicados',
          'Cuidado de Materiales y Seguridad',
          'Armado de Portafolio',
        ],
        AppLang.fr: [
          'Dessin d’Observation, Valeurs & Composition',
          'Théorie des Couleurs & Peinture',
          'Sculpture, Terre & Céramique',
          'Métiers d’Art & Créations Appliquées',
          'Entretien des Matières & Sécurité',
          'Constitution d’un Portfolio',
        ],
      },
      advice: {
        AppLang.en:
            'Build steady hands-on habits in drawing and material work rather than waiting for ideal inspiration. Observe how light, form, and textures behave in real life, and follow safety and ventilation practices for every medium.',
        AppLang.ar:
            'ابنِ عادة عمل تطبيقية منتظمة في الرسم وتشكيل الخامات دون انتظار لحظة الإلهام المثالية. راقب كيف يتصرف الضوء والشكل والملمس في الواقع، والتزم بقواعد السلامة والتهوية مع كل خامة.',
        AppLang.es:
            'Mantén una práctica constante de dibujo y taller sin esperar inspiración perfecta. Observa luz, forma y textura y cuida la seguridad de cada material.',
        AppLang.fr:
            'Gardez une pratique régulière de dessin et d’atelier sans attendre l’inspiration. Observez lumière, forme et matière et respectez la sécurité des produits.',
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
            'Hands-on trade training in woodworking/carpentry, electrical wiring and installations, plumbing systems, and practical maintenance focused on safe execution, accurate measurement, and fault diagnosis.',
        AppLang.ar:
            'تدريب عملي وحرفي في النجارة، التمديدات والتركيبات الكهربائية، أنظمة السباكة، والصيانة التطبيقية؛ يركّز على التنفيذ الآمن، ودقة القياس، وتشخيص الأعطال عملياً.',
        AppLang.es:
            'Formación práctica en carpintería, instalaciones eléctricas, fontanería y mantenimiento, centrada en seguridad, medición exacta y diagnóstico de fallos.',
        AppLang.fr:
            'Formation pratique en menuiserie, installations électriques, plomberie et entretien, axée sur la sécurité, la précision des mesures et le diagnostic.',
      },
      skills: {
        AppLang.en: ['Safety Compliance & PPE', 'Accurate Measuring & Layout', 'Practical Troubleshooting'],
        AppLang.ar: ['الالتزام بالسلامة والوقاية', 'دقة القياس والتخطيط المسبق', 'تشخيص الأعطال عملياً'],
        AppLang.es: ['Seguridad y Prevención', 'Medición y Trazado Exacto', 'Diagnóstico Práctico'],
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
          'Measuring, Drawings & Hand/Power Tools',
          'Woodworking, Joinery & Carpentry',
          'Electrical Wiring, Circuits & Protection',
          'Plumbing Pipes, Fittings & Drainage',
          'Routine Maintenance & Fault Repair',
        ],
        AppLang.ar: [
          'السلامة المهنية والوقاية من المخاطر',
          'القياس وقراءة المخططات واستخدام العدد',
          'أعمال الخشب والنجارة والوصلات',
          'التمديدات الكهربائية والدوائر ووسائل الحماية',
          'السباكة والمواسير والوصلات والتصريف',
          'الصيانة الدورية وإصلاح الأعطال',
        ],
        AppLang.es: [
          'Seguridad Laboral y Prevención',
          'Medición, Planos y Herramientas',
          'Carpintería y Uniones de Madera',
          'Instalaciones Eléctricas y Protección',
          'Fontanería, Tuberías y Desagües',
          'Mantenimiento y Reparación',
        ],
        AppLang.fr: [
          'Sécurité & Prévention des Risques',
          'Mesures, Plans & Outillage',
          'Menuiserie & Assemblages Bois',
          'Installations Électriques & Protection',
          'Plomberie, Canalisations & Évacuation',
          'Entretien & Réparation',
        ],
      },
      advice: {
        AppLang.en:
            'Always isolate power or water supplies before working, wear proper protective gear, and verify measurements before cutting or connecting. Learn through structured vocational training and qualified supervision rather than guessing on live circuits or pressurized lines.',
        AppLang.ar:
            'افصل مصدر الكهرباء أو المياه دائماً قبل العمل، والتزم بمعدات الحماية المناسبة، وتحقّق من القياسات قبل القص أو التركيب. وتدرّب عبر مسار مهني منظم وبإشراف مختصين بدلاً من التجربة العشوائية على دوائر أو خطوط نشطة.',
        AppLang.es:
            'Corta siempre corriente o agua antes de intervenir, usa protección y verifica medidas antes de cortar. Fórmate con práctica guiada y normas de seguridad.',
        AppLang.fr:
            'Coupez toujours courant ou eau avant intervention, portez les protections et vérifiez vos mesures. Formez-vous avec un encadrement qualifié en suivant les règles.',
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
            'Hands-on garment and textile craft involving body measurements, basic pattern drafting, fabric handling, stitching, alterations, and neat finishing.',
        AppLang.ar:
            'حرفة عملية في الملابس والمنسوجات تشمل أخذ المقاسات، رسم البترون الأساسي، التعامل مع الأقمشة، الخياطة، التعديلات، وإتقان التشطيب النهائي.',
        AppLang.es:
            'Oficio práctico en prendas y textiles que abarca toma de medidas, patronaje básico, manejo de telas, costura, arreglos y acabados.',
        AppLang.fr:
            'Savoir-faire pratique en confection et textile couvrant prise de mesures, patronage de base, tissus, couture, retouches et finitions.',
      },
      skills: {
        AppLang.en: ['Measurement & Pattern Accuracy', 'Fabric & Stitch Control', 'Neat Seam & Pressing Finish'],
        AppLang.ar: ['دقة المقاسات وفهم البترون', 'التحكم بالغرز ونوع القماش', 'إتقان الخياطة والكي والتشطيب'],
        AppLang.es: ['Precisión en Medidas y Patronaje', 'Control de Puntada y Tejido', 'Costura Limpia y Planchado'],
        AppLang.fr: ['Précision Mesures & Patronage', 'Maîtrise Point & Tissu', 'Couture Soignée & Repassage'],
      },
      careers: {
        AppLang.en: ['Tailor / Garment Maker', 'Alterations & Fitting Specialist', 'Pattern / Textile Crafter'],
        AppLang.ar: ['خياط أو منفذ ملابس', 'مختص تعديلات ومقاسات', 'مختص بترون أو حرف نسيجية'],
        AppLang.es: ['Sastre / Confeccionista', 'Especialista en Arreglos', 'Patronista / Artesano Textil'],
        AppLang.fr: ['Couturier / Confectionneur', 'Spécialiste Retouches', 'Modéliste / Artisan Textile'],
      },
      courses: {
        AppLang.en: [
          'Body Measurements & Basic Pattern Drafting',
          'Fabric Types, Grainline & Thread Choice',
          'Hand Sewing & Machine Operation',
          'Seams, Zippers, Collars & Hems',
          'Garment Alterations & Fitting',
          'Pressing, Finishing & Quality Inspection',
        ],
        AppLang.ar: [
          'أخذ المقاسات ورسم البترون الأساسي',
          'أنواع الأقمشة واتجاه النسيج واختيار الخيوط',
          'الخياطة اليدوية وتشغيل ماكينة الخياطة',
          'الدرزات والسحابات والياقات والحواف',
          'تعديلات الملابس وضبط المقاس',
          'الكي والتشطيب وفحص جودة التنفيذ',
        ],
        AppLang.es: [
          'Medidas y Patronaje Base',
          'Tejidos, Hilo y Elección de Agujas',
          'Costura a Mano y Manejo de Máquina',
          'Costuras, Cremalleras, Cuellos y Dobladillos',
          'Arreglos y Ajustes de Prendas',
          'Planchado, Acabado y Control de Calidad',
        ],
        AppLang.fr: [
          'Prise de Mesures & Patronage de Base',
          'Tissus, Droit Fil & Choix des Fils',
          'Couture Main & Réglage Machine',
          'Coutures, Fermetures, Cols & Ourlets',
          'Retouches & Ajustements',
          'Repassage, Finitions & Contrôle',
        ],
      },
      advice: {
        AppLang.en:
            'Practice straight seams, stitch tension, and seam allowances on cotton or linen scraps before cutting primary fabric. Careful pressing and patience at each step noticeably improve the final garment.',
        AppLang.ar:
            'تدرّبي على استقامة الغرز وشدّ الخيط وهوامش الخياطة على بقايا أقمشة مثل القطن أو الكتان قبل قص القماش الأساسي. والكي المتقن والصبر في كل خطوة يرفعان جودة القطعة بشكل واضح.',
        AppLang.es:
            'Practica costuras rectas, tensión y márgenes en retales de algodón o lino antes de cortar la tela principal. El planchado cuidadoso mejora mucho el resultado.',
        AppLang.fr:
            'Entraînez-vous aux coutures droites, à la tension et aux marges sur des chutes de coton ou lin avant de couper. Un repassage soigné améliore nettement le rendu.',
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
            'Hands-on cultivation and plant care covering soil preparation, sowing, transplanting, watering, sunlight and shade management, and seasonal crop observation in gardens, farms, or greenhouses.',
        AppLang.ar:
            'ممارسة عملية للزراعة ورعاية النبات تشمل تجهيز التربة، البذر، نقل الشتلات، الري، تنظيم الشمس والتظليل، ومتابعة المحاصيل الموسمية في الحدائق أو المزارع أو البيوت المحمية.',
        AppLang.es:
            'Cultivo práctico y cuidado vegetal que abarca preparación del suelo, siembra, trasplante, riego, luz y seguimiento de cultivos en huertos, fincas o invernaderos.',
        AppLang.fr:
            'Culture pratique et soin des végétaux incluant préparation du sol, semis, repiquage, arrosage, lumière et suivi des cultures en jardin, parcelle ou serre.',
      },
      skills: {
        AppLang.en: ['Soil, Moisture & Plant Observation', 'Watering & Light Balance', 'Patience & Seasonal Care'],
        AppLang.ar: ['ملاحظة التربة والرطوبة وحالة النبات', 'توازن الري والإضاءة والتظليل', 'الصبر ومتابعة الدورات الموسمية'],
        AppLang.es: ['Observación de Suelo, Humedad y Cultivo', 'Equilibrio de Riego y Luz', 'Paciencia y Seguimiento'],
        AppLang.fr: ['Observation Sol, Humidité & Plante', 'Équilibre Arrosage & Lumière', 'Patience & Suivi Saisonnier'],
      },
      careers: {
        AppLang.en: ['Crop / Greenhouse Grower', 'Garden & Nursery Caretaker', 'Small Farm / Urban Garden Operator'],
        AppLang.ar: ['مزارع أو منتج محاصيل', 'مشرف أو فني حدائق ومشاتل وبيوت محمية', 'مشغّل مزرعة صغيرة أو مشروع زراعي'],
        AppLang.es: ['Cultivador / Horticultor', 'Encargado de Vivero o Huerto', 'Operador de Pequeña Explotación'],
        AppLang.fr: ['Maraîcher / Cultivateur', 'Jardinier / Pépiniériste', 'Exploitant de Petite Ferme'],
      },
      courses: {
        AppLang.en: [
          'Soil Preparation, Drainage & Compost',
          'Seed Selection, Sowing & Transplanting',
          'Watering Schedules & Drip Basics',
          'Sunlight, Temperature & Shading Care',
          'Plant Health Monitoring & Pest Care',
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
          'Riego y Bases de Goteo',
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
            'Start with a small scale—such as pots, a small plot, or practical farm work—and record watering, sunlight, and plant growth. Check soil moisture before watering, as overwatering is a common beginner mistake.',
        AppLang.ar:
            'ابدئي بنطاق صغير—مثل أحواض أو رقعة زراعية محدودة أو ممارسة ميدانية—ودوّني مواعيد الري والتعرض للشمس ونمو النبات. وتحقّقي من رطوبة التربة قبل السقاية؛ فالإفراط في الري من أكثر الأخطاء شيوعاً في البداية.',
        AppLang.es:
            'Empieza a pequeña escala—en macetas, un huerto o práctica—y anota riego, luz y evolución. Revisa siempre la humedad del suelo antes de regar.',
        AppLang.fr:
            'Commencez à petite échelle—en bacs, sur une parcelle ou en pratique—et notez arrosages, lumière et évolution. Vérifiez l’humidité du sol avant d’arroser.',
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
      'law_policy': 0,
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
