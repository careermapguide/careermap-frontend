import 'package:flutter/material.dart';

void main() {
  runApp(const CareerMapApp());
}

enum AppLang { ar, en, es, fr }

enum QuizType { academic, crafts, workStyle }

enum CommentRole { student, parent, university }

const Color navyPrimary = Color(0xFF0F294A);
const Color navySecondary = Color(0xFF1D4ED8);
const Color goldAccent = Color(0xFFC59B27);
const Color canvasBg = Color(0xFFF8FAFC);
const Color surfaceTint = Color(0xFFF1F5F9);

class CareerMapApp extends StatefulWidget {
  const CareerMapApp({super.key});

  @override
  State<CareerMapApp> createState() => _CareerMapAppState();
}

class _CareerMapAppState extends State<CareerMapApp> {
  AppLang currentLang = AppLang.ar;

  void _changeLanguage(AppLang newLang) {
    setState(() {
      currentLang = newLang;
    });
  }

  String _appTitle(AppLang lang) {
    switch (lang) {
      case AppLang.ar:
        return 'CareerMap - مساري واضح | دليل التوجيه الأكاديمي والمهني';
      case AppLang.en:
        return 'CareerMap - Clear Path | Academic & Career Advising Guide';
      case AppLang.es:
        return 'CareerMap - Ruta Clara | Guía Académica y Profesional';
      case AppLang.fr:
        return 'CareerMap - Parcours Clair | Guide Académique et Professionnel';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = currentLang == AppLang.ar;

    return MaterialApp(
      title: _appTitle(currentLang),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: navyPrimary,
          primary: navyPrimary,
          secondary: goldAccent,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: canvasBg,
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
  final bool isUniversityDegree;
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
    required this.isUniversityDegree,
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
  final String targetKey;
  final Map<AppLang, String> text;

  const QuizOption({
    required this.targetKey,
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

class LibraryBook {
  final String shelfKey;
  final Map<AppLang, String> shelfLabel;
  final Map<AppLang, String> title;
  final Map<AppLang, String> author;
  final Map<AppLang, String> benefit;
  final IconData icon;

  const LibraryBook({
    required this.shelfKey,
    required this.shelfLabel,
    required this.title,
    required this.author,
    required this.benefit,
    required this.icon,
  });
}

class CommunityComment {
  final String id;
  final CommentRole role;
  final String authorName;
  final String topicKey;
  final String content;
  final DateTime createdAt;

  const CommunityComment({
    required this.id,
    required this.role,
    required this.authorName,
    required this.topicKey,
    required this.content,
    required this.createdAt,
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
  int activeNavIndex = 0;
  String selectedCategoryKey = 'all';
  String trackKindFilter = 'all';
  String searchQuery = '';
  String selectedShelfKey = 'all';
  String commentRoleFilter = 'all';

  CommentRole selectedCommentRole = CommentRole.student;
  String selectedCommentTopic = 'general';
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _commentAuthorController = TextEditingController();
  final TextEditingController _commentBodyController = TextEditingController();
  final Set<String> _reportedCommentIds = {};

  final List<CommunityComment> comments = [
    CommunityComment(
      id: 'seed_1',
      role: CommentRole.student,
      authorName: 'طالب جامعي — كلية إدارة الأعمال',
      topicKey: 'business',
      content:
          'الفصل بين إدارة الأعمال والمحاسبة والتمويل والتسويق ساعدني أفهم الفرق الحقيقي بين كل مسار قبل اختيار التخصص الدقيق.',
      createdAt: DateTime(2026, 11, 20),
    ),
    CommunityComment(
      id: 'seed_2',
      role: CommentRole.parent,
      authorName: 'ولي أمر',
      topicKey: 'crafts_agri',
      content:
          'من الجيد وجود مسارات عملية وحرفية مثل الزراعة العملية والنجارة والخياطة إلى جانب التخصصات الجامعية مع توضيح أن النتائج استرشادية وليست مضمونة بنسبة 100%.',
      createdAt: DateTime(2026, 11, 24),
    ),
    CommunityComment(
      id: 'seed_3',
      role: CommentRole.university,
      authorName: 'لجنة الإرشاد الأكاديمي — شؤون الطلبة',
      topicKey: 'law_policy',
      content:
          'نرحب بالمنصات التوجيهية التي تبرز طبيعة المواد الدراسية ومتطلبات كل تخصص بوضوح وتدعو الطلبة للاطلاع على الخطط الرسمية قبل التسجيل.',
      createdAt: DateTime(2026, 11, 28),
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _commentAuthorController.dispose();
    _commentBodyController.dispose();
    super.dispose();
  }

  final Map<AppLang, Map<String, String>> uiText = const {
    AppLang.ar: {
      'brandTitle': 'CareerMap',
      'brandTagline': 'مساري واضح — دليل التوجيه الأكاديمي والمهني',
      'breadcrumb': 'الرئيسية / دليل التخصصات والاختبارات والمكتبة',
      'navMajors': 'دليل التخصصات والمسارات',
      'navQuizzes': 'الاختبارات (3)',
      'navLibrary': 'المكتبة',
      'navComments': 'آراء الطلاب وأولياء الأمور والجامعات',
      'heroTitle': 'دليل التخصصات الجامعية، القانون، الأعمال، والمسارات الحرفية والعملية',
      'heroSubtitle':
          'منصة إرشادية بأسلوب أكاديمي واضح تستعرض التخصصات الجامعية والمسارات الحرفية والعملية، وتوفّر ثلاثة اختبارات من 20 سؤالاً لكل اختبار، ومكتبة لبناء الشخصية، ومساحة مشاركة محمية.',
      'goToQuizzesBtn': 'ابدأ الاختبارات الثلاثة',
      'goToLibraryBtn': 'تصفّح مكتبة الطلبة',
      'accuracyBannerTitle': 'تنويه مهم حول دقة النتائج وعدم الضمان المطلق (100%)',
      'accuracyBannerBody':
          'نتائج هذه الاختبارات والمحتوى المعروض أداة استرشادية مساعدة على اختيار الدراسة أو المسار المناسب، وليست مضمونة أو صحيحة بنسبة 100%. قد توجد نسبة خطأ بسبب عدم فهم بعض الأسئلة بدقة أو وضع إجابات لا تعبّر عن الواقع الفعلي أو تغيّر الميول مع الوقت، لذا يُنصح بالبحث والتجربة ومراجعة المتطلبات الرسمية قبل اتخاذ القرار النهائي.',
      'resultDisclaimerShort':
          'تنويه: هذه النتيجة استرشادية وليست مضمونة أو صحيحة بنسبة 100%؛ فقد توجد نسبة خطأ بسبب فهم السؤال أو الإجابات المختارة، والمنصة تساعد على استكشاف الخيار المناسب فقط.',
      'searchHint': 'ابحث عن تخصص، إدارة أعمال، محاسبة، تمويل، تسويق، قانون، حرفة، أو مادة...',
      'trackTypeLabel': 'نوع المسار:',
      'typeAll': 'الكل',
      'typeUniversity': 'تخصصات جامعية',
      'typePractical': 'مسارات حرفية وعملية',
      'selectInterest': 'اختر المجال أو الكلية:',
      'skillsLabel': 'الكفاءات والمهارات الأساسية:',
      'careersLabel': 'الآفاق والمسارات المهنية:',
      'resultsCount': 'عدد التخصصات والمسارات المعروضة:',
      'noResults': 'لا توجد نتائج مطابقة لبحثك. جرّب كلمة أخرى أو غيّر التصفية.',
      'viewDetails': 'المواد الدراسية وخطة الاستعداد',
      'coursesLabel': 'مواد دراسية ومحاور عملية نموذجية',
      'adviceLabel': 'توجيه أكاديمي وخطوات عملية',
      'closeBtn': 'إغلاق',
      'quizzesHeaderTitle': 'الاختبارات التوجيهية الثلاثة (20 سؤالاً لكل اختبار)',
      'quizzesHeaderSubtitle':
          'اختر الاختبار المناسب لمرحلة استكشافك الحالية. كل اختبار مكوّن من 20 سؤالاً ويقدّم نتيجة استرشادية مع توضيح أن النتيجة ليست مضمونة بنسبة 100%.',
      'quiz1Title': '1. اختبار المجال الدراسي (20 سؤالاً)',
      'quiz1Desc':
          'يساعدك على استكشاف المجالات الدراسية والجامعية الأقرب لاهتماماتك مثل التقنية، العلوم الصحية، الهندسة والعمارة، إدارة الأعمال، المحاسبة، التمويل، التسويق، القانون، التصميم، اللغات وعلم النفس وعلم الاجتماع والتربية.',
      'quiz2Title': '2. اختبار المسارات الحرفية والعملية (20 سؤالاً)',
      'quiz2Desc':
          'يركّز على الميول التطبيقية والحرفية والميدانية مثل الفنون التشكيلية والحرف اليدوية، النجارة والتمديدات الكهربائية والسباكة، الخياطة والتفصيل، والزراعة العملية ورعاية المحاصيل.',
      'quiz3Title': '3. اختبار أسلوب العمل والبيئة المفضلة (20 سؤالاً)',
      'quiz3Desc':
          'يحلّل طريقة تفكيرك وتعاملِك مع المهام اليومية والضغوط وبيئة العمل لتقريب المسارات المنسجمة مع أسلوب عملك.',
      'startThisQuiz': 'بدء الاختبار (20 سؤالاً)',
      'questionOf': 'السؤال',
      'ofWord': 'من',
      'prevQuestion': 'السؤال السابق',
      'recommendedTitle': 'النتيجة الاسترشادية المقترحة والمسارات المرتبطة بها',
      'scoreBreakdown': 'توزيع الإجابات في الاختبار:',
      'applyFilter': 'عرض التخصصات المطابقة في الدليل',
      'retakeQuiz': 'إعادة الاختبار',
      'libraryTitle': 'مكتبة الطلبة لبناء الشخصية وتطوير الذات',
      'librarySubtitle':
          'قائمة مختارة من الكتب المفيدة للطلبة في بناء الشخصية، تنظيم العادات، الوعي المالي، مهارات التواصل، وتطوير العقلية نحو المستقبل.',
      'shelfAll': 'جميع الكتب',
      'shelfHabits': 'العادات والفعالية',
      'shelfFinance': 'الوعي المالي',
      'shelfCommunication': 'التواصل وفهم الآخرين',
      'shelfMindset': 'العقلية وتحديد المسار',
      'bookBenefitLabel': 'لماذا يفيد هذا الكتاب الطالب؟',
      'commentsTitle': 'مشاركات وتعليقات الطلاب وأولياء الأمور والجامعات',
      'commentsSubtitle':
          'مساحة منظمة لتبادل الملاحظات والاستفسارات بين الطلاب وأولياء الأمور والجامعات. تخضع المشاركات لفحص تلقائي لمنع الألفاظ المسيئة والروابط والإعلانات والتكرار.',
      'formRoleLabel': 'اختر صفتك:',
      'roleAll': 'الكل',
      'roleStudent': 'طالب',
      'roleParent': 'ولي أمر',
      'roleUniversity': 'جامعة / جهة أكاديمية',
      'formTopicLabel': 'المجال أو التخصص المرتبط:',
      'formNameLabel': 'الاسم أو اسم الجهة:',
      'formNameHint': 'مثال: طالب ثانوي، ولي أمر، أو قسم الإرشاد الجامعي',
      'formBodyLabel': 'نص التعليق أو الملاحظة:',
      'formBodyHint': 'اكتب تعليقك أو سؤالك بوضوح واحترام (من 10 إلى 500 حرف)...',
      'submitCommentBtn': 'إرسال التعليق',
      'reportBtn': 'إبلاغ',
      'reportedMsg': 'تم استلام البلاغ وتم إخفاء التعليق من العرض الحالي.',
      'commentSuccess': 'تم نشر تعليقك بنجاح بعد اجتياز فحص المحتوى.',
      'errShort': 'يرجى كتابة تعليق أوضح لا يقل عن 10 أحرف.',
      'errLong': 'تجاوز النص الحد المسموح به (500 حرف للتعليق).',
      'errSpam': 'لا يُسمح بإدراج الروابط أو أرقام الهواتف أو الرسائل الترويجية.',
      'errProfanity': 'تعذّر نشر التعليق لاحتوائه على ألفاظ غير لائقة أو مسيئة.',
      'errDuplicate': 'هذا التعليق مكرر وقد تم نشره مسبقاً.',
      'sourcesTitle': 'المرجعيات والمنهجية وإخلاء المسؤولية',
      'sourcesBody':
          'تُبنى الاختبارات والتصنيفات الإرشادية على أطر معروفة في الإرشاد المهني والتربوي (منها نموذج هولاند للأنماط المهنية RIASEC، ومفاهيم استكشاف المهن O*NET، ومعايير الإرشاد المهني NCDA) إلى جانب تصنيفات البرامج الجامعية والمهنية. وتؤكد المنصة أنها أداة مساعدة استرشادية فقط وليست ضماناً مطلقاً بنسبة 100% لصحة الاختيار الدراسي أو المهني لوجود نسبة خطأ محتملة مرتبطة بفهم الأسئلة أو دقة الإجابات.',
    },
    AppLang.en: {
      'brandTitle': 'CareerMap',
      'brandTagline': 'Clear Path — Academic & Career Advising Guide',
      'breadcrumb': 'Home / Majors, Assessments, Library & Community',
      'navMajors': 'Majors & Tracks',
      'navQuizzes': 'Assessments (3)',
      'navLibrary': 'Student Library',
      'navComments': 'Students, Parents & Universities',
      'heroTitle': 'University Degrees, Law, Business & Practical Trades',
      'heroSubtitle':
          'An academic-style advising guide covering university disciplines and hands-on trades, featuring three 20-question assessments, a student character-building library, and a moderated community space.',
      'goToQuizzesBtn': 'Start the 3 Assessments',
      'goToLibraryBtn': 'Browse Student Library',
      'accuracyBannerTitle': 'Important Note on Result Accuracy (Not 100% Guaranteed)',
      'accuracyBannerBody':
          'Assessment results and platform guidance are exploratory tools to help you choose a suitable study or practical path—they are not 100% guaranteed or accurate. A margin of error may occur due to misunderstanding questions, inaccurate answers, or shifting interests over time. Always verify official university or licensing requirements before deciding.',
      'resultDisclaimerShort':
          'Note: This result is guidance only and is not 100% guaranteed or accurate due to potential question interpretation or response variance.',
      'searchHint': 'Search majors, business, accounting, finance, marketing, law, or trades...',
      'trackTypeLabel': 'Track Type:',
      'typeAll': 'All',
      'typeUniversity': 'University Degrees',
      'typePractical': 'Practical & Craft Tracks',
      'selectInterest': 'Select Field or Faculty:',
      'skillsLabel': 'Core Skills & Competencies:',
      'careersLabel': 'Career & Work Paths:',
      'resultsCount': 'Majors & tracks shown:',
      'noResults': 'No matching majors or tracks found.',
      'viewDetails': 'Courses & Preparation Plan',
      'coursesLabel': 'Sample Courses & Practical Modules',
      'adviceLabel': 'Academic Guidance & Practical Steps',
      'closeBtn': 'Close',
      'quizzesHeaderTitle': 'Three Advising Assessments (20 Questions Each)',
      'quizzesHeaderSubtitle':
          'Select an assessment below. Each includes 20 questions and provides guidance with a clear note that results are not 100% guaranteed.',
      'quiz1Title': '1. Study Field Assessment (20 Questions)',
      'quiz1Desc':
          'Explores university fields such as Computer Science, Health Sciences, Engineering & Architecture, Business Administration, Accounting, Finance, Marketing, Law, Design, Languages, Psychology, Sociology, and Education.',
      'quiz2Title': '2. Practical & Craft Tracks Assessment (20 Questions)',
      'quiz2Desc':
          'Explores hands-on and practical paths including Fine Arts & Applied Crafts, Carpentry/Electrical/Plumbing Trades, Sewing & Tailoring, and Practical Farming.',
      'quiz3Title': '3. Work Style & Preferred Environment Assessment (20 Questions)',
      'quiz3Desc':
          'Examines how you analyze problems, handle daily tasks and pressure, and work best.',
      'startThisQuiz': 'Start Assessment (20 Questions)',
      'questionOf': 'Question',
      'ofWord': 'of',
      'prevQuestion': 'Previous',
      'recommendedTitle': 'Suggested Field & Matching Tracks',
      'scoreBreakdown': 'Response Tally:',
      'applyFilter': 'Filter Directory by Suggested Field',
      'retakeQuiz': 'Retake Assessment',
      'libraryTitle': 'Student Library for Character & Personal Growth',
      'librarySubtitle':
          'Curated books to help students build character, study habits, financial awareness, communication skills, and a growth mindset.',
      'shelfAll': 'All Books',
      'shelfHabits': 'Habits & Effectiveness',
      'shelfFinance': 'Financial Literacy',
      'shelfCommunication': 'Communication & Relationships',
      'shelfMindset': 'Mindset & Purpose',
      'bookBenefitLabel': 'Why this book helps students:',
      'commentsTitle': 'Comments from Students, Parents & Universities',
      'commentsSubtitle':
          'A moderated space for students, parents, and universities. Comments are checked for profanity, links/spam, and duplicates.',
      'formRoleLabel': 'Select your role:',
      'roleAll': 'All',
      'roleStudent': 'Student',
      'roleParent': 'Parent',
      'roleUniversity': 'University / Institution',
      'formTopicLabel': 'Related field or major:',
      'formNameLabel': 'Name or institution:',
      'formNameHint': 'e.g., High school student, Parent, or Advising Office',
      'formBodyLabel': 'Comment or note:',
      'formBodyHint': 'Write your comment or question respectfully (10–500 characters)...',
      'submitCommentBtn': 'Post Comment',
      'reportBtn': 'Report',
      'reportedMsg': 'Reported and hidden from current view.',
      'commentSuccess': 'Your comment passed content checks and was posted.',
      'errShort': 'Please write at least 10 characters.',
      'errLong': 'Text exceeds the allowed length (max 500 characters).',
      'errSpam': 'Links, phone numbers, and promotional spam are not allowed.',
      'errProfanity': 'Comment blocked due to inappropriate or offensive language.',
      'errDuplicate': 'Duplicate comment already posted.',
      'sourcesTitle': 'References, Methodology & Disclaimer',
      'sourcesBody':
          'Assessment structure draws on general career guidance frameworks—including Holland’s RIASEC model, O*NET occupational exploration concepts, and NCDA guidance standards—alongside standard academic and vocational classifications. Results are advisory only and not 100% guaranteed due to potential error in question interpretation or response accuracy.',
    },
    AppLang.es: {
      'brandTitle': 'CareerMap',
      'brandTagline': 'Ruta Clara — Guía Académica y Profesional',
      'breadcrumb': 'Inicio / Grados, Test, Biblioteca y Comunidad',
      'navMajors': 'Grados y Rutas',
      'navQuizzes': 'Test (3)',
      'navLibrary': 'Biblioteca',
      'navComments': 'Estudiantes, Familias y Universidades',
      'heroTitle': 'Grados Universitarios, Derecho, Negocios y Oficios Prácticos',
      'heroSubtitle':
          'Guía orientativa de estilo universitario con grados y oficios prácticos, tres test de 20 preguntas cada uno, biblioteca estudiantil y foro moderado.',
      'goToQuizzesBtn': 'Iniciar los 3 Test',
      'goToLibraryBtn': 'Ver Biblioteca Estudiantil',
      'accuracyBannerTitle': 'Aviso sobre Precisión de Resultados (No Garantizados al 100%)',
      'accuracyBannerBody':
          'Los resultados y orientaciones son herramientas de apoyo para explorar opciones y no están garantizados ni son exactos al 100%. Puede existir margen de error por interpretación de preguntas, respuestas imprecisas o cambios de interés.',
      'resultDisclaimerShort':
          'Aviso: Resultado orientativo; no está garantizado ni es exacto al 100% debido a posibles errores de interpretación o respuesta.',
      'searchHint': 'Buscar carreras, negocios, contabilidad, finanzas, marketing, derecho u oficios...',
      'trackTypeLabel': 'Tipo de Ruta:',
      'typeAll': 'Todos',
      'typeUniversity': 'Grados Universitarios',
      'typePractical': 'Rutas Prácticas y Oficios',
      'selectInterest': 'Selecciona Área o Facultad:',
      'skillsLabel': 'Competencias Clave:',
      'careersLabel': 'Salidas Profesionales:',
      'resultsCount': 'Carreras y rutas mostradas:',
      'noResults': 'No se encontraron coincidencias.',
      'viewDetails': 'Asignaturas y Preparación',
      'coursesLabel': 'Asignaturas y Módulos Prácticos',
      'adviceLabel': 'Orientación y Pasos Prácticos',
      'closeBtn': 'Cerrar',
      'quizzesHeaderTitle': 'Tres Test de Orientación (20 Preguntas Cada Uno)',
      'quizzesHeaderSubtitle':
          'Elige un test. Cada uno tiene 20 preguntas y ofrece orientación con aviso de que no es exacto al 100%.',
      'quiz1Title': '1. Test de Área de Estudio (20 Preguntas)',
      'quiz1Desc':
          'Explora áreas universitarias como Informática, Salud, Ingeniería y Arquitectura, Administración, Contabilidad, Finanzas, Marketing, Derecho, Diseño, Idiomas, Psicología, Sociología y Educación.',
      'quiz2Title': '2. Test de Rutas Prácticas y Oficios (20 Preguntas)',
      'quiz2Desc':
          'Explora Bellas Artes y Artes Aplicadas, Carpintería/Electricidad/Fontanería, Costura y Agricultura Práctica.',
      'quiz3Title': '3. Test de Estilo de Trabajo y Entorno (20 Preguntas)',
      'quiz3Desc':
          'Analiza cómo resuelves problemas, gestionas tareas y trabajas en distintos entornos.',
      'startThisQuiz': 'Iniciar Test (20 Preguntas)',
      'questionOf': 'Pregunta',
      'ofWord': 'de',
      'prevQuestion': 'Anterior',
      'recommendedTitle': 'Área Sugerida y Rutas Afines',
      'scoreBreakdown': 'Recuento de Respuestas:',
      'applyFilter': 'Filtrar por Área Sugerida',
      'retakeQuiz': 'Repetir Test',
      'libraryTitle': 'Biblioteca para el Desarrollo del Estudiante',
      'librarySubtitle':
          'Libros recomendados para formar carácter, hábitos, cultura financiera, comunicación y mentalidad de crecimiento.',
      'shelfAll': 'Todos los Libros',
      'shelfHabits': 'Hábitos y Eficacia',
      'shelfFinance': 'Cultura Financiera',
      'shelfCommunication': 'Comunicación y Relaciones',
      'shelfMindset': 'Mentalidad y Propósito',
      'bookBenefitLabel': 'Aporte para el estudiante:',
      'commentsTitle': 'Comentarios de Estudiantes, Familias y Universidades',
      'commentsSubtitle':
          'Espacio moderado con filtro automático contra lenguaje ofensivo, enlaces, spam y duplicados.',
      'formRoleLabel': 'Selecciona tu perfil:',
      'roleAll': 'Todos',
      'roleStudent': 'Estudiante',
      'roleParent': 'Madre / Padre / Tutor',
      'roleUniversity': 'Universidad / Institución',
      'formTopicLabel': 'Área o carrera relacionada:',
      'formNameLabel': 'Nombre o institución:',
      'formNameHint': 'Ej.: Estudiante, Familia o Orientación Universitaria',
      'formBodyLabel': 'Comentario u observación:',
      'formBodyHint': 'Escribe tu comentario con respeto (10 a 500 caracteres)...',
      'submitCommentBtn': 'Publicar Comentario',
      'reportBtn': 'Reportar',
      'reportedMsg': 'Reportado y ocultado de la vista actual.',
      'commentSuccess': 'Comentario publicado tras pasar los filtros.',
      'errShort': 'Escribe al menos 10 caracteres.',
      'errLong': 'El texto supera el límite permitido (máx. 500 caracteres).',
      'errSpam': 'No se permiten enlaces, teléfonos ni publicidad.',
      'errProfanity': 'Comentario bloqueado por lenguaje inapropiado u ofensivo.',
      'errDuplicate': 'Comentario duplicado.',
      'sourcesTitle': 'Referencias, Metodología y Aviso Legal',
      'sourcesBody':
          'Basado en marcos generales de orientación (RIASEC, conceptos de O*NET y estándares de NCDA) y clasificaciones formativas. Los resultados son orientativos y no están garantizados al 100%.',
    },
    AppLang.fr: {
      'brandTitle': 'CareerMap',
      'brandTagline': 'Parcours Clair — Guide Académique et Professionnel',
      'breadcrumb': 'Accueil / Filières, Tests, Bibliothèque & Communauté',
      'navMajors': 'Filières & Parcours',
      'navQuizzes': 'Tests (3)',
      'navLibrary': 'Bibliothèque',
      'navComments': 'Étudiants, Parents & Universités',
      'heroTitle': 'Filières Universitaires, Droit, Gestion & Métiers Pratiques',
      'heroSubtitle':
          'Guide d’orientation universitaire réunissant cursus et métiers pratiques, trois tests de 20 questions, bibliothèque étudiante et espace modéré.',
      'goToQuizzesBtn': 'Commencer les 3 Tests',
      'goToLibraryBtn': 'Explorer la Bibliothèque',
      'accuracyBannerTitle': 'Note sur la Fiabilité des Résultats (Non Garantis à 100%)',
      'accuracyBannerBody':
          'Les résultats et conseils sont des outils d’aide à l’orientation et ne sont pas garantis ni exacts à 100%. Une marge d’erreur existe selon la compréhension des questions, la précision des réponses ou l’évolution des intérêts.',
      'resultDisclaimerShort':
          'Note : Résultat indicatif, non garanti ni exact à 100% en raison d’une marge d’erreur possible.',
      'searchHint': 'Rechercher filière, gestion, comptabilité, finance, marketing, droit ou métier...',
      'trackTypeLabel': 'Type de Parcours :',
      'typeAll': 'Tout',
      'typeUniversity': 'Filières Universitaires',
      'typePractical': 'Parcours Pratiques & Métiers',
      'selectInterest': 'Choisir Domaine ou Faculté :',
      'skillsLabel': 'Compétences Clés :',
      'careersLabel': 'Débouchés :',
      'resultsCount': 'Filières et parcours affichés :',
      'noResults': 'Aucun résultat correspondant.',
      'viewDetails': 'Cours & Préparation',
      'coursesLabel': 'Cours Types & Modules Pratiques',
      'adviceLabel': 'Conseil Académique & Étapes',
      'closeBtn': 'Fermer',
      'quizzesHeaderTitle': 'Trois Tests d’Orientation (20 Questions Chacun)',
      'quizzesHeaderSubtitle':
          'Choisissez un test de 20 questions. Les résultats restent indicatifs et non garantis à 100%.',
      'quiz1Title': '1. Test du Domaine d’Études (20 Questions)',
      'quiz1Desc':
          'Explore les filières universitaires : Informatique, Santé, Ingénierie & Architecture, Gestion, Comptabilité, Finance, Marketing, Droit, Design, Langues, Psychologie, Sociologie et Éducation.',
      'quiz2Title': '2. Test des Parcours Pratiques & Métiers (20 Questions)',
      'quiz2Desc':
          'Explore Beaux-Arts & Métiers d’Art, Menuiserie/Électricité/Plomberie, Couture et Agriculture Pratique.',
      'quiz3Title': '3. Test du Style de Travail & Environnement (20 Questions)',
      'quiz3Desc':
          'Analyse votre façon de résoudre les problèmes, d’organiser vos tâches et de travailler.',
      'startThisQuiz': 'Lancer le Test (20 Questions)',
      'questionOf': 'Question',
      'ofWord': 'sur',
      'prevQuestion': 'Précédent',
      'recommendedTitle': 'Domaine Suggéré & Parcours Associés',
      'scoreBreakdown': 'Répartition des Réponses :',
      'applyFilter': 'Filtrer par Domaine Suggéré',
      'retakeQuiz': 'Recommencer',
      'libraryTitle': 'Bibliothèque Étudiante pour la Formation de la Personnalité',
      'librarySubtitle':
          'Sélection d’ouvrages utiles aux étudiants pour structurer habitudes, culture financière, communication et état d’esprit.',
      'shelfAll': 'Tous les Livres',
      'shelfHabits': 'Habitudes & Efficacité',
      'shelfFinance': 'Culture Financière',
      'shelfCommunication': 'Communication & Relations',
      'shelfMindset': 'État d’Esprit & Sens',
      'bookBenefitLabel': 'Apport pour l’étudiant :',
      'commentsTitle': 'Commentaires des Étudiants, Parents & Universités',
      'commentsSubtitle':
          'Espace modéré doté d’un filtre contre les propos offensants, liens, indésirables et doublons.',
      'formRoleLabel': 'Choisissez votre profil :',
      'roleAll': 'Tout',
      'roleStudent': 'Étudiant(e)',
      'roleParent': 'Parent',
      'roleUniversity': 'Université / Établissement',
      'formTopicLabel': 'Domaine ou filière concernée :',
      'formNameLabel': 'Nom ou établissement :',
      'formNameHint': 'Ex. : Étudiant, Parent ou Service d’Orientation',
      'formBodyLabel': 'Commentaire ou remarque :',
      'formBodyHint': 'Rédigez votre message avec respect (10 à 500 caractères)...',
      'submitCommentBtn': 'Publier le Commentaire',
      'reportBtn': 'Signaler',
      'reportedMsg': 'Signalé et masqué de l’affichage actuel.',
      'commentSuccess': 'Commentaire publié après vérification.',
      'errShort': 'Veuillez saisir au moins 10 caractères.',
      'errLong': 'Le texte dépasse la limite autorisée (500 caractères max.).',
      'errSpam': 'Liens, numéros de téléphone et messages promotionnels interdits.',
      'errProfanity': 'Commentaire bloqué pour langage inapproprié ou offensant.',
      'errDuplicate': 'Ce commentaire a déjà été publié.',
      'sourcesTitle': 'Références, Méthodologie & Avertissement',
      'sourcesBody':
          'Fondé sur des cadres généraux d’orientation (RIASEC, notions O*NET et repères NCDA) et classifications académiques. Résultats indicatifs, non garantis à 100%.',
    },
  };

  final List<CategoryItem> categories = const [
    CategoryItem(key: 'all', labels: {AppLang.ar: 'الكل', AppLang.en: 'All', AppLang.es: 'Todos', AppLang.fr: 'Tout'}),
    CategoryItem(key: 'tech', labels: {AppLang.ar: 'التقنية والبيانات', AppLang.en: 'Tech & Data', AppLang.es: 'Tecnología y Datos', AppLang.fr: 'Tech & Données'}),
    CategoryItem(key: 'health', labels: {AppLang.ar: 'العلوم الصحية', AppLang.en: 'Health Sciences', AppLang.es: 'Ciencias de la Salud', AppLang.fr: 'Sciences de la Santé'}),
    CategoryItem(key: 'engineering', labels: {AppLang.ar: 'الهندسة والعمارة', AppLang.en: 'Engineering & Architecture', AppLang.es: 'Ingeniería y Arquitectura', AppLang.fr: 'Ingénierie & Architecture'}),
    CategoryItem(key: 'business', labels: {AppLang.ar: 'الأعمال، التمويل والمحاسبة', AppLang.en: 'Business, Finance & Accounting', AppLang.es: 'Negocios, Finanzas y Contabilidad', AppLang.fr: 'Gestion, Finance & Comptabilité'}),
    CategoryItem(key: 'law_policy', labels: {AppLang.ar: 'القانون والدراسات القانونية', AppLang.en: 'Law & Legal Studies', AppLang.es: 'Derecho y Estudios Jurídicos', AppLang.fr: 'Droit & Études Juridiques'}),
    CategoryItem(key: 'design', labels: {AppLang.ar: 'التصميم والإعلام', AppLang.en: 'Design & Media', AppLang.es: 'Diseño y Medios', AppLang.fr: 'Design & Médias'}),
    CategoryItem(key: 'humanities', labels: {AppLang.ar: 'اللغات، الإنسانيات والتربية', AppLang.en: 'Languages, Humanities & Education', AppLang.es: 'Humanidades, Idiomas y Educación', AppLang.fr: 'Langues, Sciences Humaines & Éducation'}),
    CategoryItem(key: 'crafts_agri', labels: {AppLang.ar: 'الفنون، الحرف والزراعة العملية', AppLang.en: 'Arts, Trades & Farming', AppLang.es: 'Artes, Oficios y Agricultura', AppLang.fr: 'Arts, Métiers & Agriculture'}),
  ];

  final List<CareerTrack> tracks = const [
    CareerTrack(
      categoryKey: 'business',
      isUniversityDegree: true,
      title: {
        AppLang.ar: 'إدارة الأعمال',
        AppLang.en: 'Business Administration',
        AppLang.es: 'Administración de Empresas',
        AppLang.fr: 'Administration des Affaires',
      },
      category: {
        AppLang.ar: 'الأعمال، التمويل والمحاسبة',
        AppLang.en: 'Business, Finance & Accounting',
        AppLang.es: 'Negocios, Finanzas y Contabilidad',
        AppLang.fr: 'Gestion, Finance & Comptabilité',
      },
      trackType: {
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.ar:
            'يدرس كيفية هيكلة المؤسسات وقيادتها وتشغيلها عبر الاستراتيجية، العمليات، السلوك التنظيمي، الأسواق، وتخصيص الموارد لتحقيق أداء مستدام.',
        AppLang.en:
            'Examines how organizations are structured, led, and operated across strategy, operations, human behavior, markets, and resource allocation.',
        AppLang.es:
            'Analiza cómo se estructuran, dirigen y gestionan las organizaciones en estrategia, operaciones, personas y recursos.',
        AppLang.fr:
            'Analyse la structuration, le pilotage et l’exploitation des organisations à travers la stratégie, les opérations et l’allocation des ressources.',
      },
      skills: {
        AppLang.ar: ['التقدير الاستراتيجي والتشغيلي', 'قيادة الفرق وتنظيم العمل', 'تحليل القرارات وتخصيص الموارد'],
        AppLang.en: ['Strategic & Operational Judgment', 'Organizational Leadership', 'Resource & Decision Analysis'],
        AppLang.es: ['Criterio Estratégico', 'Gestión de Equipos', 'Análisis de Decisiones'],
        AppLang.fr: ['Cadrage Stratégique', 'Animation d’Équipe', 'Analyse Décisionnelle'],
      },
      careers: {
        AppLang.ar: ['مدير أو منسق عمليات وأعمال', 'منسق استراتيجية أو مشاريع', 'مختص تطوير أعمال'],
        AppLang.en: ['Operations / Business Manager', 'Strategy / Project Coordinator', 'Business Development Specialist'],
        AppLang.es: ['Gestor de Operaciones', 'Coordinador de Estrategia', 'Desarrollo de Negocio'],
        AppLang.fr: ['Responsable Opérations', 'Coordinateur Stratégie', 'Développement d’Activité'],
      },
      courses: {
        AppLang.ar: ['أسس الإدارة والتخطيط الاستراتيجي', 'السلوك التنظيمي والقيادة', 'إدارة العمليات وسلاسل الإمداد', 'الاقتصاد الجزئي والإداري', 'أساسيات المحاسبة والتمويل', 'أخلاقيات الأعمال'],
        AppLang.en: ['Foundations of Management & Strategy', 'Organizational Behavior', 'Operations & Supply Chain', 'Managerial Economics', 'Accounting & Finance Basics', 'Business Ethics'],
        AppLang.es: ['Gestión y Estrategia', 'Comportamiento Organizacional', 'Operaciones y Suministro', 'Economía de la Empresa', 'Contabilidad Básica', 'Ética Empresarial'],
        AppLang.fr: ['Gestion & Stratégie', 'Comportement Organisationnel', 'Opérations & Supply Chain', 'Économie de l’Entreprise', 'Bases de Comptabilité', 'Éthique des Affaires'],
      },
      advice: {
        AppLang.ar:
            'اجمع بين فهم الأرقام والتكاليف وبين وضوح الكتابة والحوار، وتدرّب على تحليل الحالات العملية وإدارة مشاريع صغيرة.',
        AppLang.en:
            'Combine quantitative comfort with clear communication, and practice case analysis and small project management.',
        AppLang.es:
            'Combina rigor con los números y claridad comunicativa mediante casos prácticos y proyectos.',
        AppLang.fr:
            'Alliez rigueur chiffrée et clarté d’expression par l’étude de cas et la gestion de projets.',
      },
      icon: Icons.business_center,
    ),
    CareerTrack(
      categoryKey: 'business',
      isUniversityDegree: true,
      title: {
        AppLang.ar: 'المحاسبة',
        AppLang.en: 'Accounting',
        AppLang.es: 'Contabilidad',
        AppLang.fr: 'Comptabilité',
      },
      category: {
        AppLang.ar: 'الأعمال، التمويل والمحاسبة',
        AppLang.en: 'Business, Finance & Accounting',
        AppLang.es: 'Negocios, Finanzas y Contabilidad',
        AppLang.fr: 'Gestion, Finance & Comptabilité',
      },
      trackType: {
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.ar:
            'يركّز على قياس وتسجيل وتدقيق وعرض المعلومات المالية والإدارية وفق المعايير المحاسبية، وأصول المراجعة، وقواعد الضرائب والحوكمة المؤسسية.',
        AppLang.en:
            'Focuses on measuring, recording, auditing, and reporting financial and managerial information under accounting standards, audit, and tax rules.',
        AppLang.es:
            'Se centra en medir, registrar, auditar e informar datos financieros y de gestión conforme a normas contables y fiscales.',
        AppLang.fr:
            'Porte sur la mesure, l’enregistrement, le contrôle et la présentation de l’information financière selon les normes et la fiscalité.',
      },
      skills: {
        AppLang.ar: ['دقة القوائم المالية والسجلات', 'فهم المعايير والمراجعة والضرائب', 'تحليل التكاليف والرقابة الداخلية'],
        AppLang.en: ['Financial Statement Accuracy', 'Audit & Tax Literacy', 'Cost & Internal Control'],
        AppLang.es: ['Precisión Contable', 'Auditoría y Fiscalidad', 'Costos y Control Interno'],
        AppLang.fr: ['Rigueur Comptable', 'Audit & Fiscalité', 'Coûts & Contrôle Interne'],
      },
      careers: {
        AppLang.ar: ['محاسب مالي أو محاسب تكاليف', 'مدقق أو مراجع حسابات', 'أخصائي ضرائب أو تقارير مالية'],
        AppLang.en: ['Financial / Cost Accountant', 'Internal / External Auditor', 'Tax / Reporting Specialist'],
        AppLang.es: ['Contador Financiero / de Costos', 'Auditor Interno o Externo', 'Especialista Fiscal'],
        AppLang.fr: ['Comptable Financier / Analytique', 'Auditeur Interne / Externe', 'Spécialiste Fiscalité'],
      },
      courses: {
        AppLang.ar: ['المحاسبة المالية والتقارير المالية', 'محاسبة التكاليف والمحاسبة الإدارية', 'المحاسبة المتوسطة والمتقدمة', 'أصول المراجعة والتدقيق', 'الضرائب والالتزام التنظيمي', 'نظم المعلومات المحاسبية'],
        AppLang.en: ['Financial Accounting', 'Cost & Managerial Accounting', 'Intermediate Accounting', 'Auditing Principles', 'Taxation', 'Accounting Information Systems'],
        AppLang.es: ['Contabilidad Financiera', 'Contabilidad de Costos', 'Contabilidad Intermedia', 'Auditoría', 'Fiscalidad', 'Sistemas Contables'],
        AppLang.fr: ['Comptabilité Financière', 'Comptabilité de Gestion', 'Comptabilité Approfondie', 'Audit des Comptes', 'Fiscalité', 'Systèmes d’Information Comptable'],
      },
      advice: {
        AppLang.ar:
            'افهم المنطق وراء القواعد المحاسبية ولا تكتفِ بالحفظ الآلي للقيود، واحرص على الدقة والنزاهة والصبر في المطابقة.',
        AppLang.en:
            'Understand the logic behind accounting rules rather than memorizing entries mechanically, and cultivate accuracy and integrity.',
        AppLang.es:
            'Comprende la lógica detrás de cada norma contable en lugar de memorizar asientos, cuidando siempre la precisión.',
        AppLang.fr:
            'Comprenez la logique des normes plutôt que de mémoriser mécaniquement, avec rigueur et probité.',
      },
      icon: Icons.calculate,
    ),
    CareerTrack(
      categoryKey: 'business',
      isUniversityDegree: true,
      title: {
        AppLang.ar: 'التمويل',
        AppLang.en: 'Finance',
        AppLang.es: 'Finanzas',
        AppLang.fr: 'Finance',
      },
      category: {
        AppLang.ar: 'الأعمال، التمويل والمحاسبة',
        AppLang.en: 'Business, Finance & Accounting',
        AppLang.es: 'Negocios, Finanzas y Contabilidad',
        AppLang.fr: 'Gestion, Finance & Comptabilité',
      },
      trackType: {
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.ar:
            'يدرس كيفية تخصيص رأس المال عبر الزمن لدى الأفراد والشركات والمؤسسات، وتقييم العائد والمخاطر، وتقويم الأصول والمشاريع، وإدارة التمويل والأسواق المالية.',
        AppLang.en:
            'Studies how capital is allocated over time, risk and return are evaluated, assets and projects are valued, and financial markets operate.',
        AppLang.es:
            'Estudia cómo se asigna el capital en el tiempo, se evalúan riesgo y rentabilidad, se valoran activos y funcionan los mercados.',
        AppLang.fr:
            'Étudie l’allocation du capital dans le temps, l’arbitrage risque-rendement, l’évaluation d’actifs et les marchés financiers.',
      },
      skills: {
        AppLang.ar: ['التقييم والنمذجة المالية', 'تحليل المخاطر والعائد ورأس المال', 'التفكير الكمي والاقتصادي'],
        AppLang.en: ['Valuation & Financial Modeling', 'Risk & Capital Analysis', 'Quantitative Reasoning'],
        AppLang.es: ['Valoración y Modelado', 'Análisis de Riesgo y Capital', 'Razonamiento Cuantitativo'],
        AppLang.fr: ['Évaluation & Modélisation', 'Analyse du Risque & du Capital', 'Raisonnement Quantitatif'],
      },
      careers: {
        AppLang.ar: ['محلل مالي أو تمويل مؤسسي', 'محلل استثمار أو ائتمان ومخاطر', 'مختص خزينة أو محافظ مالية'],
        AppLang.en: ['Financial / Corporate Analyst', 'Investment / Risk Analyst', 'Treasury Specialist'],
        AppLang.es: ['Analista Financiero', 'Analista de Inversiones o Riesgo', 'Especialista en Tesorería'],
        AppLang.fr: ['Analyste Financier', 'Analyste Investissement / Risques', 'Chargé de Trésorerie'],
      },
      courses: {
        AppLang.ar: ['التمويل المؤسسي وموازنة رأس المال', 'الاستثمار وتقييم الأصول', 'الأسواق والمؤسسات المالية', 'إدارة المخاطر المالية', 'النمذجة المالية والأساليب الكمية', 'الاقتصاد الجزئي والكلي'],
        AppLang.en: ['Corporate Finance', 'Investments & Valuation', 'Financial Markets', 'Financial Risk Management', 'Financial Modeling', 'Micro & Macroeconomics'],
        AppLang.es: ['Finanzas Corporativas', 'Inversiones y Valoración', 'Mercados Financieros', 'Gestión de Riesgo', 'Modelado Financiero', 'Economía'],
        AppLang.fr: ['Finance d’Entreprise', 'Investissements & Évaluation', 'Marchés Financiers', 'Gestion des Risques', 'Modélisation Financière', 'Économie'],
      },
      advice: {
        AppLang.ar:
            'أتقن القيمة الزمنية للنقود والتدفقات النقدية والجداول الحسابية، ووازن دائماً بين المخاطر والسيولة وبين العائد المتوقع.',
        AppLang.en:
            'Master time value of money, cash flows, and spreadsheets, and always weigh downside risk and liquidity against return.',
        AppLang.es:
            'Domina valor temporal del dinero, flujos de caja y hojas de cálculo, evaluando siempre riesgo y liquidez.',
        AppLang.fr:
            'Maîtrisez valeur temps de l’argent, flux de trésorerie et tableurs en pesant toujours risques et liquidité.',
      },
      icon: Icons.trending_up,
    ),
    CareerTrack(
      categoryKey: 'business',
      isUniversityDegree: true,
      title: {
        AppLang.ar: 'التسويق',
        AppLang.en: 'Marketing',
        AppLang.es: 'Marketing',
        AppLang.fr: 'Marketing',
      },
      category: {
        AppLang.ar: 'الأعمال، التمويل والمحاسبة',
        AppLang.en: 'Business, Finance & Accounting',
        AppLang.es: 'Negocios, Finanzas y Contabilidad',
        AppLang.fr: 'Gestion, Finance & Comptabilité',
      },
      trackType: {
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.ar:
            'يدرس كيف تفهم المؤسسات احتياجات العملاء وسلوكهم، وتحدّد تموضع منتجاتها أو خدماتها، وتصوغ القيمة المقدّمة، وتتواصل عبر القنوات، وتقيس الأداء في السوق.',
        AppLang.en:
            'Studies how organizations understand customer needs and behavior, position offerings, communicate value, and measure market performance.',
        AppLang.es:
            'Estudia cómo las organizaciones comprenden a los clientes, posicionan su oferta, comunican valor y miden resultados de mercado.',
        AppLang.fr:
            'Étudie la compréhension des besoins clients, le positionnement de l’offre, la communication de valeur et l’analyse des résultats.',
      },
      skills: {
        AppLang.ar: ['أبحاث المستهلك والسوق', 'تحديد التموضع وصياغة الرسائل', 'تحليل الحملات ومؤشرات الأداء'],
        AppLang.en: ['Consumer & Market Research', 'Brand Positioning', 'Campaign & Funnel Analytics'],
        AppLang.es: ['Investigación de Mercado', 'Posicionamiento de Marca', 'Analítica de Campañas'],
        AppLang.fr: ['Études Client & Marché', 'Positionnement de Marque', 'Analyse des Performances'],
      },
      careers: {
        AppLang.ar: ['أخصائي تسويق أو علامة تجارية', 'محلل أبحاث سوق أو نمو', 'منسق تسويق رقمي أو اتصالات'],
        AppLang.en: ['Marketing / Brand Specialist', 'Market Research Analyst', 'Digital Marketing Coordinator'],
        AppLang.es: ['Especialista en Marketing', 'Analista de Mercado', 'Coordinador de Marketing Digital'],
        AppLang.fr: ['Spécialiste Marketing', 'Analyste Marché', 'Coordinateur Marketing Digital'],
      },
      courses: {
        AppLang.ar: ['مبادئ التسويق وصناعة القيمة', 'سلوك المستهلك واتخاذ القرار', 'أبحاث السوق وتحليل البيانات', 'استراتيجية العلامة التجارية والتموضع', 'قنوات الاتصال والتسويق الرقمي', 'تحليلات التسويق والتسعير'],
        AppLang.en: ['Principles of Marketing', 'Consumer Behavior', 'Market Research', 'Brand Strategy', 'Digital Marketing Channels', 'Marketing Analytics & Pricing'],
        AppLang.es: ['Principios de Marketing', 'Comportamiento del Consumidor', 'Investigación de Mercados', 'Estrategia de Marca', 'Marketing Digital', 'Analítica y Precios'],
        AppLang.fr: ['Principes du Marketing', 'Comportement du Consommateur', 'Études de Marché', 'Stratégie de Marque', 'Marketing Digital', 'Analytique & Tarification'],
      },
      advice: {
        AppLang.ar:
            'اجعل التسويق قائماً على فهم حاجة حقيقية لدى العميل وقيمة واضحة لا على الشعارات وحدها، واجمع بين الأرقام والملاحظات النوعية.',
        AppLang.en:
            'Ground marketing in genuine customer needs and clear value rather than slogans alone, combining metrics with qualitative feedback.',
        AppLang.es:
            'Basa el marketing en necesidades reales y valor claro, combinando métricas con observaciones cualitativas.',
        AppLang.fr:
            'Ancrez le marketing dans des besoins réels et une valeur claire en croisant chiffres et retours qualitatifs.',
      },
      icon: Icons.campaign,
    ),
    CareerTrack(
      categoryKey: 'law_policy',
      isUniversityDegree: true,
      title: {
        AppLang.ar: 'القانون',
        AppLang.en: 'Law',
        AppLang.es: 'Derecho',
        AppLang.fr: 'Droit',
      },
      category: {
        AppLang.ar: 'القانون والدراسات القانونية',
        AppLang.en: 'Law & Legal Studies',
        AppLang.es: 'Derecho y Estudios Jurídicos',
        AppLang.fr: 'Droit & Études Juridiques',
      },
      trackType: {
        AppLang.ar: 'تخصص أكاديمي جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      summary: {
        AppLang.ar:
            'يدرس الأنظمة القانونية، النصوص التشريعية، الحقوق والالتزامات، العقود، والتفكير القانوني لفهم كيفية تنظيم السلوك وحل المنازعات وحماية الحقوق.',
        AppLang.en:
            'Examines legal systems, statutes, rights, obligations, contracts, and legal reasoning to understand how rules govern conduct and resolve disputes.',
        AppLang.es:
            'Estudia ordenamientos jurídicos, normas, derechos, obligaciones, contratos y razonamiento legal para analizar cómo se regulan conductas.',
        AppLang.fr:
            'Étudie les systèmes juridiques, les textes, les droits, les obligations, les contrats et le raisonnement juridique.',
      },
      skills: {
        AppLang.ar: ['تحليل النصوص والسوابق القانونية', 'الصياغة القانونية وبناء الحجج', 'الربط المنظم بين الوقائع والقاعدة'],
        AppLang.en: ['Statutory & Case Analysis', 'Legal Writing & Argumentation', 'Fact-to-Rule Reasoning'],
        AppLang.es: ['Análisis Normativo', 'Redacción Jurídica', 'Razonamiento de Hechos y Normas'],
        AppLang.fr: ['Analyse des Textes', 'Rédaction Juridique', 'Qualification des Faits'],
      },
      careers: {
        AppLang.ar: ['مستشار قانوني', 'مختص عقود أو التزام قانوني', 'باحث قانوني أو محامٍ (وفق الضوابط المحلية)'],
        AppLang.en: ['Legal Advisor', 'Contract / Compliance Specialist', 'Legal Researcher / Lawyer (per local rules)'],
        AppLang.es: ['Asesor Jurídico', 'Especialista en Contratos', 'Investigador Jurídico / Abogado'],
        AppLang.fr: ['Conseiller Juridique', 'Spécialiste Contrats / Conformité', 'Juriste / Chercheur'],
      },
      courses: {
        AppLang.ar: ['مقدمة في القانون والمنهجية القانونية', 'القانون الدستوري والقانون الإداري', 'القانون المدني والعقود والالتزامات', 'القانون التجاري وقانون الشركات', 'القانون الجزائي والإجراءات', 'البحث القانوني والصياغة والإثبات'],
        AppLang.en: ['Introduction to Law', 'Constitutional & Administrative Law', 'Civil Law & Contracts', 'Commercial & Corporate Law', 'Criminal Law & Procedure', 'Legal Research & Writing'],
        AppLang.es: ['Introducción al Derecho', 'Derecho Constitucional y Administrativo', 'Derecho Civil y Contratos', 'Derecho Mercantil', 'Derecho Penal y Procesal', 'Investigación y Redacción'],
        AppLang.fr: ['Introduction au Droit', 'Droit Constitutionnel & Administratif', 'Droit Civil & Contrats', 'Droit Commercial & Sociétés', 'Droit Pénal & Procédure', 'Recherche & Rédaction Juridiques'],
      },
      advice: {
        AppLang.ar:
            'نمِّ عادة القراءة الدقيقة لكل لفظ وقيد داخل النص القانوني، وتدرّب على ترتيب الحجج بموضوعية مع مراعاة اختلاف الأنظمة والقوانين المحلية.',
        AppLang.en:
            'Cultivate careful reading of every word and condition in legal texts, and note that legal systems and licensing rules vary by jurisdiction.',
        AppLang.es:
            'Cultiva la lectura minuciosa de cada término y condición, considerando que las normas y habilitaciones varían según el país.',
        AppLang.fr:
            'Cultivez la lecture attentive de chaque notion et condition, en gardant à l’esprit que le cadre juridique varie selon les pays.',
      },
      icon: Icons.gavel,
    ),
    CareerTrack(
      categoryKey: 'tech',
      isUniversityDegree: true,
      title: {
        AppLang.ar: 'علوم الحاسب والذكاء الاصطناعي',
        AppLang.en: 'Computer Science & Artificial Intelligence',
        AppLang.es: 'Ciencias de la Computación e IA',
        AppLang.fr: 'Informatique et Intelligence Artificielle',
      },
      category: { AppLang.ar: 'التقنية والبيانات', AppLang.en: 'Tech & Data', AppLang.es: 'Tecnología y Datos', AppLang.fr: 'Tech & Données' },
      trackType: { AppLang.ar: 'تخصص أكاديمي جامعي', AppLang.en: 'University Degree', AppLang.es: 'Grado Universitario', AppLang.fr: 'Filière Universitaire' },
      summary: {
        AppLang.ar: 'يركّز على أسس الحوسبة، الخوارزميات، هياكل البيانات، النظم البرمجية، وتعلّم الآلة؛ لتمكين الطالب من صياغة المشكلات بمنهج تحليلي وبناء أنظمة موثوقة.',
        AppLang.en: 'Concentrates on computation foundations, algorithms, data structures, software systems, and machine intelligence.',
        AppLang.es: 'Se centra en fundamentos de computación, algoritmos, estructuras de datos, software e inteligencia artificial.',
        AppLang.fr: 'Porte sur les fondements de l’informatique, l’algorithmique, les structures de données, les systèmes logiciels et l’IA.',
      },
      skills: {
        AppLang.ar: ['التفكير الخوارزمي والمنطقي', 'تصميم البرمجيات والبرمجة', 'فهم البيانات والأسس الإحصائية'],
        AppLang.en: ['Algorithmic Reasoning', 'Software Design & Coding', 'Data Literacy'],
        AppLang.es: ['Razonamiento Algorítmico', 'Programación', 'Análisis de Datos'],
        AppLang.fr: ['Raisonnement Algorithmique', 'Conception Logicielle', 'Analyse de Données'],
      },
      careers: {
        AppLang.ar: ['مهندس برمجيات أو أنظمة', 'مختص تعلّم آلة أو بيانات', 'مطور تطبيقات'],
        AppLang.en: ['Software Engineer', 'ML / Data Specialist', 'Application Developer'],
        AppLang.es: ['Ingeniero de Software', 'Especialista en IA / Datos', 'Desarrollador'],
        AppLang.fr: ['Ingénieur Logiciel', 'Spécialiste IA / Données', 'Développeur'],
      },
      courses: {
        AppLang.ar: ['مقدمة في البرمجة', 'هياكل البيانات والخوارزميات', 'تنظيم الحاسوب ونظم التشغيل', 'قواعد البيانات', 'الرياضيات المتقطعة والجبر الخطي', 'تعلّم الآلة وهندسة البرمجيات'],
        AppLang.en: ['Programming Fundamentals', 'Data Structures & Algorithms', 'Operating Systems', 'Database Systems', 'Discrete Math & Linear Algebra', 'Machine Learning'],
        AppLang.es: ['Programación', 'Estructuras de Datos', 'Sistemas Operativos', 'Bases de Datos', 'Matemática Discreta', 'Aprendizaje Automático'],
        AppLang.fr: ['Programmation', 'Structures de Données', 'Systèmes d’Exploitation', 'Bases de Données', 'Maths Discrètes & Algèbre', 'Apprentissage Automatique'],
      },
      advice: {
        AppLang.ar: 'ابدأ بلغة واضحة مثل Python وركّز على تقسيم المشكلة واختبار الحلول وبناء مشاريع عملية صغيرة.',
        AppLang.en: 'Start with a clear language like Python, focus on problem decomposition and testing, and build small projects.',
        AppLang.es: 'Empieza con Python, céntrate en descomponer problemas y probar casos, y haz proyectos pequeños.',
        AppLang.fr: 'Commencez par Python, entraînez-vous à décomposer les problèmes et testez vos solutions sur de petits projets.',
      },
      icon: Icons.computer,
    ),
    CareerTrack(
      categoryKey: 'health',
      isUniversityDegree: true,
      title: {
        AppLang.ar: 'الطب والعلوم الصحية',
        AppLang.en: 'Medicine & Health Sciences',
        AppLang.es: 'Medicina y Ciencias de la Salud',
        AppLang.fr: 'Médecine et Sciences de la Santé',
      },
      category: { AppLang.ar: 'العلوم الصحية', AppLang.en: 'Health Sciences', AppLang.es: 'Ciencias de la Salud', AppLang.fr: 'Sciences de la Santé' },
      trackType: { AppLang.ar: 'تخصص أكاديمي جامعي', AppLang.en: 'University Degree', AppLang.es: 'Grado Universitario', AppLang.fr: 'Cursus Universitaire' },
      summary: {
        AppLang.ar: 'يجمع بين العلوم الحيوية الطبية، التشريح ووظائف الأعضاء، التفكير السريري، والرعاية المرتكزة على المريض لفهم الصحة والمرض والوقاية.',
        AppLang.en: 'Integrates biomedical sciences, anatomy and physiology, clinical reasoning, and patient-centered care.',
        AppLang.es: 'Integra ciencias biomédicas, anatomía y fisiología, razonamiento clínico y atención al paciente.',
        AppLang.fr: 'Associe sciences biomédicales, anatomie et physiologie, raisonnement clinique et soin du patient.',
      },
      skills: {
        AppLang.ar: ['التفكير الحيوي والسريري', 'الدقة والملاحظة والالتزام الأخلاقي', 'التواصل الواضح مع المرضى'],
        AppLang.en: ['Clinical Reasoning', 'Careful Observation & Ethics', 'Patient Communication'],
        AppLang.es: ['Razonamiento Clínico', 'Observación y Ética', 'Comunicación Clínica'],
        AppLang.fr: ['Raisonnement Clinique', 'Observation & Éthique', 'Communication'],
      },
      careers: {
        AppLang.ar: ['طبيب أو ممارس سريري (وفق التخصص)', 'باحث في العلوم الطبية أو الصحة العامة', 'أخصائي صحي'],
        AppLang.en: ['Physician / Clinician', 'Biomedical / Public Health Researcher', 'Health Specialist'],
        AppLang.es: ['Médico / Clínico', 'Investigador Biomédico', 'Especialista Sanitario'],
        AppLang.fr: ['Médecin / Clinicien', 'Chercheur Biomédical', 'Spécialiste de Santé'],
      },
      courses: {
        AppLang.ar: ['علم التشريح وعلم الأجنة', 'علم وظائف الأعضاء والكيمياء الحيوية', 'الأحياء الدقيقة والمناعة وعلم الأمراض', 'علم الأدوية', 'المهارات السريرية', 'الطب المبني على الدليل والأخلاقيات'],
        AppLang.en: ['Human Anatomy', 'Physiology & Biochemistry', 'Microbiology & Pathology', 'Pharmacology', 'Clinical Methods', 'Evidence-Based Medicine & Ethics'],
        AppLang.es: ['Anatomía Humana', 'Fisiología y Bioquímica', 'Microbiología y Patología', 'Farmacología', 'Habilidades Clínicas', 'Medicina Basada en Evidencia'],
        AppLang.fr: ['Anatomie Humaine', 'Physiologie & Biochimie', 'Microbiologie & Pathologie', 'Pharmacologie', 'Méthodes Cliniques', 'Médecine Fondée sur les Preuves'],
      },
      advice: {
        AppLang.ar: 'تعامل مع الدراسة الطبية كالتزام علمي وإنساني طويل النفس مع مراجعة مستمرة للأحياء والكيمياء والحفاظ على التوازن.',
        AppLang.en: 'Approach medical study with steady weekly review in biology and chemistry and sustainable rest habits.',
        AppLang.es: 'Mantén hábitos constantes de estudio en ciencias básicas y cuida tu equilibrio personal.',
        AppLang.fr: 'Gardez un rythme régulier en sciences fondamentales et préservez votre équilibre.',
      },
      icon: Icons.medical_services,
    ),
    CareerTrack(
      categoryKey: 'health',
      isUniversityDegree: true,
      title: {
        AppLang.ar: 'الصيدلة والتقنية الحيوية',
        AppLang.en: 'Pharmacy & Biotechnology',
        AppLang.es: 'Farmacia y Biotecnología',
        AppLang.fr: 'Pharmacie et Biotechnologie',
      },
      category: { AppLang.ar: 'العلوم الصحية', AppLang.en: 'Health Sciences', AppLang.es: 'Ciencias de la Salud', AppLang.fr: 'Sciences de la Santé' },
      trackType: { AppLang.ar: 'تخصص أكاديمي جامعي', AppLang.en: 'University Degree', AppLang.es: 'Grado Universitario', AppLang.fr: 'Cursus Universitaire' },
      summary: {
        AppLang.ar: 'يركّز على الكيمياء الدوائية والتحليلية، البيولوجيا الجزيئية، تركيب الأشكال الدوائية، سلامة العلاج، والبحث المخبري الحيوي.',
        AppLang.en: 'Focuses on medicinal and analytical chemistry, molecular biology, drug formulation, safe therapy, and lab research.',
        AppLang.es: 'Se centra en química farmacéutica y analítica, biología molecular, formulación y seguridad terapéutica.',
        AppLang.fr: 'Porte sur la chimie analytique et médicinale, la biologie moléculaire, la formulation et la sécurité.',
      },
      skills: {
        AppLang.ar: ['فهم الكيمياء والعلوم الجزيئية', 'الدقة والمنهجية في المختبر', 'إرشاد الاستخدام الآمن للدواء'],
        AppLang.en: ['Chemical & Molecular Literacy', 'Lab Precision', 'Medication Safety Guidance'],
        AppLang.es: ['Química y Biología Molecular', 'Precisión de Laboratorio', 'Seguridad Terapéutica'],
        AppLang.fr: ['Chimie & Biologie Moléculaire', 'Rigueur au Laboratoire', 'Bon Usage du Médicament'],
      },
      careers: {
        AppLang.ar: ['صيدلي (سريري أو مجتمعي)', 'باحث أو محلل في التقنية الحيوية', 'أخصائي جودة وسلامة دوائية'],
        AppLang.en: ['Pharmacist', 'Biotechnology Researcher', 'Quality & Drug Safety Specialist'],
        AppLang.es: ['Farmacéutico', 'Investigador en Biotecnología', 'Especialista en Calidad'],
        AppLang.fr: ['Pharmacien', 'Chercheur en Biotechnologie', 'Spécialiste Qualité'],
      },
      courses: {
        AppLang.ar: ['الكيمياء العضوية والدوائية', 'التحليل الصيدلاني والأجهزة', 'البيولوجيا الجزيئية والخلوية', 'علم الأدوية والعلاج الدوائي', 'الصيدلانيات', 'التقنية الحيوية وضمان الجودة'],
        AppLang.en: ['Medicinal Chemistry', 'Pharmaceutical Analysis', 'Molecular Biology', 'Pharmacology', 'Pharmaceutics', 'Biotechnology & Quality'],
        AppLang.es: ['Química Farmacéutica', 'Análisis Farmacéutico', 'Biología Molecular', 'Farmacología', 'Tecnología Farmacéutica', 'Biotecnología'],
        AppLang.fr: ['Chimie Médicinale', 'Analyse Pharmaceutique', 'Biologie Moléculaire', 'Pharmacologie', 'Pharmacie Galénique', 'Biotechnologie'],
      },
      advice: {
        AppLang.ar: 'قوِّ فهمك للكيمياء والحسابات المخبرية فالدقة في الوحدات والتراكيز والتداخلات أساسية.',
        AppLang.en: 'Strengthen chemistry and quantitative lab calculations; accuracy in units and dosages is vital.',
        AppLang.es: 'Refuerza química y cálculos de laboratorio; la precisión en dosis y unidades es esencial.',
        AppLang.fr: 'Renforcez chimie et calculs de laboratoire ; la rigueur sur les dosages est indispensable.',
      },
      icon: Icons.biotech,
    ),
    CareerTrack(
      categoryKey: 'engineering',
      isUniversityDegree: true,
      title: {
        AppLang.ar: 'الهندسة الكهربائية',
        AppLang.en: 'Electrical Engineering',
        AppLang.es: 'Ingeniería Eléctrica',
        AppLang.fr: 'Génie Électrique',
      },
      category: { AppLang.ar: 'الهندسة والعمارة', AppLang.en: 'Engineering & Architecture', AppLang.es: 'Ingeniería y Arquitectura', AppLang.fr: 'Ingénierie & Architecture' },
      trackType: { AppLang.ar: 'تخصص هندسي جامعي', AppLang.en: 'University Engineering Degree', AppLang.es: 'Ingeniería Universitaria', AppLang.fr: 'Filière d’Ingénierie' },
      summary: {
        AppLang.ar: 'يطبّق الرياضيات والكهرومغناطيسية ونظرية الدوائر في توليد ونقل الطاقة الكهربائية، الإلكترونيات، أنظمة التحكم، ومعالجة الإشارات.',
        AppLang.en: 'Applies mathematics, electromagnetism, and circuit theory to power systems, electronics, control, and signals.',
        AppLang.es: 'Aplica matemáticas, electromagnetismo y circuitos a potencia eléctrica, electrónica, control y señales.',
        AppLang.fr: 'Applique mathématiques, électromagnétisme et circuits à l’énergie, l’électronique, l’automatique et le signal.',
      },
      skills: {
        AppLang.ar: ['التحليل الرياضي وتحليل الدوائر', 'تصميم الأنظمة الكهرومغناطيسية', 'السلامة والفحص الهندسي'],
        AppLang.en: ['Circuit & Math Analysis', 'System Design', 'Engineering Safety'],
        AppLang.es: ['Análisis de Circuitos', 'Diseño de Sistemas', 'Seguridad Técnica'],
        AppLang.fr: ['Analyse de Circuits', 'Conception de Systèmes', 'Sécurité Technique'],
      },
      careers: {
        AppLang.ar: ['مهندس كهربائي أو أنظمة طاقة', 'مهندس إلكترونيات أو تحكم', 'مهندس شبكات أو إشارات'],
        AppLang.en: ['Electrical / Power Engineer', 'Electronics / Control Engineer', 'Grid / Signal Engineer'],
        AppLang.es: ['Ingeniero Eléctrico / Potencia', 'Ingeniero Electrónico / Control', 'Ingeniero de Redes'],
        AppLang.fr: ['Ingénieur Électricien / Réseaux', 'Ingénieur Électronique / Contrôle', 'Ingénieur Signaux'],
      },
      courses: {
        AppLang.ar: ['التفاضل والتكامل والمعادلات التفاضلية', 'الدوائر الكهربائية ونظرية الشبكات', 'المجالات الكهرومغناطيسية والموجات', 'الإلكترونيات التماثلية والرقمية', 'الإشارات والتحكم الآلي', 'الآلات الكهربائية وأنظمة القوى'],
        AppLang.en: ['Calculus & Differential Equations', 'Electric Circuits', 'Electromagnetics', 'Analog & Digital Electronics', 'Signals & Control', 'Power Systems'],
        AppLang.es: ['Cálculo y Ecuaciones Diferenciales', 'Circuitos Eléctricos', 'Electromagnetismo', 'Electrónica', 'Señales y Control', 'Sistemas de Potencia'],
        AppLang.fr: ['Calcul & Équations Différentielles', 'Circuits Électriques', 'Électromagnétisme', 'Électronique', 'Signaux & Automatique', 'Réseaux de Puissance'],
      },
      advice: {
        AppLang.ar: 'قوِّ أساسك في الرياضيات والفيزياء وقوانين الدوائر، وفرّق بين الهندسة الكهربائية وأعمال التمديد الحرفية.',
        AppLang.en: 'Build strong foundations in calculus, physics, and circuit laws, and distinguish system engineering from trade wiring.',
        AppLang.es: 'Refuerza cálculo, física y circuitos, distinguiendo ingeniería eléctrica del oficio de instalación.',
        AppLang.fr: 'Consolidez calcul, physique et circuits en distinguant ingénierie et métier d’installation.',
      },
      icon: Icons.bolt,
    ),
    CareerTrack(
      categoryKey: 'engineering',
      isUniversityDegree: true,
      title: {
        AppLang.ar: 'الهندسة المعمارية',
        AppLang.en: 'Architecture',
        AppLang.es: 'Arquitectura',
        AppLang.fr: 'Architecture',
      },
      category: { AppLang.ar: 'الهندسة والعمارة', AppLang.en: 'Engineering & Architecture', AppLang.es: 'Ingeniería y Arquitectura', AppLang.fr: 'Ingénierie & Architecture' },
      trackType: { AppLang.ar: 'تخصص أكاديمي جامعي', AppLang.en: 'University Degree', AppLang.es: 'Grado Universitario', AppLang.fr: 'Cursus Universitaire' },
      summary: {
        AppLang.ar: 'يجمع بين التصميم الفراغي، النظرية المعمارية، المبادئ الإنشائية، مواد البناء، والأداء البيئي لتشكيل المباني والفراغات العمرانية بما يخدم الإنسان.',
        AppLang.en: 'Combines spatial design, architectural theory, structural principles, materials, and environmental performance.',
        AppLang.es: 'Combina diseño espacial, teoría arquitectónica, estructuras, materiales y entorno para proyectar espacios.',
        AppLang.fr: 'Associe conception spatiale, théorie architecturale, structures, matériaux et environnement.',
      },
      skills: {
        AppLang.ar: ['التصميم الفراغي والمعماري', 'الرسم اليدوي والرقمي والنمذجة', 'الوعي الإنشائي والبيئي'],
        AppLang.en: ['Spatial Design', 'Sketching, CAD & 3D Modeling', 'Structural & Environmental Judgment'],
        AppLang.es: ['Diseño Espacial', 'Dibujo y Modelado 3D', 'Criterio Constructivo'],
        AppLang.fr: ['Conception Spatiale', 'Dessin & Modélisation 3D', 'Culture Constructive'],
      },
      careers: {
        AppLang.ar: ['مهندس معماري', 'مختص تصميم عمراني أو فراغي', 'مصمم ومستشار معماري'],
        AppLang.en: ['Architect', 'Urban / Spatial Designer', 'Architectural Consultant'],
        AppLang.es: ['Arquitecto', 'Diseñador Urbano', 'Consultor Arquitectónico'],
        AppLang.fr: ['Architecte', 'Spécialiste d’Aménagement', 'Concepteur Architectural'],
      },
      courses: {
        AppLang.ar: ['استوديو التصميم المعماري', 'تاريخ ونظريات العمارة', 'إنشاء المباني ومواد البناء', 'المنشآت والأنظمة الإنشائية', 'البيئة والإضاءة الطبيعية', 'الرسم المعماري والنمذجة'],
        AppLang.en: ['Architectural Design Studio', 'Architectural History & Theory', 'Building Construction & Materials', 'Structures', 'Environmental Systems & Daylight', 'CAD & Modeling'],
        AppLang.es: ['Taller de Proyecto', 'Historia y Teoría', 'Construcción y Materiales', 'Estructuras', 'Iluminación y Clima', 'Dibujo y Modelado'],
        AppLang.fr: ['Atelier de Projet', 'Histoire & Théorie', 'Construction & Matériaux', 'Structures', 'Lumière & Environnement', 'Dessin & Modélisation'],
      },
      advice: {
        AppLang.ar: 'تدرّب على الرسم اليدوي وادرس أثر الإضاءة والمقياس والخامات في الفراغ وتقبّل المراجعة المستمرة للمسودات.',
        AppLang.en: 'Practice freehand sketching, study how light, scale, and materials shape space, and welcome iterative critique.',
        AppLang.es: 'Practica el dibujo a mano, observa luz, escala y materiales, y acepta la revisión continua del taller.',
        AppLang.fr: 'Pratiquez le croquis à main levée, observez lumière, échelle et matière, et accueillez l’itération.',
      },
      icon: Icons.architecture,
    ),
    CareerTrack(
      categoryKey: 'engineering',
      isUniversityDegree: true,
      title: {
        AppLang.ar: 'الهندسة الزراعية والبيئية',
        AppLang.en: 'Agricultural & Environmental Engineering',
        AppLang.es: 'Ingeniería Agrícola y Ambiental',
