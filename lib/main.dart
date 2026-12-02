import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const CareerMapBaseApp());
}

class CareerMapBaseApp extends StatefulWidget {
  const CareerMapBaseApp({super.key});

  @override
  State<CareerMapBaseApp> createState() => _CareerMapBaseAppState();
}

class _CareerMapBaseAppState extends State<CareerMapBaseApp> {
  String lang = 'AR';
  int currentTab = 0;
  String query = '';
  String selectedGroup = 'ALL';
  String? expandedTrackTitle;

  String selectedShelf = 'ALL';

  String senderRole = 'STUDENT';
  final _authorController = TextEditingController();
  final _commentController = TextEditingController();
  String? commentMsg;
  bool commentOk = false;

  final List comments = [
    {
      'role': 'STUDENT',
      'author_AR': 'مشارك تجريبي',
      'author_EN': 'Demo Student',
      'author_FR': 'Étudiant témoin',
      'text_AR': 'يساعد الدليل على مقارنة التخصصات الجامعية والمسارات الحرفية والعملية بوضوح.',
      'text_EN': 'Helps compare university majors and practical or craft pathways clearly.',
      'text_FR': 'Aide à comparer clairement filières universitaires et parcours pratiques.',
    },
    {
      'role': 'PARENT',
      'author_AR': 'ولي أمر',
      'author_EN': 'Parent',
      'author_FR': 'Parent',
      'text_AR': 'تنويه أن النتائج استرشادية وليست مضمونة بنسبة 100% خطوة واقعية ومهمة للأسرة.',
      'text_EN': 'Clarifying results are guidance only and not 100% guaranteed is practical.',
      'text_FR': 'Préciser que les résultats sont indicatifs et non garantis à 100 % est utile.',
    },
    {
      'role': 'UNIVERSITY',
      'author_AR': 'إرشاد أكاديمي',
      'author_EN': 'Academic Guidance',
      'author_FR': 'Orientation académique',
      'text_AR': 'الربط بين التخصصات والاختبارات والكتب والمصادر يخدم الطلبة في بداية القرار.',
      'text_EN': 'Connecting tracks, quizzes, books, and sources supports early exploration.',
      'text_FR': 'Relier parcours, tests, livres et sources aide à l’orientation.',
    },
  ];

  static const Map ui = {
    'AR': {
      'title': 'CareerMap | مساري واضح',
      'disclaimer': 'تنويه: النتائج استرشادية لمساعدة الطالب وليست مضمونة أو صحيحة بنسبة 100% بسبب احتمال سوء فهم الأسئلة أو عدم دقة الإجابات.',
      'tab0': 'التخصصات والمسارات',
      'tab1': 'اختبر نفسك',
      'tab2': 'المكتبة',
      'tab3': 'التعليقات والمصادر',
      'search': 'ابحث عن تخصص أو مسار حرفي أو زراعي...',
      'grpAll': 'الكل',
      'grpUni': 'جامعي',
      'grpCraft': 'حرفي وعملي',
      'details': 'التفاصيل',
      'hideDetails': 'إخفاء التفاصيل',
      'about': 'نبذة عن المجال:',
      'skills': 'أبرز المهارات المطلوبة:',
      'steps': 'خطوات عملية للبدء والاستكشاف:',
      'toQuiz': 'انتقل إلى اختبر نفسك',
      'openTest': 'فتح الاختبار',
      'openLinkErr': 'تعذر فتح الرابط تلقائياً، يمكنكِ نسخ الرابط أو فتحه من المتصفح.',
      'extNote': 'ملاحظة: يفتح الاختبار على موقع Truity الخارجي وتظهر النتيجة فوراً هناك (غالباً باللغة الإنجليزية؛ ويمكن استخدام ترجمة المتصفح).',
      'shelfAll': 'الكل',
      'shelfDev': 'تطوير الشخصية',
      'shelfFin': 'الوعي المالي',
      'shelfCom': 'التواصل',
      'commTitle': 'مشاركات الطلاب وأولياء الأمور والجامعات (محمية ومفلترة)',
      'roleStudent': 'طالب',
      'roleParent': 'ولي أمر',
      'roleUni': 'جامعة',
      'authorHint': 'الاسم أو اسم الجامعة (اختياري)',
      'commentHint': 'اكتب تعليقك (يُمنع السب والروابط وأرقام الهواتف)',
      'send': 'إرسال التعليق',
      'errShort': 'يرجى كتابة تعليق واضح لا يقل عن 8 أحرف.',
      'errLink': 'تم منع التعليق لاحتوائه على روابط أو أرقام هواتف.',
      'errBad': 'تم منع التعليق لاحتوائه على ألفاظ غير لائقة.',
      'posted': 'تم نشر التعليق بعد اجتياز فحص الحماية.',
      'refs': 'المصادر: يستند التنظيم الاسترشادي إلى نموذج هولاند (RIASEC)، ومفاهيم O*NET، ومعايير NCDA، وأبعاد الشخصية (مثل MBTI) والقيم المهنية، مع التمييز بين الدراسة الجامعية والمسارات الحرفية والعملية.',
    },
    'EN': {
      'title': 'CareerMap | Clear Pathway',
      'disclaimer': 'Disclaimer: Results are for guidance only and not 100% guaranteed due to possible misunderstanding of questions or imprecise answers.',
      'tab0': 'Majors & Pathways',
      'tab1': 'Test Yourself',
      'tab2': 'Library',
      'tab3': 'Community & Sources',
      'search': 'Search a major, craft, or agricultural pathway...',
      'grpAll': 'All',
      'grpUni': 'University',
      'grpCraft': 'Craft & Practical',
      'details': 'Details',
      'hideDetails': 'Hide Details',
      'about': 'About the Field:',
      'skills': 'Key Skills:',
      'steps': 'Practical Steps to Explore:',
      'toQuiz': 'Go to Test Yourself',
      'openTest': 'Open Test',
      'openLinkErr': 'Could not open the link automatically.',
      'extNote': 'Note: Opens on external Truity website with instant results (mostly in English; browser translation can be used).',
      'shelfAll': 'All',
      'shelfDev': 'Personal Growth',
      'shelfFin': 'Financial Literacy',
      'shelfCom': 'Communication',
      'commTitle': 'Students, Parents & Universities Comments (Moderated & Filtered)',
      'roleStudent': 'Student',
      'roleParent': 'Parent',
      'roleUni': 'University',
      'authorHint': 'Name or University Name (Optional)',
      'commentHint': 'Write your comment (profanity, links, and phone numbers blocked)',
      'send': 'Post Comment',
      'errShort': 'Please write a clear comment of at least 8 characters.',
      'errLink': 'Comment blocked because it contains links or phone numbers.',
      'errBad': 'Comment blocked due to inappropriate language.',
      'posted': 'Comment published after passing safety checks.',
      'refs': 'Sources: Guidance draws on Holland (RIASEC), O*NET concepts, NCDA standards, personality dimensions (such as MBTI), and work values.',
    },
    'FR': {
      'title': 'CareerMap | Parcours Clair',
      'disclaimer': 'Avertissement : Les résultats sont indicatifs et non garantis à 100 % en raison d’une mauvaise compréhension des questions ou de réponses imprécises.',
      'tab0': 'Filières & Parcours',
      'tab1': 'Testez-vous',
      'tab2': 'Bibliothèque',
      'tab3': 'Communauté & Sources',
      'search': 'Rechercher une filière, un métier ou un parcours agricole...',
      'grpAll': 'Tous',
      'grpUni': 'Universitaire',
      'grpCraft': 'Métiers & Pratique',
      'details': 'Détails',
      'hideDetails': 'Masquer les détails',
      'about': 'À propos du domaine :',
      'skills': 'Compétences clés :',
      'steps': 'Étapes pratiques pour explorer :',
      'toQuiz': 'Aller à Testez-vous',
      'openTest': 'Ouvrir le test',
      'openLinkErr': 'Impossible d’ouvrir le lien automatiquement.',
      'extNote': 'Remarque : S’ouvre sur Truity avec résultat immédiat (souvent en anglais ; la traduction du navigateur peut aider).',
      'shelfAll': 'Tous',
      'shelfDev': 'Développement personnel',
      'shelfFin': 'Éducation financière',
      'shelfCom': 'Communication',
      'commTitle': 'Commentaires Étudiants, Parents & Universités (Modérés et filtrés)',
      'roleStudent': 'Étudiant',
      'roleParent': 'Parent',
      'roleUni': 'Université',
      'authorHint': 'Nom ou Université (Optionnel)',
      'commentHint': 'Écrivez votre commentaire (insultes, liens et numéros bloqués)',
      'send': 'Publier le commentaire',
      'errShort': 'Veuillez écrire un commentaire clair d’au moins 8 caractères.',
      'errLink': 'Commentaire bloqué car il contient des liens ou des numéros.',
      'errBad': 'Commentaire bloqué en raison d’un langage inapproprié.',
      'posted': 'Commentaire publié après contrôle de sécurité.',
      'refs': 'Sources : Cadres généraux incluant Holland (RIASEC), O*NET, NCDA, dimensions de personnalité (type MBTI) et valeurs professionnelles.',
    },
  };

  static const List tracks = [
    {
      'group': 'UNI',
      'title_AR': 'إدارة الأعمال، المحاسبة، التمويل، والتسويق',
      'title_EN': 'Business Administration, Accounting, Finance & Marketing',
      'title_FR': 'Administration des affaires, Comptabilité, Finance & Marketing',
      'desc_AR': 'تنظيم المؤسسات واتخاذ القرار الإداري، القوائم المالية والتدقيق، الاستثمار، وفهم الأسواق وسلوك المستهلك.',
      'desc_EN': 'Organizing institutions and managerial decisions, financial statements and auditing, investing, and markets.',
      'desc_FR': 'Organisation des institutions, états financiers et audit, investissement et marchés.',
      'skills_AR': 'التحليل الرقمي، التنظيم والتخطيط، التواصل المهني، والعمل الجماعي.',
      'skills_EN': 'Numerical analysis, organization and planning, communication, and teamwork.',
      'skills_FR': 'Analyse chiffrée, organisation, communication et travail d’équipe.',
      'steps_AR': 'مراجعة أساسيات المحاسبة والاقتصاد وتجربة إعداد ميزانية بسيطة.',
      'steps_EN': 'Review accounting and economics basics and build a simple budget.',
      'steps_FR': 'Réviser les bases de comptabilité et d’économie et créer un budget simple.',
    },
    {
      'group': 'UNI',
      'title_AR': 'القانون والدراسات القانونية',
      'title_EN': 'Law & Legal Studies',
      'title_FR': 'Droit & Études juridiques',
      'desc_AR': 'قراءة النصوص والأنظمة والعقود وبناء الحجج القانونية المنضبطة وحل المنازعات.',
      'desc_EN': 'Reading statutes, regulations, and contracts, constructing legal arguments, and resolving disputes.',
      'desc_FR': 'Lecture des textes, règlements et contrats, argumentation juridique et résolution des litiges.',
      'skills_AR': 'القراءة التحليلية الدقيقة، الصياغة الواضحة، التفكير المنطقي، والإنصات.',
      'skills_EN': 'Careful reading, clear drafting, logical reasoning, and attentive listening.',
      'skills_FR': 'Lecture analytique, rédaction claire, logique et écoute active.',
      'steps_AR': 'الاطلاع على مبادئ الأنظمة العامة وتلخيص النصوص القانونية.',
      'steps_EN': 'Explore general legal principles and practice summarizing texts.',
      'steps_FR': 'Découvrir les principes généraux du droit et synthétiser des textes.',
    },
    {
      'group': 'UNI',
      'title_AR': 'علوم الحاسب والأنظمة التقنية',
      'title_EN': 'Computer Science & Technical Systems',
      'title_FR': 'Informatique & Systèmes techniques',
      'desc_AR': 'البرمجة والخوارزميات وقواعد البيانات والشبكات وأمن المعلومات.',
      'desc_EN': 'Programming, algorithms, databases, networks, and information security.',
      'desc_FR': 'Programmation, algorithmes, bases de données, réseaux et sécurité.',
      'skills_AR': 'حل المشكلات خطوة بخطوة، التفكير المنطقي، تتبع الأخطاء، والتعلم المستمر.',
      'skills_EN': 'Step-by-step problem solving, logical thinking, debugging, and continuous learning.',
      'skills_FR': 'Résolution méthodique, logique, débogage et apprentissage continu.',
      'steps_AR': 'تعلم أساسيات لغة برمجة وبناء مشروع صغير.',
      'steps_EN': 'Learn basics of a programming language and build a small project.',
      'steps_FR': 'Apprendre les bases d’un langage et réaliser un petit projet.',
    },
    {
      'group': 'UNI',
      'title_AR': 'الهندسة الكهربائية، الهندسة المعمارية، والهندسة الزراعية',
      'title_EN': 'Electrical, Architectural & Agricultural Engineering',
      'title_FR': 'Génie électrique, Architecture & Génie agricole',
      'desc_AR': 'تطبيق الرياضيات والفيزياء والتصميم والعلوم البيئية في الطاقة والمباني والري والتربة والمحاصيل.',
      'desc_EN': 'Applying math, physics, design, and environmental science to energy, buildings, irrigation, and crops.',
      'desc_FR': 'Application des maths, physique, design et écologie à l’énergie, bâti, irrigation et cultures.',
      'skills_AR': 'التفكير الهندسي، الدقة في الحسابات والقياسات، والتخيل المكاني.',
      'skills_EN': 'Engineering mindset, precision in calculations and measurements, and spatial vision.',
      'skills_FR': 'Esprit d’ingénierie, précision des calculs et vision spatiale.',
      'steps_AR': 'تقوية الأساس في الرياضيات والفيزياء أو الأحياء والاطلاع على أنظمة الري والعمارة.',
      'steps_EN': 'Strengthen math, physics, or biology and explore irrigation or design.',
      'steps_FR': 'Renforcer maths, physique ou biologie et observer irrigation ou architecture.',
    },
    {
      'group': 'UNI',
      'title_AR': 'الطب، الصيدلة، والعلوم الحيوية',
      'title_EN': 'Medicine, Pharmacy & Life Sciences',
      'title_FR': 'Médecine, Pharmacie & Sciences du vivant',
      'desc_AR': 'وظائف الجسم والأمراض والأدوية والتحاليل الحيوية والتفكير السريري والوقاية.',
      'desc_EN': 'Body functions, diseases, medications, biological analyses, clinical reasoning, and prevention.',
      'desc_FR': 'Fonctions de l’organisme, maladies, médicaments, analyses, raisonnement et prévention.',
      'skills_AR': 'الانضباط الدراسي العالي، دقة الملاحظة، المسؤولية الأخلاقية، والهدوء تحت الضغط.',
      'skills_EN': 'High study discipline, keen observation, ethics, and calm under pressure.',
      'skills_FR': 'Rigueur d’étude, sens de l’observation, éthique et calme.',
      'steps_AR': 'الاهتمام بالأحياء والكيمياء والقراءة في الصحة العامة.',
      'steps_EN': 'Focus on biology and chemistry and read public health topics.',
      'steps_FR': 'Approfondir biologie et chimie et lire sur la santé publique.',
    },
    {
      'group': 'CRAFT',
      'title_AR': 'الفنون والحرف، النجارة والتمديدات والسباكة، الخياطة، والزراعة العملية',
      'title_EN': 'Arts & Crafts, Carpentry, Wiring, Plumbing, Tailoring & Practical Agriculture',
      'title_FR': 'Arts & Métiers, Menuiserie, Électricité, Plomberie, Couture & Agriculture pratique',
      'desc_AR': 'تطبيق عملي في الفنون والحرف والنجارة والتمديدات والسباكة والخياطة والزراعة العملية مع السلامة.',
      'desc_EN': 'Hands-on practice in arts, crafts, carpentry, wiring, plumbing, tailoring, and agriculture with safety.',
      'desc_FR': 'Pratique concrète en arts, artisanat, menuiserie, électricité, plomberie, couture et agriculture.',
      'skills_AR': 'المهارة اليدوية، الدقة في القياس والتنفيذ، الالتزام بالسلامة، والصبر.',
      'skills_EN': 'Manual dexterity, measurement accuracy, safety compliance, and patience.',
      'skills_FR': 'Habileté manuelle, précision des mesures, sécurité et persévérance.',
      'steps_AR': 'البدء بورشة تدريبية آمنة وتنفيذ نماذج عملية صغيرة متدرجة.',
      'steps_EN': 'Start in a safe workshop and build small progressive practical models.',
      'steps_FR': 'Débuter dans un atelier sécurisé et réaliser des modèles progressifs.',
    },
  ];

  static const List> externalQuizzes = [
    {
      'title_AR': 'اختبار هولاند للميول المهنية والأكاديمية (Holland Code Career Quiz — Truity)',
      'title_EN': 'Holland Code Career Quiz (Truity)',
      'title_FR': 'Test du code de Holland (Holland Code Career Quiz — Truity)',
      'desc_AR': 'يساعد الطالب على معرفة ميوله المهنية والأكاديمية وفق نموذج هولاند (RIASEC) وظهور النتيجة الفورية على موقع Truity.',
      'desc_EN': 'Helps students discover career and academic interests via the Holland (RIASEC) model with instant results on Truity.',
      'desc_FR': 'Aide à découvrir les intérêts selon le modèle de Holland (RIASEC) avec résultat immédiat sur Truity.',
      'url': 'https://www.truity.com/test/holland-code-career-test',
    },
    {
      'title_AR': 'اختبار الشخصية المجاني (Free Personality Test — MBTI / Truity)',
      'title_EN': 'Free Personality Test (MBTI / Truity)',
      'title_FR': 'Test de personnalité gratuit (MBTI / Truity)',
      'desc_AR': 'يساعد الطالب على استكشاف نمط شخصيته (MBTI) وكيف يتواصل ويتخذ قراراته وتظهر النتيجة فوراً على موقع Truity.',
      'desc_EN': 'Helps students explore their personality type (MBTI), communication, and decisions with instant results on Truity.',
      'desc_FR': 'Aide à explorer son type de personnalité (MBTI) et sa prise de décision avec résultat immédiat sur Truity.',
      'url': 'https://www.truity.com/',
    },
  ];

  static const List books = [
    {
      'shelf': 'DEV',
      'title_AR': 'العادات السبع للناس الأكثر فعالية',
      'title_EN': 'The 7 Habits of Highly Effective People',
      'title_FR': 'Les 7 Habitudes de ceux qui réalisent tout ce qu’ils entreprennent',
      'author_AR': 'ستيفن كوفي',
      'author_EN': 'Stephen R. Covey',
      'author_FR': 'Stephen R. Covey',
      'desc_AR': 'يساعد الطالب على المبادرة وتحديد الأولويات وتحمّل المسؤولية في الدراسة والحياة.',
      'desc_EN': 'Helps students take initiative, prioritize, and build responsibility.',
      'desc_FR': 'Aide l’étudiant à prendre l’initiative, hiérarchiser et responsabiliser.',
    },
    {
      'shelf': 'DEV',
      'title_AR': 'العادات الذرية',
      'title_EN': 'Atomic Habits',
      'title_FR': 'Atomic Habits',
      'author_AR': 'جيمس كلير',
      'author_EN': 'James Clear',
      'author_FR': 'James Clear',
      'desc_AR': 'يوضّح أثر التحسينات الصغيرة المنتظمة في بناء عادة دراسية أو عملية مستمرة.',
      'desc_EN': 'Shows how small consistent improvements build lasting habits.',
      'desc_FR': 'Montre comment de petites améliorations créent des habitudes durables.',
    },
    {
      'shelf': 'FIN',
      'title_AR': 'الأب الغني والأب الفقير',
      'title_EN': 'Rich Dad Poor Dad',
      'title_FR': 'Père riche, père pauvre',
      'author_AR': 'روبرت كيوساكي',
      'author_EN': 'Robert T. Kiyosaki',
      'author_FR': 'Robert T. Kiyosaki',
      'desc_AR': 'يقرّب مفاهيم الثقافة المالية والفرق بين الأصول والالتزامات والتفكير العملي في الموارد.',
      'desc_EN': 'Introduces financial literacy, assets vs. liabilities, and resource thinking.',
      'desc_FR': 'Initie à la culture financière, actifs/passifs et gestion des ressources.',
    },
    {
      'shelf': 'FIN',
      'title_AR': 'سيكولوجية المال',
      'title_EN': 'The Psychology of Money',
      'title_FR': 'La Psychologie de l’argent',
      'author_AR': 'مورغان هاوسل',
      'author_EN': 'Morgan Housel',
      'author_FR': 'Morgan Housel',
      'desc_AR': 'يركّز على سلوك الإنسان تجاه المال والصبر والقرارات طويلة المدى.',
      'desc_EN': 'Focuses on human behavior around money, patience, and long-term decisions.',
      'desc_FR': 'Met l’accent sur le comportement face à l’argent et la patience.',
    },
    {
      'shelf': 'COM',
      'title_AR': 'الرجال من المريخ والنساء من الزهرة',
      'title_EN': 'Men Are from Mars, Women Are from Venus',
      'title_FR': 'Les hommes viennent de Mars, les femmes viennent de Vénus',
      'author_AR': 'جون غراي',
      'author_EN': 'John Gray',
      'author_FR': 'John Gray',
      'desc_AR': 'يعرّف باختلاف أساليب التعبير والتواصل وفهم الآخرين في الحياة والعمل.',
      'desc_EN': 'Explores differences in expression and communication with others.',
      'desc_FR': 'Aborde les différences d’expression et de communication.',
    },
    {
      'shelf': 'COM',
      'title_AR': 'كيف تكسب الأصدقاء وتؤثر في الناس',
      'title_EN': 'How to Win Friends and Influence People',
      'title_FR': 'Comment se faire des amis et influencer les autres',
      'author_AR': 'ديل كارنيغي',
      'author_EN': 'Dale Carnegie',
      'author_FR': 'Dale Carnegie',
      'desc_AR': 'ينمّي مهارات الإنصات والاحترام وبناء علاقات إيجابية ومهنية.',
      'desc_EN': 'Develops listening skills, respect, and positive relationships.',
      'desc_FR': 'Développe l’écoute, le respect et les relations positives.',
    },
  ];

  String _t(String key) {
    final map = ui[lang] ?? ui['AR']!;
    return map[key] ?? '';
  }

  String _groupLabel(String code) {
    if (code == 'UNI') return _t('grpUni');
    if (code == 'CRAFT') return _t('grpCraft');
    return _t('grpAll');
  }

  String _roleLabel(String code) {
    if (code == 'PARENT') return _t('roleParent');
    if (code == 'UNIVERSITY') return _t('roleUni');
    return _t('roleStudent');
  }

  String _field(Map item, String prefix) {
    final localized = item['${prefix}_$lang'];
    if (localized != null && localized.toString().isNotEmpty) {
      return localized.toString();
    }
    return (item['${prefix}_AR'] ?? '').toString();
  }

  String _commentAuthor(Map c) {
    final direct = (c['author'] ?? '').toString();
    if (direct.isNotEmpty) return direct;
    return _field(c, 'author');
  }

  String _commentText(Map c) {
    final direct = (c['text'] ?? '').toString();
    if (direct.isNotEmpty) return direct;
    return _field(c, 'text');
  }

  Future<void> _openExternalUrl(BuildContext context, String rawUrl) async {
    final uri = Uri.parse(rawUrl);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${_t('openLinkErr')} ($rawUrl)')),
      );
    }
  }

  @override
  void dispose() {
    _authorController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _toggleTrackDetails(String keyId) {
    setState(() {
      expandedTrackTitle = expandedTrackTitle == keyId ? null : keyId;
    });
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
      return _t('errShort');
    }
    if (RegExp(
      r'(http://|https://|www\.|\.com|\.net|\.org|t\.me/|wa\.me/|\+?\d{8,})',
      caseSensitive: false,
    ).hasMatch(trimmed)) {
      return _t('errLink');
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
      'stupide',
    ];
    final norm = _normalize(trimmed);
    for (final w in blocked) {
      if (norm.contains(_normalize(w))) {
        return _t('errBad');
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
          ? _roleLabel(senderRole)
          : _authorController.text.trim();
      comments.insert(0, {
        'role': senderRole,
        'author': author,
        'text': _commentController.text.trim(),
      });
      _commentController.clear();
      commentOk = true;
      commentMsg = _t('posted');
    });
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [_t('tab0'), _t('tab1'), _t('tab2'), _t('tab3')];
    final dir = lang == 'AR' ? TextDirection.rtl : TextDirection.ltr;

    final filtered = tracks.where((item) {
      final matchesGroup =
          selectedGroup == 'ALL' || item['group'] == selectedGroup;
      if (!matchesGroup) return false;
      final q = query.trim().toLowerCase();
      if (q.isEmpty) return true;
      final text =
          '${_field(item, 'title')} ${_field(item, 'desc')}'.toLowerCase();
      return text.contains(q);
    }).toList();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(
        textDirection: dir,
        child: Scaffold(
          appBar: AppBar(
            title: Text(_t('title')),
            actions: [
              for (final code in ['AR', 'EN', 'FR'])
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: ChoiceChip(
                    label: Text(code),
                    selected: lang == code,
                    onSelected: (_) => setState(() => lang = code),
                  ),
                ),
              const SizedBox(width: 6),
            ],
          ),
          body: Column(
            children: [
              Container(
                width: double.infinity,
                color: const Color(0xFFFFFBEB),
                padding: const EdgeInsets.all(10),
                child: Text(
                  _t('disclaimer'),
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF78350F),
                  ),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: List.generate(tabs.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 8, right: 8),
                      child: ChoiceChip(
                        label: Text(tabs[index]),
                        selected: currentTab == index,
                        onSelected: (_) {
                          setState(() {
                            currentTab = index;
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
          decoration: InputDecoration(
            hintText: _t('search'),
            prefixIcon: const Icon(Icons.search),
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: ['ALL', 'UNI', 'CRAFT'].map((g) {
            return ChoiceChip(
              label: Text(_groupLabel(g)),
              selected: selectedGroup == g,
              onSelected: (_) => setState(() => selectedGroup = g),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        ...filtered.map((item) {
          final keyId = (item['title_AR'] ?? '').toString();
          final isExpanded = expandedTrackTitle == keyId;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => _toggleTrackDetails(keyId),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${_groupLabel(item['group'])} — ${_field(item, 'title')}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(_field(item, 'desc')),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () => _toggleTrackDetails(keyId),
                        child: Text(
                          isExpanded ? _t('hideDetails') : _t('details'),
                        ),
                      ),
                    ],
                  ),
                  if (isExpanded) ...[
                    const Divider(height: 20),
                    Text(
                      _t('about'),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(_field(item, 'desc')),
                    const SizedBox(height: 10),
                    Text(
                      _t('skills'),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(_field(item, 'skills')),
                    const SizedBox(height: 10),
                    Text(
                      _t('steps'),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(_field(item, 'steps')),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              currentTab = 1;
                            });
                          },
                          child: Text(_t('toQuiz')),
                        ),
                        OutlinedButton(
                          onPressed: () => _toggleTrackDetails(keyId),
                          child: Text(_t('hideDetails')),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildQuizzesTab() {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Card(
          color: const Color(0xFFFFFBEB),
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              _t('extNote'),
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF78350F),
              ),
            ),
          ),
        ),
        ...externalQuizzes.map((q) {
          final targetUrl = q['url'] ?? 'https://www.truity.com/';
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              title: Text(
                _field(q, 'title'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_field(q, 'desc')),
                    const SizedBox(height: 6),
                    Text(
                      targetUrl,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
              trailing: Builder(
                builder: (btnContext) => ElevatedButton(
                  onPressed: () => _openExternalUrl(btnContext, targetUrl),
                  child: Text(_t('openTest')),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildLibraryTab() {
    final shelves = ['ALL', 'DEV', 'FIN', 'COM'];
    String shelfLabel(String code) {
      if (code == 'DEV') return _t('shelfDev');
      if (code == 'FIN') return _t('shelfFin');
      if (code == 'COM') return _t('shelfCom');
      return _t('shelfAll');
    }

    final visible = books.where((b) {
      return selectedShelf == 'ALL' || b['shelf'] == selectedShelf;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: shelves.map((s) {
            return ChoiceChip(
              label: Text(shelfLabel(s)),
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
                '${_field(b, 'title')} — ${_field(b, 'author')}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(_field(b, 'desc')),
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
                Text(
                  _t('commTitle'),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: ['STUDENT', 'PARENT', 'UNIVERSITY'].map((r) {
                    return ChoiceChip(
                      label: Text(_roleLabel(r)),
                      selected: senderRole == r,
                      onSelected: (_) => setState(() => senderRole = r),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _authorController,
                  decoration: InputDecoration(
                    labelText: _t('authorHint'),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _commentController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: _t('commentHint'),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _submitComment,
                  child: Text(_t('send')),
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
                '${_commentAuthor(c)} (${_roleLabel(c['role'])})',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(_commentText(c)),
              ),
            ),
          );
        }),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              _t('refs'),
              style: const TextStyle(height: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
