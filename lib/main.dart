import 'package:flutter/material.dart';

void main() {
  runApp(const CareerMapApp());
}

enum AppLang { ar, en, es, fr }

enum QuizType { academic, crafts, workStyle }

enum CommentRole { student, parent, university }

class CareerMapApp extends StatefulWidget {
  const CareerMapApp({super.key});

  @override
  State<CareerMapApp> createState() => _CareerMapAppState();
}

class _CareerMapAppState extends State<CareerMapApp> {
  AppLang _lang = AppLang.ar;

  @override
  Widget build(BuildContext context) {
    final bool isRtl = _lang == AppLang.ar;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: MaterialApp(
        title: 'CareerMap — مساري واضح',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF0F294A),
            primary: const Color(0xFF0F294A),
            secondary: const Color(0xFF1D4ED8),
            surface: const Color(0xFFF8FAFC),
          ),
          scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        ),
        home: CareerHomePage(
          currentLang: _lang,
          onSelectLanguage: (AppLang selected) {
            setState(() {
              _lang = selected;
            });
          },
        ),
      ),
    );
  }
}

class CareerTrack {
  final String id;
  final String categoryKey;
  final bool isUniversityDegree;
  final Map<AppLang, String> trackType;
  final Map<AppLang, String> title;
  final Map<AppLang, String> category;
  final Map<AppLang, String> summary;
  final Map<AppLang, List<String>> skills;
  final Map<AppLang, List<String>> careers;
  final Map<AppLang, List<String>> courses;
  final Map<AppLang, String> advice;
  final IconData icon;

  const CareerTrack({
    required this.id,
    required this.categoryKey,
    required this.isUniversityDegree,
    required this.trackType,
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

class CategoryFilter {
  final String key;
  final Map<AppLang, String> labels;

  const CategoryFilter({required this.key, required this.labels});
}

class LibraryBook {
  final String id;
  final String shelfKey;
  final Map<AppLang, String> shelfLabel;
  final Map<AppLang, String> title;
  final Map<AppLang, String> author;
  final Map<AppLang, String> benefit;
  final IconData icon;

  const LibraryBook({
    required this.id,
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

class QuizOption {
  final String targetKey;
  final Map<AppLang, String> text;

  const QuizOption({required this.targetKey, required this.text});
}

class QuizQuestion {
  final Map<AppLang, String> question;
  final List<QuizOption> options;

  const QuizQuestion({required this.question, required this.options});
}

class CareerHomePage extends StatefulWidget {
  final AppLang currentLang;
  final ValueChanged<AppLang> onSelectLanguage;

  const CareerHomePage({
    super.key,
    required this.currentLang,
    required this.onSelectLanguage,
  });

  @override
  State<CareerHomePage> createState() => _CareerHomePageState();
}

class _CareerHomePageState extends State<CareerHomePage> {
  static const Color navyPrimary = Color(0xFF0F294A);
  static const Color navySecondary = Color(0xFF1D4ED8);
  static const Color goldAccent = Color(0xFFC59B27);
  static const Color surfaceTint = Color(0xFFF1F5F9);

  int activeNavIndex = 0;
  String selectedCategoryKey = 'all';
  String trackKindFilter = 'all';
  String searchQuery = '';
  String selectedShelfKey = 'all';

  CommentRole selectedCommentRole = CommentRole.student;
  String selectedCommentTopic = 'general';
  String commentRoleFilter = 'all';
  final Set<String> _reportedCommentIds = {};

  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _commentAuthorController = TextEditingController();
  final TextEditingController _commentBodyController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    _commentAuthorController.dispose();
    _commentBodyController.dispose();
    super.dispose();
  }

  static const Map<AppLang, Map<String, String>> uiText = {
    AppLang.ar: {
      'brandTitle': 'CareerMap',
      'brandTagline': 'مساري واضح — دليل التوجيه الأكاديمي والمهني',
      'breadcrumb': 'الرئيسية / دليل التخصصات والمسارات والاختبارات والمكتبة',
      'navMajors': 'دليل التخصصات والمسارات',
      'navQuizzes': 'الاختبارات (3)',
      'navLibrary': 'المكتبة',
      'navComments': 'التعليقات',
      'heroTitle': 'استكشف مسارك الدراسي والعملي بوضوح ومنهجية',
      'heroSubtitle':
          'دليل أكاديمي ومهني يجمع التخصصات الجامعية والإدارية والمالية والقانونية والهندسية والصحية والتقنية، إلى جانب المسارات الحرفية والزراعة العملية.',
      'goToQuizzesBtn': 'ابدأ الاختبارات الثلاثة',
      'goToLibraryBtn': 'تصفّح مكتبة الطلبة',
      'accuracyBannerTitle': 'تنويه مهم حول نسبة الدقة وعدم الضمان 100%',
      'accuracyBannerBody':
          'الموقع والاختبارات أداة مساعدة واسترشادية لتقريب الخيارات الدراسية والعملية المناسبة، وليست مضمونة أو صحيحة بنسبة 100%. قد تظهر نسبة خطأ بسبب عدم فهم بعض الأسئلة أو وضع إجابات غير دقيقة أو تغيّر الميول، لذا يُنصح بمراجعة المتطلبات الرسمية والتجربة العملية قبل القرار النهائي.',
      'searchHint': 'ابحث عن تخصص أو مهنة أو حرفة أو مادة دراسية...',
      'trackTypeLabel': 'نوع المسار:',
      'typeAll': 'الكل',
      'typeUniversity': 'تخصصات جامعية',
      'typePractical': 'مسارات حرفية وعملية',
      'selectInterest': 'اختر المجال أو الكلية:',
      'resultsCount': 'عدد المسارات المعروضة:',
      'noResults': 'لا توجد نتائج مطابقة لبحثك أو للتصفية الحالية.',
      'skillsLabel': 'الكفاءات والمهارات الأساسية:',
      'careersLabel': 'المجالات والوظائف المرتبطة:',
      'viewDetails': 'المواد الدراسية وخطة الاستعداد',
      'coursesLabel': 'أبرز المواد والمحاور التأسيسية:',
      'adviceLabel': 'توجيه أكاديمي وعملي للطالب:',
      'closeBtn': 'إغلاق',
      'quizzesHeaderTitle': 'الاختبارات التقييمية (3 اختبارات — 20 سؤالاً لكل اختبار)',
      'quizzesHeaderSubtitle':
          'اختر الاختبار المناسب لمرحلتك. كل اختبار يتكوّن من 20 سؤالاً ويساعد في توضيح الاتجاه المناسب دون أن يمثّل حكماً قطعياً بنسبة 100%.',
      'quiz1Title': '1. اختبار المجال الدراسي (20 سؤالاً)',
      'quiz1Desc':
          'يساعد في تحديد المجال الأكاديمي والجامعي الأقرب لاهتماماتك الدراسية (التقنية، العلوم الصحية، الهندسة والعمارة، الأعمال والمحاسبة والتمويل والتسويق، القانون، التصميم، الإنسانيات والتربية).',
      'quiz2Title': '2. اختبار المسارات الحرفية والعملية (20 سؤالاً)',
      'quiz2Desc':
          'يركّز على الميول التطبيقية والميدانية مثل الفنون التشكيلية والحرف اليدوية، النجارة والتمديدات الكهربائية والسباكة، الخياطة والتفصيل، والزراعة العملية ورعاية المحاصيل.',
      'quiz3Title': '3. اختبار أسلوب العمل والبيئة المفضلة (20 سؤالاً)',
      'quiz3Desc':
          'يقيّم طريقة تفكيرك وحل المشكلات وبيئة العمل المفضلة (التحليلية والبحثية، التنظيمية والإدارية والمالية، التواصلية والإبداعية، أو العملية والميدانية).',
      'startThisQuiz': 'بدء الاختبار (20 سؤالاً)',
      'questionOf': 'السؤال',
      'ofWord': 'من',
      'prevQuestion': 'السؤال السابق',
      'recommendedTitle': 'الاتجاه الاسترشادي الأبرز بناءً على إجاباتك:',
      'resultDisclaimerShort':
          'تنويه: هذه النتيجة استرشادية وليست مضمونة أو صحيحة بنسبة 100%؛ لوجود احتمال خطأ بسبب فهم السؤال أو دقة الإجابة.',
      'scoreBreakdown': 'توزيع الإجابات في الاختبار:',
      'applyFilter': 'عرض التخصصات المطابقة في الدليل',
      'retakeQuiz': 'إعادة الاختبار',
      'libraryTitle': 'مكتبة الطلبة لبناء الشخصية والوعي',
      'librarySubtitle':
          'مجموعة مختارة من الكتب التي تساعد الطالب على تطوير عاداته ووعيه المالي ومهارات التواصل والتفكير أثناء الدراسة وبعدها.',
      'shelfAll': 'جميع الكتب',
      'shelfHabits': 'العادات والفعالية',
      'shelfFinance': 'الوعي المالي',
      'shelfCommunication': 'التواصل وفهم الآخرين',
      'shelfMindset': 'العقلية والهدف',
      'bookBenefitLabel': 'لماذا يفيد الطالب؟',
      'commentsTitle': 'ملاحظات ومشاركات الطلاب وأولياء الأمور والجامعات',
      'commentsSubtitle':
          'مساحة للحوار البنّاء حول التخصصات والمواد والاختبارات. تخضع المشاركات لفلترة آلية ضد الألفاظ المسيئة والروابط والإعلانات والتكرار.',
      'formRoleLabel': 'صفتك:',
      'formTopicLabel': 'المجال أو القسم المرتبط بالملاحظة:',
      'formNameLabel': 'الاسم أو اسم الجهة (اختياري):',
      'formNameHint': 'مثال: طالب ثانوي، ولي أمر، أو كلية الأعمال',
      'formBodyLabel': 'نص الملاحظة أو التعليق:',
      'formBodyHint': 'اكتب ملاحظتك بوضوح واحترام (10 إلى 500 حرف، بدون روابط)...',
      'submitCommentBtn': 'إرسال التعليق',
      'roleAll': 'الكل',
      'roleStudent': 'طالب',
      'roleParent': 'ولي أمر',
      'roleUniversity': 'جامعة / جهة أكاديمية',
      'reportBtn': 'إبلاغ',
      'reportedMsg': 'تم استلام البلاغ وإخفاء التعليق من العرض الحالي.',
      'errShort': 'يرجى كتابة تعليق لا يقل عن 10 أحرف.',
      'errLong': 'تجاوز النص الحد المسموح به.',
      'errSpam': 'لا يُسمح بإدراج روابط أو أرقام هواتف أو رسائل ترويجية.',
      'errProfanity': 'تم رفض التعليق لاحتوائه على ألفاظ أو عبارات غير لائقة.',
      'errDuplicate': 'هذا التعليق مكرر وتم نشره مسبقاً.',
      'commentSuccess': 'تم نشر تعليقك بعد اجتياز فحص المحتوى.',
      'sourcesTitle': 'المرجعيات والمنهجية وإخلاء المسؤولية',
      'sourcesBody':
          '• المرجعيات الإرشادية: يستند تنظيم الأسئلة والمسارات إلى مبادئ شائعة في التوجيه المهني مثل نموذج هولاند للميول (RIASEC)، ومفاهيم استكشاف المهن (O*NET)، ومعايير الإرشاد المهني (NCDA) مع تكييفها للطلاب.\n• إخلاء مسؤولية: جميع المعلومات والاختبارات استرشادية ولا تضمن ملاءمة تخصص أو مسار بنسبة 100%؛ تقع مسؤولية القرار النهائي ومراجعة شروط القبول والتراخيص على الطالب وولي الأمر والجهات المختصة.',
    },
    AppLang.en: {
      'brandTitle': 'CareerMap',
      'brandTagline': 'Clear Path — Academic & Career Advising Guide',
      'breadcrumb': 'Home / Majors, Practical Tracks, Assessments & Library',
      'navMajors': 'Majors & Tracks',
      'navQuizzes': 'Assessments (3)',
      'navLibrary': 'Library',
      'navComments': 'Comments',
      'heroTitle': 'Explore Your Academic & Practical Path with Clarity',
      'heroSubtitle':
          'An institutional advising guide covering university degrees, business, accounting, finance, marketing, law, engineering, health, and tech, alongside trades and practical farming.',
      'goToQuizzesBtn': 'Start the 3 Assessments',
      'goToLibraryBtn': 'Browse Student Library',
      'accuracyBannerTitle': 'Important Notice: Results Are Not Guaranteed 100% Accurate',
      'accuracyBannerBody':
          'This platform and its quizzes are guidance tools to narrow down study and practical options—not a 100% guarantee. Error margins can arise from question interpretation, answer accuracy, or evolving interests. Always verify official admissions and real-world fit.',
      'searchHint': 'Search a major, profession, trade, or course...',
      'trackTypeLabel': 'Track Type:',
      'typeAll': 'All',
      'typeUniversity': 'University Degrees',
      'typePractical': 'Trades & Practical Tracks',
      'selectInterest': 'Select Field or Faculty:',
      'resultsCount': 'Displayed tracks:',
      'noResults': 'No tracks match your search or current filter.',
      'skillsLabel': 'Core Competencies:',
      'careersLabel': 'Related Roles & Paths:',
      'viewDetails': 'Courses & Preparation Plan',
      'coursesLabel': 'Key Foundational Courses:',
      'adviceLabel': 'Academic & Practical Guidance:',
      'closeBtn': 'Close',
      'quizzesHeaderTitle': 'Guidance Assessments (3 Tests — 20 Questions Each)',
      'quizzesHeaderSubtitle':
          'Choose the assessment that fits your exploration. Each test has 20 questions and provides directional insight rather than a 100% deterministic verdict.',
      'quiz1Title': '1. Academic Field Assessment (20 Questions)',
      'quiz1Desc':
          'Helps identify academic and university fields aligned with your study interests (Tech, Health Sciences, Engineering & Architecture, Business, Accounting, Finance, Marketing, Law, Design, Humanities & Education).',
      'quiz2Title': '2. Trades & Practical Tracks Assessment (20 Questions)',
      'quiz2Desc':
          'Focuses on hands-on and field paths: Fine Arts & Crafts, Carpentry/Electrical/Plumbing trades, Sewing & Tailoring, and Practical Farming & Crop Care.',
      'quiz3Title': '3. Work Style & Preferred Environment (20 Questions)',
      'quiz3Desc':
          'Explores how you solve problems and work best (Analytical/Research, Organizational/Business/Legal, Communicative/Creative, or Hands-On/Field).',
      'startThisQuiz': 'Start Assessment (20 Questions)',
      'questionOf': 'Question',
      'ofWord': 'of',
      'prevQuestion': 'Previous',
      'recommendedTitle': 'Top Directional Match Based on Your Answers:',
      'resultDisclaimerShort':
          'Note: This result is advisory only and is not guaranteed 100% accurate due to potential question misreading or answer variation.',
      'scoreBreakdown': 'Response Distribution:',
      'applyFilter': 'Show Matching Tracks in Guide',
      'retakeQuiz': 'Retake Assessment',
      'libraryTitle': 'Student Reading Library for Character & Growth',
      'librarySubtitle':
          'Curated books to help students build strong habits, financial awareness, communication skills, and a growth mindset.',
      'shelfAll': 'All Books',
      'shelfHabits': 'Habits & Effectiveness',
      'shelfFinance': 'Financial Awareness',
      'shelfCommunication': 'Communication & Empathy',
      'shelfMindset': 'Mindset & Purpose',
      'bookBenefitLabel': 'Why It Helps Students:',
      'commentsTitle': 'Comments from Students, Parents & Universities',
      'commentsSubtitle':
          'Constructive feedback on majors, courses, and guidance. Entries pass automated filtering against profanity, links, spam, and duplicates.',
      'formRoleLabel': 'Your Role:',
      'formTopicLabel': 'Related Field or Section:',
      'formNameLabel': 'Name or Institution (Optional):',
      'formNameHint': 'e.g., High School Student, Parent, or Business School',
      'formBodyLabel': 'Your Comment or Note:',
      'formBodyHint': 'Write a respectful note (10 to 500 characters, no links)...',
      'submitCommentBtn': 'Post Comment',
      'roleAll': 'All',
      'roleStudent': 'Student',
      'roleParent': 'Parent',
      'roleUniversity': 'University / Faculty',
      'reportBtn': 'Report',
      'reportedMsg': 'Flagged and hidden from the current view.',
      'errShort': 'Please enter at least 10 characters.',
      'errLong': 'Text exceeds the allowed length.',
      'errSpam': 'Links, phone numbers, and promotional text are not allowed.',
      'errProfanity': 'Comment blocked due to inappropriate language.',
      'errDuplicate': 'This comment has already been posted.',
      'commentSuccess': 'Comment published after content check.',
      'sourcesTitle': 'Frameworks, Methodology & Disclaimer',
      'sourcesBody':
          '• Guidance Frameworks: Structure draws on established career-guidance concepts such as Holland interest themes (RIASEC), occupational exploration concepts (O*NET), and career development standards (NCDA), adapted for students.\n• Disclaimer: All content and quizzes are advisory only and do not guarantee 100% suitability; verify official admissions, licensing, and real-world fit independently.',
    },
    AppLang.es: {
      'brandTitle': 'CareerMap',
      'brandTagline': 'Ruta Clara — Guía Académica y Profesional',
      'breadcrumb': 'Inicio / Grados, Oficios, Tests y Biblioteca',
      'navMajors': 'Grados y Oficios',
      'navQuizzes': 'Tests (3)',
      'navLibrary': 'Biblioteca',
      'navComments': 'Comentarios',
      'heroTitle': 'Explora tu Camino Académico y Práctico con Claridad',
      'heroSubtitle':
          'Guía orientativa de carreras universitarias, gestión, contabilidad, finanzas, marketing, derecho, ingeniería, salud y tecnología, junto con oficios y agricultura práctica.',
      'goToQuizzesBtn': 'Iniciar los 3 Tests',
      'goToLibraryBtn': 'Ver Biblioteca Estudiantil',
      'accuracyBannerTitle': 'Aviso Importante: Resultados No Garantizados al 100%',
      'accuracyBannerBody':
          'Esta plataforma y sus tests son herramientas orientativas para acotar opciones, no una garantía del 100%. Puede existir margen de error por comprensión de preguntas, precisión al responder o cambios de interés.',
      'searchHint': 'Buscar carrera, oficio, profesión o asignatura...',
      'trackTypeLabel': 'Tipo de Ruta:',
      'typeAll': 'Todo',
      'typeUniversity': 'Grados Universitarios',
      'typePractical': 'Oficios y Rutas Prácticas',
      'selectInterest': 'Selecciona Área o Facultad:',
      'resultsCount': 'Rutas mostradas:',
      'noResults': 'No hay resultados para la búsqueda o filtro actual.',
      'skillsLabel': 'Competencias Clave:',
      'careersLabel': 'Salidas y Roles:',
      'viewDetails': 'Asignaturas y Plan de Preparación',
      'coursesLabel': 'Asignaturas Base:',
      'adviceLabel': 'Orientación Académica y Práctica:',
      'closeBtn': 'Cerrar',
      'quizzesHeaderTitle': 'Tests de Orientación (3 Tests — 20 Preguntas Cada Uno)',
      'quizzesHeaderSubtitle':
          'Elige el test adecuado. Cada uno consta de 20 preguntas y ofrece orientación indicativa, no un veredicto infalible al 100%.',
      'quiz1Title': '1. Test de Campo Académico (20 Preguntas)',
      'quiz1Desc':
          'Ayuda a identificar áreas universitarias afines (Tecnología, Salud, Ingeniería y Arquitectura, Empresa, Contabilidad, Finanzas, Marketing, Derecho, Diseño, Humanidades y Educación).',
      'quiz2Title': '2. Test de Oficios y Rutas Prácticas (20 Preguntas)',
      'quiz2Desc':
          'Enfocado en Bellas Artes y Oficios, Carpintería/Electricidad/Fontanería, Costura y Patronaje, y Agricultura Práctica.',
      'quiz3Title': '3. Test de Estilo de Trabajo y Entorno (20 Preguntas)',
      'quiz3Desc':
          'Explora cómo resuelves problemas y trabajas mejor (Analítico, Organizativo/Empresarial/Jurídico, Comunicativo/Creativo o Práctico).',
      'startThisQuiz': 'Comenzar Test (20 Preguntas)',
      'questionOf': 'Pregunta',
      'ofWord': 'de',
      'prevQuestion': 'Anterior',
      'recommendedTitle': 'Orientación Principal Según tus Respuestas:',
      'resultDisclaimerShort':
          'Aviso: Resultado orientativo, no garantizado al 100% por posible error de interpretación o respuesta.',
      'scoreBreakdown': 'Distribución de Respuestas:',
      'applyFilter': 'Ver Rutas Afines en la Guía',
      'retakeQuiz': 'Repetir Test',
      'libraryTitle': 'Biblioteca Estudiantil para la Formación Personal',
      'librarySubtitle':
          'Libros recomendados para desarrollar hábitos, educación financiera, comunicación y mentalidad de crecimiento.',
      'shelfAll': 'Todos los Libros',
      'shelfHabits': 'Hábitos y Efectividad',
      'shelfFinance': 'Educación Financiera',
      'shelfCommunication': 'Comunicación y Empatía',
      'shelfMindset': 'Mentalidad y Propósito',
      'bookBenefitLabel': 'Aporte para el Estudiante:',
      'commentsTitle': 'Comentarios de Estudiantes, Familias y Universidades',
      'commentsSubtitle':
          'Aportes constructivos con filtrado automático contra lenguaje ofensivo, enlaces, spam y duplicados.',
      'formRoleLabel': 'Tu Perfil:',
      'formTopicLabel': 'Área o Sección:',
      'formNameLabel': 'Nombre o Institución (Opcional):',
      'formNameHint': 'Ej.: Estudiante, Padre/Madre o Facultad',
      'formBodyLabel': 'Comentario:',
      'formBodyHint': 'Escribe un comentario respetuoso (10 a 500 caracteres, sin enlaces)...',
      'submitCommentBtn': 'Publicar Comentario',
      'roleAll': 'Todos',
      'roleStudent': 'Estudiante',
      'roleParent': 'Familia / Tutor',
      'roleUniversity': 'Universidad / Centro',
      'reportBtn': 'Reportar',
      'reportedMsg': 'Reportado y ocultado de la vista actual.',
      'errShort': 'Escribe al menos 10 caracteres.',
      'errLong': 'El texto supera la longitud permitida.',
      'errSpam': 'No se permiten enlaces, teléfonos ni publicidad.',
      'errProfanity': 'Comentario bloqueado por lenguaje inapropiado.',
      'errDuplicate': 'Este comentario ya fue publicado.',
      'commentSuccess': 'Comentario publicado tras la revisión automática.',
      'sourcesTitle': 'Referencias, Metodología y Aviso Legal',
      'sourcesBody':
          '• Referencias: Se apoya en conceptos conocidos de orientación vocacional como el modelo Holland (RIASEC), exploración ocupacional (O*NET) y criterios de orientación profesional (NCDA).\n• Aviso: Contenido orientativo sin garantía de precisión del 100%; verifica requisitos oficiales y experiencia real.',
    },
    AppLang.fr: {
      'brandTitle': 'CareerMap',
      'brandTagline': 'Parcours Clair — Guide Académique et Professionnel',
      'breadcrumb': 'Accueil / Filières, Métiers, Tests & Bibliothèque',
      'navMajors': 'Filières & Métiers',
      'navQuizzes': 'Tests (3)',
      'navLibrary': 'Bibliothèque',
      'navComments': 'Commentaires',
      'heroTitle': 'Explorez votre Parcours Académique et Pratique avec Clarté',
      'heroSubtitle':
          'Guide d’orientation couvrant les filières universitaires, gestion, comptabilité, finance, marketing, droit, ingénierie, santé et numérique, ainsi que les métiers et l’agriculture pratique.',
      'goToQuizzesBtn': 'Lancer les 3 Tests',
      'goToLibraryBtn': 'Voir la Bibliothèque',
      'accuracyBannerTitle': 'Avis Important : Résultats Non Garantis Fiables à 100 %',
      'accuracyBannerBody':
          'Cette plateforme et ses tests sont des outils d’aide à l’orientation, non une garantie à 100 %. Une marge d’erreur existe selon la lecture des questions, la précision des réponses ou l’évolution des intérêts.',
      'searchHint': 'Rechercher une filière, un métier ou une matière...',
      'trackTypeLabel': 'Type de Parcours :',
      'typeAll': 'Tout',
      'typeUniversity': 'Filières Universitaires',
      'typePractical': 'Métiers & Pratique',
      'selectInterest': 'Choisir un Domaine ou Faculté :',
      'resultsCount': 'Parcours affichés :',
      'noResults': 'Aucun résultat ne correspond à votre recherche.',
      'skillsLabel': 'Compétences Clés :',
      'careersLabel': 'Débouchés et Rôles :',
      'viewDetails': 'Matières & Plan de Préparation',
      'coursesLabel': 'Matières Fondamentales :',
      'adviceLabel': 'Conseil Académique et Pratique :',
      'closeBtn': 'Fermer',
      'quizzesHeaderTitle': 'Tests d’Orientation (3 Tests — 20 Questions Chacun)',
      'quizzesHeaderSubtitle':
          'Choisissez votre test. Chaque test comporte 20 questions et fournit une indication utile sans valeur absolue à 100 %.',
      'quiz1Title': '1. Test de Domaine Académique (20 Questions)',
      'quiz1Desc':
          'Aide à cibler les filières universitaires (Numérique, Santé, Ingénierie & Architecture, Gestion, Comptabilité, Finance, Marketing, Droit, Design, Lettres & Éducation).',
      'quiz2Title': '2. Test de Métiers et Parcours Pratiques (20 Questions)',
      'quiz2Desc':
          'Axé sur Beaux-Arts & Métiers d’Art, Menuiserie/Électricité/Plomberie, Couture & Modélisme, et Agriculture Pratique.',
      'quiz3Title': '3. Test de Style de Travail et Environnement (20 Questions)',
      'quiz3Desc':
          'Évalue votre façon de résoudre les problèmes et votre cadre idéal (Analytique, Organisationnel/Juridique/Gestion, Communicatif/Créatif ou Pratique).',
      'startThisQuiz': 'Commencer le Test (20 Questions)',
      'questionOf': 'Question',
      'ofWord': 'sur',
      'prevQuestion': 'Précédent',
      'recommendedTitle': 'Orientation Principale Selon vos Réponses :',
      'resultDisclaimerShort':
          'Note : Résultat indicatif, non garanti exact à 100 % en raison d’une erreur possible d’interprétation ou de réponse.',
      'scoreBreakdown': 'Répartition des Réponses :',
      'applyFilter': 'Afficher les Parcours Correspondants',
      'retakeQuiz': 'Refaire le Test',
      'libraryTitle': 'Bibliothèque Étudiante pour la Formation Personnelle',
      'librarySubtitle':
          'Ouvrages sélectionnés pour développer de bonnes habitudes, la culture financière, la communication et l’esprit d’initiative.',
      'shelfAll': 'Tous les Livres',
      'shelfHabits': 'Habitudes & Efficacité',
      'shelfFinance': 'Culture Financière',
      'shelfCommunication': 'Communication & Écoute',
      'shelfMindset': 'État d’Esprit & Sens',
      'bookBenefitLabel': 'Intérêt pour l’Étudiant :',
      'commentsTitle': 'Commentaires des Étudiants, Parents et Universités',
      'commentsSubtitle':
          'Échanges constructifs soumis à un filtrage automatique contre les propos injurieux, liens, spams et doublons.',
      'formRoleLabel': 'Votre Profil :',
      'formTopicLabel': 'Domaine ou Rubrique :',
      'formNameLabel': 'Nom ou Établissement (Facultatif) :',
      'formNameHint': 'Ex. : Étudiant, Parent ou Faculté',
      'formBodyLabel': 'Commentaire :',
      'formBodyHint': 'Rédigez une remarque respectueuse (10 à 500 caractères, sans lien)...',
      'submitCommentBtn': 'Publier le Commentaire',
      'roleAll': 'Tous',
      'roleStudent': 'Étudiant',
      'roleParent': 'Parent',
      'roleUniversity': 'Université / Établissement',
      'reportBtn': 'Signaler',
      'reportedMsg': 'Signalé et masqué de l’affichage actuel.',
      'errShort': 'Veuillez saisir au moins 10 caractères.',
      'errLong': 'Le texte dépasse la longueur autorisée.',
      'errSpam': 'Les liens, numéros et publicités sont interdits.',
      'errProfanity': 'Commentaire bloqué pour langage inapproprié.',
      'errDuplicate': 'Ce commentaire a déjà été publié.',
      'commentSuccess': 'Commentaire publié après vérification.',
      'sourcesTitle': 'Références, Méthodologie et Avertissement',
      'sourcesBody':
          '• Références : S’appuie sur des repères reconnus d’orientation (modèle RIASEC de Holland, exploration O*NET, repères NCDA) adaptés aux étudiants.\n• Avertissement : Contenu indicatif sans garantie d’exactitude à 100 % ; vérifiez les conditions officielles d’admission et l’expérience terrain.',
    },
  };

  static const List<CategoryFilter> categories = [
    CategoryFilter(
      key: 'all',
      labels: {
        AppLang.ar: 'الكل',
        AppLang.en: 'All',
        AppLang.es: 'Todo',
        AppLang.fr: 'Tout',
      },
    ),
    CategoryFilter(
      key: 'tech',
      labels: {
        AppLang.ar: 'التقنية والحاسب',
        AppLang.en: 'Tech & Computing',
        AppLang.es: 'Tecnología y Cómputo',
        AppLang.fr: 'Tech & Informatique',
      },
    ),
    CategoryFilter(
      key: 'health',
      labels: {
        AppLang.ar: 'العلوم الصحية',
        AppLang.en: 'Health Sciences',
        AppLang.es: 'Ciencias de la Salud',
        AppLang.fr: 'Sciences de la Santé',
      },
    ),
    CategoryFilter(
      key: 'engineering',
      labels: {
        AppLang.ar: 'الهندسة والعمارة',
        AppLang.en: 'Engineering & Architecture',
        AppLang.es: 'Ingeniería y Arquitectura',
        AppLang.fr: 'Ingénierie & Architecture',
      },
    ),
    CategoryFilter(
      key: 'business',
      labels: {
        AppLang.ar: 'الأعمال والمحاسبة والتمويل والتسويق',
        AppLang.en: 'Business, Accounting, Finance & Marketing',
        AppLang.es: 'Empresa, Contabilidad, Finanzas y Marketing',
        AppLang.fr: 'Gestion, Comptabilité, Finance & Marketing',
      },
    ),
    CategoryFilter(
      key: 'law_policy',
      labels: {
        AppLang.ar: 'القانون والسياسات',
        AppLang.en: 'Law & Policy',
        AppLang.es: 'Derecho y Políticas',
        AppLang.fr: 'Droit & Politiques',
      },
    ),
    CategoryFilter(
      key: 'design',
      labels: {
        AppLang.ar: 'التصميم',
        AppLang.en: 'Design',
        AppLang.es: 'Diseño',
        AppLang.fr: 'Design',
      },
    ),
    CategoryFilter(
      key: 'humanities',
      labels: {
        AppLang.ar: 'الإنسانيات واللغات والتربية',
        AppLang.en: 'Humanities, Languages & Education',
        AppLang.es: 'Humanidades, Idiomas y Educación',
        AppLang.fr: 'Lettres, Langues & Éducation',
      },
    ),
    CategoryFilter(
      key: 'crafts_agri',
      labels: {
        AppLang.ar: 'الفنون والحرف والزراعة العملية',
        AppLang.en: 'Arts, Trades & Practical Farming',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
    ),
  ];

  static const List<CareerTrack> tracks = [
    CareerTrack(
      id: 'cs_ai',
      categoryKey: 'tech',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'علوم الحاسب والذكاء الاصطناعي',
        AppLang.en: 'Computer Science & AI',
        AppLang.es: 'Ciencias de la Computación e IA',
        AppLang.fr: 'Informatique & Intelligence Artificielle',
      },
      category: {
        AppLang.ar: 'التقنية والحاسب',
        AppLang.en: 'Tech & Computing',
        AppLang.es: 'Tecnología y Cómputo',
        AppLang.fr: 'Tech & Informatique',
      },
      summary: {
        AppLang.ar: 'دراسة الخوارزميات وهندسة البرمجيات والبيانات والأنظمة الذكية بأسلوب علمي ومنهجي.',
        AppLang.en: 'Study of algorithms, software engineering, data structures, and intelligent systems.',
        AppLang.es: 'Estudio de algoritmos, ingeniería de software, datos y sistemas inteligentes.',
        AppLang.fr: 'Étude des algorithmes, génie logiciel, données et systèmes intelligents.',
      },
      skills: {
        AppLang.ar: ['التفكير المنطقي', 'البرمجة', 'الرياضيات والبيانات', 'تحليل الأنظمة'],
        AppLang.en: ['Logical Reasoning', 'Programming', 'Math & Data', 'Systems Analysis'],
        AppLang.es: ['Razonamiento Lógico', 'Programación', 'Datos y Matemáticas', 'Análisis de Sistemas'],
        AppLang.fr: ['Raisonnement Logique', 'Programmation', 'Mathématiques & Données', 'Analyse Système'],
      },
      careers: {
        AppLang.ar: ['مهندس برمجيات', 'محلل بيانات', 'مطور تطبيقات وويب'],
        AppLang.en: ['Software Engineer', 'Data Analyst', 'App/Web Developer'],
        AppLang.es: ['Ingeniero de Software', 'Analista de Datos', 'Desarrollador Web/Apps'],
        AppLang.fr: ['Ingénieur Logiciel', 'Analyste de Données', 'Développeur Web/Apps'],
      },
      courses: {
        AppLang.ar: ['أسس البرمجة وهياكل البيانات', 'الخوارزميات وقواعد البيانات', 'الجبر الخطي والإحصاء', 'هندسة البرمجيات'],
        AppLang.en: ['Programming & Data Structures', 'Algorithms & Databases', 'Linear Algebra & Statistics', 'Software Engineering'],
        AppLang.es: ['Programación y Estructuras', 'Algoritmos y Bases de Datos', 'Álgebra y Estadística', 'Ingeniería de Software'],
        AppLang.fr: ['Structures de Données', 'Algorithmes & Bases de Données', 'Algèbre & Statistiques', 'Génie Logiciel'],
      },
      advice: {
        AppLang.ar: 'ابنِ مشاريع صغيرة واضحة وافهم الأساسيات قبل الانتقال السريع بين الأدوات.',
        AppLang.en: 'Build clear small projects and master fundamentals before chasing every tool.',
        AppLang.es: 'Construye proyectos claros y domina los fundamentos antes de cambiar de herramienta.',
        AppLang.fr: 'Réalisez des projets concrets et maîtrisez les bases avant de multiplier les outils.',
      },
      icon: Icons.computer,
    ),
    CareerTrack(
      id: 'cybersec',
      categoryKey: 'tech',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'الأمن السيبراني والشبكات',
        AppLang.en: 'Cybersecurity & Networks',
        AppLang.es: 'Ciberseguridad y Redes',
        AppLang.fr: 'Cybersécurité & Réseaux',
      },
      category: {
        AppLang.ar: 'التقنية والحاسب',
        AppLang.en: 'Tech & Computing',
        AppLang.es: 'Tecnología y Cómputo',
        AppLang.fr: 'Tech & Informatique',
      },
      summary: {
        AppLang.ar: 'حماية الشبكات والأنظمة والبيانات المؤسسية وتقييم الثغرات والاستجابة للحوادث.',
        AppLang.en: 'Protecting networks, systems, and data through risk assessment and incident response.',
        AppLang.es: 'Protección de redes, sistemas y datos mediante evaluación de riesgos y respuesta.',
        AppLang.fr: 'Protection des réseaux, systèmes et données, analyse des risques et réponse aux incidents.',
      },
      skills: {
        AppLang.ar: ['بروتوكولات الشبكات', 'تحليل الثغرات', 'الدقة والانضباط', 'إدارة المخاطر'],
        AppLang.en: ['Network Protocols', 'Vulnerability Analysis', 'Attention to Detail', 'Risk Management'],
        AppLang.es: ['Protocolos de Red', 'Análisis de Vulnerabilidades', 'Precisión', 'Gestión de Riesgos'],
        AppLang.fr: ['Protocoles Réseau', 'Analyse des Failles', 'Rigueur', 'Gestion des Risques'],
      },
      careers: {
        AppLang.ar: ['محلل أمن معلومات', 'مهندس شبكات', 'مختص استجابة للحوادث'],
        AppLang.en: ['Security Analyst', 'Network Engineer', 'Incident Responder'],
        AppLang.es: ['Analista de Seguridad', 'Ingeniero de Redes', 'Respuesta a Incidentes'],
        AppLang.fr: ['Analyste Sécurité', 'Ingénieur Réseaux', 'Réponse aux Incidents'],
      },
      courses: {
        AppLang.ar: ['شبكات الحاسب', 'أنظمة التشغيل', 'أساسيات التشفير وأمن المعلومات', 'إدارة المخاطر والحوكمة'],
        AppLang.en: ['Computer Networks', 'Operating Systems', 'Cryptography & InfoSec', 'Risk & Governance'],
        AppLang.es: ['Redes de Computadoras', 'Sistemas Operativos', 'Criptografía y Seguridad', 'Riesgos y Gobernanza'],
        AppLang.fr: ['Réseaux Informatiques', 'Systèmes d’Exploitation', 'Cryptographie & Sécurité', 'Risques & Gouvernance'],
      },
      advice: {
        AppLang.ar: 'تدرّب على فهم كيفية عمل الشبكات وأنظمة التشغيل من الداخل بمسؤولية وأخلاقيات مهنية.',
        AppLang.en: 'Learn how networks and operating systems work under the hood with strong ethical discipline.',
        AppLang.es: 'Comprende a fondo cómo funcionan redes y sistemas operativos con ética profesional.',
        AppLang.fr: 'Comprenez le fonctionnement interne des réseaux et systèmes avec une forte éthique.',
      },
      icon: Icons.security,
    ),
    CareerTrack(
      id: 'medicine',
      categoryKey: 'health',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'الطب والعلوم الطبية الحيوية',
        AppLang.en: 'Medicine & Biomedical Sciences',
        AppLang.es: 'Medicina y Ciencias Biomédicas',
        AppLang.fr: 'Médecine & Sciences Biomédicales',
      },
      category: {
        AppLang.ar: 'العلوم الصحية',
        AppLang.en: 'Health Sciences',
        AppLang.es: 'Ciencias de la Salud',
        AppLang.fr: 'Sciences de la Santé',
      },
      summary: {
        AppLang.ar: 'دراسة جسم الإنسان والوقاية والتشخيص والعلاج في مسار جامعي طويل يتطلب صبراً ومثابرة.',
        AppLang.en: 'Study of human physiology, diagnosis, prevention, and care over an intensive academic path.',
        AppLang.es: 'Estudio de fisiología humana, diagnóstico, prevención y atención en un trayecto exigente.',
        AppLang.fr: 'Étude de la physiologie humaine, du diagnostic, de la prévention et des soins.',
      },
      skills: {
        AppLang.ar: ['العلوم الحيوية والكيمياء', 'الصبر والالتزام الطويل', 'التواصل الإنساني', 'اتخاذ القرار'],
        AppLang.en: ['Biology & Chemistry', 'Long-Term Stamina', 'Clinical Communication', 'Sound Judgment'],
        AppLang.es: ['Biología y Química', 'Constancia', 'Comunicación Clínica', 'Buen Juicio'],
        AppLang.fr: ['Biologie & Chimie', 'Endurance', 'Communication Clinique', 'Rigueur Décisionnelle'],
      },
      careers: {
        AppLang.ar: ['طبيب بشري', 'باحث طبي حيوي', 'مختص صحة عامة'],
        AppLang.en: ['Physician', 'Biomedical Researcher', 'Public Health Specialist'],
        AppLang.es: ['Médico', 'Investigador Biomédico', 'Especialista en Salud Pública'],
        AppLang.fr: ['Médecin', 'Chercheur Biomédical', 'Spécialiste Santé Publique'],
      },
      courses: {
        AppLang.ar: ['التشريح ووظائف الأعضاء', 'الكيمياء الحيوية وعلم الأمراض', 'علم الأدوية', 'التدريب السريري'],
        AppLang.en: ['Anatomy & Physiology', 'Biochemistry & Pathology', 'Pharmacology', 'Clinical Rotations'],
        AppLang.es: ['Anatomía y Fisiología', 'Bioquímica y Patología', 'Farmacología', 'Prácticas Clínicas'],
        AppLang.fr: ['Anatomie & Physiologie', 'Biochimie & Pathologie', 'Pharmacologie', 'Stages Cliniques'],
      },
      advice: {
        AppLang.ar: 'تأكّد من استعدادك للتحصيل المستمر لسنوات طويلة والعمل تحت ضغط إنساني ومهني.',
        AppLang.en: 'Ensure readiness for sustained study over many years and compassionate care under pressure.',
        AppLang.es: 'Asegúrate de estar listo para años de estudio constante y atención humana bajo presión.',
        AppLang.fr: 'Vérifiez votre disposition à un apprentissage long et exigeant au service des patients.',
      },
      icon: Icons.medical_services,
    ),
    CareerTrack(
      id: 'pharmacy',
      categoryKey: 'health',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'الصيدلة والعلوم الدوائية',
        AppLang.en: 'Pharmacy & Pharmaceutical Sciences',
        AppLang.es: 'Farmacia y Ciencias Farmacéuticas',
        AppLang.fr: 'Pharmacie & Sciences du Médicament',
      },
      category: {
        AppLang.ar: 'العلوم الصحية',
        AppLang.en: 'Health Sciences',
        AppLang.es: 'Ciencias de la Salud',
        AppLang.fr: 'Sciences de la Santé',
      },
      summary: {
        AppLang.ar: 'دراسة تركيب الأدوية وتأثيرها والتداخلات الدوائية وصرفها الآمن وتطوير المستحضرات.',
        AppLang.en: 'Study of drug formulation, pharmacology, safe dispensing, and pharmaceutical quality.',
        AppLang.es: 'Estudio de formulación de fármacos, farmacología, dispensación segura y calidad.',
        AppLang.fr: 'Étude de la formulation, de la pharmacologie, de la dispensation et de la qualité.',
      },
      skills: {
        AppLang.ar: ['الكيمياء والصيدلانيات', 'الدقة العالية في الجرعات', 'إرشاد المرضى', 'ضبط الجودة'],
        AppLang.en: ['Chemistry & Pharmaceutics', 'Dosage Precision', 'Patient Counseling', 'Quality Control'],
        AppLang.es: ['Química y Farmacia', 'Precisión en Dosis', 'Consejo al Paciente', 'Control de Calidad'],
        AppLang.fr: ['Chimie & Pharmacie', 'Précision des Doses', 'Conseil Patient', 'Contrôle Qualité'],
      },
      careers: {
        AppLang.ar: ['صيدلي سريري أو مجتمعي', 'مختص تسجيل وتصنيع دوائي', 'باحث صيدلاني'],
        AppLang.en: ['Clinical/Community Pharmacist', 'Drug Manufacturing/Regulatory Specialist', 'Pharma Researcher'],
        AppLang.es: ['Farmacéutico Clínico/Comunitario', 'Especialista Farmacéutico', 'Investigador'],
        AppLang.fr: ['Pharmacien d’Officine/Hospitalier', 'Spécialiste Médicament', 'Chercheur'],
      },
      courses: {
        AppLang.ar: ['الكيمياء الصيدلية والتحليلية', 'علم الأدوية والسموم', 'الصيدلانيات والتقنية الصيدلية', 'الصيدلة السريرية'],
        AppLang.en: ['Pharmaceutical & Analytical Chemistry', 'Pharmacology & Toxicology', 'Pharmaceutics', 'Clinical Pharmacy'],
        AppLang.es: ['Química Farmacéutica y Analítica', 'Farmacología y Toxicología', 'Tecnología Farmacéutica', 'Farmacia Clínica'],
        AppLang.fr: ['Chimie Pharmaceutique', 'Pharmacologie & Toxicologie', 'Pharmacie Galénique', 'Pharmacie Clinique'],
      },
      advice: {
        AppLang.ar: 'يجمع بين الكيمياء والعلوم الحيوية والتواصل المباشر مع الناس حول الاستخدام الآمن للدواء.',
        AppLang.en: 'Combines chemistry, biosciences, and clear guidance to patients on safe medication use.',
        AppLang.es: 'Combina química, biociencias y orientación clara sobre el uso seguro de medicamentos.',
        AppLang.fr: 'Allie chimie, sciences du vivant et conseil rigoureux sur le bon usage des médicaments.',
      },
      icon: Icons.medication,
    ),
    CareerTrack(
      id: 'electrical_eng',
      categoryKey: 'engineering',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'الهندسة الكهربائية والإلكترونية',
        AppLang.en: 'Electrical & Electronics Engineering',
        AppLang.es: 'Ingeniería Eléctrica y Electrónica',
        AppLang.fr: 'Génie Électrique & Électronique',
      },
      category: {
        AppLang.ar: 'الهندسة والعمارة',
        AppLang.en: 'Engineering & Architecture',
        AppLang.es: 'Ingeniería y Arquitectura',
        AppLang.fr: 'Ingénierie & Architecture',
      },
      summary: {
        AppLang.ar: 'تصميم الدوائر والأنظمة الكهربائية والإلكترونية والتحكم وتوزيع الطاقة.',
        AppLang.en: 'Design of circuits, electronics, control systems, and power distribution.',
        AppLang.es: 'Diseño de circuitos, electrónica, sistemas de control y distribución eléctrica.',
        AppLang.fr: 'Conception de circuits, électronique, systèmes de contrôle et réseaux électriques.',
      },
      skills: {
        AppLang.ar: ['الرياضيات والفيزياء', 'تحليل الدوائر والإشارات', 'التصميم الهندسي', 'السلامة الفنية'],
        AppLang.en: ['Math & Physics', 'Circuit & Signal Analysis', 'Engineering Design', 'Technical Safety'],
        AppLang.es: ['Matemáticas y Física', 'Análisis de Circuitos', 'Diseño de Ingeniería', 'Seguridad Técnica'],
        AppLang.fr: ['Mathématiques & Physique', 'Analyse des Circuits', 'Conception Technique', 'Sécurité'],
      },
      careers: {
        AppLang.ar: ['مهندس كهربائي', 'مهندس إلكترونيات وتحكم', 'مهندس أنظمة طاقة'],
        AppLang.en: ['Electrical Engineer', 'Electronics & Control Engineer', 'Power Systems Engineer'],
        AppLang.es: ['Ingeniero Eléctrico', 'Ingeniero Electrónico y Control', 'Ingeniero de Potencia'],
        AppLang.fr: ['Ingénieur Électricien', 'Ingénieur Électronique/Contrôle', 'Ingénieur Énergie'],
      },
      courses: {
        AppLang.ar: ['الدوائر الكهربائية', 'الإلكترونيات والمنطق الرقمي', 'الإشارات والنظم والتحكم', 'الآلات والشبكات الكهربائية'],
        AppLang.en: ['Electric Circuits', 'Electronics & Digital Logic', 'Signals, Systems & Control', 'Machines & Power Grids'],
        AppLang.es: ['Circuitos Eléctricos', 'Electrónica y Lógica Digital', 'Señales y Control', 'Máquinas y Redes'],
        AppLang.fr: ['Circuits Électriques', 'Électronique & Logique', 'Signaux & Automatique', 'Machines & Réseaux'],
      },
      advice: {
        AppLang.ar: 'قوِّ أساسك في الفيزياء والرياضيات والتطبيق العملي في المختبرات الهندسية.',
        AppLang.en: 'Strengthen physics and math foundations alongside hands-on engineering lab work.',
        AppLang.es: 'Refuerza física y matemáticas junto con prácticas en laboratorio.',
        AppLang.fr: 'Consolidez les bases en physique et mathématiques avec la pratique en laboratoire.',
      },
      icon: Icons.electrical_services,
    ),
    CareerTrack(
      id: 'arch_eng',
      categoryKey: 'engineering',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'الهندسة المعمارية والتصميم العمراني',
        AppLang.en: 'Architecture & Urban Design',
        AppLang.es: 'Arquitectura y Diseño Urbano',
        AppLang.fr: 'Architecture & Design Urbain',
      },
      category: {
        AppLang.ar: 'الهندسة والعمارة',
        AppLang.en: 'Engineering & Architecture',
        AppLang.es: 'Ingeniería y Arquitectura',
        AppLang.fr: 'Ingénierie & Architecture',
      },
      summary: {
        AppLang.ar: 'تصميم المباني والفضاءات المعيشية والعمرانية بما يوازن الوظيفة والجمال والاستدامة.',
        AppLang.en: 'Designing buildings and urban spaces balancing function, aesthetics, and sustainability.',
        AppLang.es: 'Diseño de edificios y espacios urbanos equilibrando función, estética y sostenibilidad.',
        AppLang.fr: 'Conception de bâtiments et espaces urbains alliant usage, esthétique et durabilité.',
      },
      skills: {
        AppLang.ar: ['التصور المكاني والرسوم', 'الدمج بين الفن والهندسة', 'المعايير البيئية والإنشائية', 'إدارة المشاريع'],
        AppLang.en: ['Spatial Visualization', 'Art + Engineering Blend', 'Environmental & Structural Codes', 'Project Planning'],
        AppLang.es: ['Visión Espacial', 'Arte e Ingeniería', 'Normativa y Sostenibilidad', 'Planificación'],
        AppLang.fr: ['Vision Spatiale', 'Alliance Art & Technique', 'Normes & Durabilité', 'Gestion de Projet'],
      },
      careers: {
        AppLang.ar: ['مهندس معماري', 'مصمم عمراني', 'منسق تصميم وتنفيذ معماري'],
        AppLang.en: ['Architect', 'Urban Designer', 'Architectural Project Coordinator'],
        AppLang.es: ['Arquitecto', 'Diseñador Urbano', 'Coordinador de Proyectos'],
        AppLang.fr: ['Architecte', 'Urbaniste', 'Chef de Projet Architectural'],
      },
      courses: {
        AppLang.ar: ['أسس التصميم المعماري', 'تاريخ العمارة والنظريات', 'الإنشاء والمواد والبيئة', 'الرسم الهندسي والنمذجة'],
        AppLang.en: ['Architectural Design Studios', 'History & Theory of Architecture', 'Construction, Materials & Environment', 'Drafting & Modeling'],
        AppLang.es: ['Proyectos Arquitectónicos', 'Historia y Teoría', 'Construcción y Materiales', 'Representación y Modelado'],
        AppLang.fr: ['Atelier de Projet', 'Histoire & Théorie', 'Construction & Matériaux', 'Représentation & Modélisation'],
      },
      advice: {
        AppLang.ar: 'اهتم بالملاحظة البصرية، قراءة المخططات، وفهم احتياجات الناس في المكان.',
        AppLang.en: 'Cultivate visual observation, spatial drawings, and understanding of human space needs.',
        AppLang.es: 'Cultiva la observación visual, el dibujo y cómo las personas habitan el espacio.',
        AppLang.fr: 'Développez l’observation spatiale, le dessin et l’attention aux usages des lieux.',
      },
      icon: Icons.architecture,
    ),
    CareerTrack(
      id: 'agri_env_eng',
      categoryKey: 'engineering',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'الهندسة الزراعية والبيئية والموارد',
        AppLang.en: 'Agricultural, Environmental & Resource Engineering',
        AppLang.es: 'Ingeniería Agrícola, Ambiental y Recursos',
        AppLang.fr: 'Génie Agricole, Environnement & Ressources',
      },
      category: {
        AppLang.ar: 'الهندسة والعمارة',
        AppLang.en: 'Engineering & Architecture',
        AppLang.es: 'Ingeniería y Arquitectura',
        AppLang.fr: 'Ingénierie & Architecture',
      },
      summary: {
        AppLang.ar: 'تطوير أنظمة الري والتربة والمحاصيل والأمن الغذائي والبيئي بأساليب علمية حديثة.',
        AppLang.en: 'Developing modern irrigation, soil, crop, food security, and environmental systems.',
        AppLang.es: 'Desarrollo de sistemas de riego, suelo, cultivos, seguridad alimentaria y medio ambiente.',
        AppLang.fr: 'Développement de l’irrigation, des sols, des cultures et des systèmes environnementaux.',
      },
      skills: {
        AppLang.ar: ['علوم النبات والتربة والمياه', 'التحليل البيئي', 'العمل الميداني', 'الاستدامة'],
        AppLang.en: ['Plant, Soil & Water Science', 'Environmental Analysis', 'Fieldwork', 'Sustainability'],
        AppLang.es: ['Suelo, Agua y Cultivos', 'Análisis Ambiental', 'Trabajo de Campo', 'Sostenibilidad'],
        AppLang.fr: ['Sols, Eau & Cultures', 'Analyse Environnementale', 'Terrain', 'Durabilité'],
      },
      careers: {
        AppLang.ar: ['مهندس زراعي وبيئي', 'مختص أنظمة ري واستدامة', 'مستشار إنتاج نباتي وتربة'],
        AppLang.en: ['Agricultural/Environmental Engineer', 'Irrigation & Sustainability Specialist', 'Crop & Soil Advisor'],
        AppLang.es: ['Ingeniero Agrícola/Ambiental', 'Especialista en Riego', 'Asesor de Cultivos y Suelos'],
        AppLang.fr: ['Ingénieur Agricole/Environnement', 'Spécialiste Irrigation', 'Conseiller Sols & Cultures'],
      },
      courses: {
        AppLang.ar: ['علوم التربة والمياه والري', 'فسيولوجيا النبات ووقاية المحاصيل', 'البيئة والاستدامة', 'الإنتاج الزراعي الحديث'],
        AppLang.en: ['Soil, Water & Irrigation', 'Plant Science & Crop Care', 'Ecology & Sustainability', 'Modern Crop Production'],
        AppLang.es: ['Suelos, Agua y Riego', 'Botánica y Cultivos', 'Ecología y Sostenibilidad', 'Producción Agrícola'],
        AppLang.fr: ['Sols, Eau & Irrigation', 'Biologie Végétale & Cultures', 'Écologie & Durabilité', 'Production Agricole'],
      },
      advice: {
        AppLang.ar: 'اربط الدراسة النظرية بالمتابعة الحقلية وفهم الفروق المناخية والبيئية.',
        AppLang.en: 'Connect academic theory with field observation and local climate and soil realities.',
        AppLang.es: 'Conecta la teoría con la observación en campo y las condiciones locales.',
        AppLang.fr: 'Reliez les bases théoriques à l’observation sur le terrain et aux réalités locales.',
      },
      icon: Icons.eco,
    ),
    CareerTrack(
      id: 'business_mgmt',
      categoryKey: 'business',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'إدارة الأعمال والقيادة المؤسسية',
        AppLang.en: 'Business Administration & Management',
        AppLang.es: 'Administración y Gestión de Empresas',
        AppLang.fr: 'Gestion & Management des Organisations',
      },
      category: {
        AppLang.ar: 'الأعمال والمحاسبة والتمويل والتسويق',
        AppLang.en: 'Business, Accounting, Finance & Marketing',
        AppLang.es: 'Empresa, Contabilidad, Finanzas y Marketing',
        AppLang.fr: 'Gestion, Comptabilité, Finance & Marketing',
      },
      summary: {
        AppLang.ar: 'فهم كيفية تنظيم المؤسسات وتخطيط العمليات وإدارة الفرق والموارد واتخاذ القرار الإداري.',
        AppLang.en: 'Understanding how organizations structure operations, teams, resources, and strategic decisions.',
        AppLang.es: 'Comprensión de cómo las organizaciones gestionan operaciones, equipos, recursos y decisiones.',
        AppLang.fr: 'Compréhension du pilotage des organisations, des équipes, des ressources et de la stratégie.',
      },
      skills: {
        AppLang.ar: ['التخطيط والتنظيم', 'القيادة والتواصل', 'تحليل المشكلات الإدارية', 'إدارة المشاريع'],
        AppLang.en: ['Planning & Organization', 'Leadership & Communication', 'Problem Solving', 'Project Management'],
        AppLang.es: ['Planificación y Organización', 'Liderazgo y Comunicación', 'Resolución de Problemas', 'Gestión de Proyectos'],
        AppLang.fr: ['Planification & Organisation', 'Leadership & Communication', 'Résolution de Problèmes', 'Gestion de Projet'],
      },
      careers: {
        AppLang.ar: ['إداري عمليات أو مشاريع', 'منسق تطوير أعمال', 'مدير فريق أو فرع'],
        AppLang.en: ['Operations/Project Coordinator', 'Business Development Specialist', 'Team/Branch Manager'],
        AppLang.es: ['Coordinador de Operaciones/Proyectos', 'Desarrollo de Negocio', 'Responsable de Equipo'],
        AppLang.fr: ['Chargé d’Opérations/Projets', 'Développement d’Activité', 'Responsable d’Équipe'],
      },
      courses: {
        AppLang.ar: ['مبادئ الإدارة والسلوك التنظيمي', 'إدارة العمليات والمشاريع', 'الاقتصاد الجزئي والكلي', 'الاستراتيجية واتخاذ القرار'],
        AppLang.en: ['Management & Organizational Behavior', 'Operations & Project Management', 'Micro & Macroeconomics', 'Strategy & Decision Making'],
        AppLang.es: ['Gestión y Comportamiento Organizacional', 'Operaciones y Proyectos', 'Micro y Macroeconomía', 'Estrategia'],
        AppLang.fr: ['Management & Comportement', 'Opérations & Projets', 'Micro & Macroéconomie', 'Stratégie'],
      },
      advice: {
        AppLang.ar: 'طوّر مهارات الكتابة الواضحة والعمل الجماعي وفهم الأرقام الأساسية لأي نشاط.',
        AppLang.en: 'Develop clear writing, teamwork, and comfort with basic operational numbers.',
        AppLang.es: 'Desarrolla redacción clara, trabajo en equipo y lectura básica de cifras.',
        AppLang.fr: 'Développez une rédaction claire, l’esprit d’équipe et la maîtrise des indicateurs clés.',
      },
      icon: Icons.business_center,
    ),
    CareerTrack(
      id: 'accounting',
      categoryKey: 'business',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'المحاسبة والمراجعة والتقارير المالية',
        AppLang.en: 'Accounting & Auditing',
        AppLang.es: 'Contabilidad y Auditoría',
        AppLang.fr: 'Comptabilité & Audit',
      },
      category: {
        AppLang.ar: 'الأعمال والمحاسبة والتمويل والتسويق',
        AppLang.en: 'Business, Accounting, Finance & Marketing',
        AppLang.es: 'Empresa, Contabilidad, Finanzas y Marketing',
        AppLang.fr: 'Gestion, Comptabilité, Finance & Marketing',
      },
      summary: {
        AppLang.ar: 'تسجيل العمليات المالية وتدقيقها وإعداد القوائم والالتزام بالمعايير المحاسبية والضريبية.',
        AppLang.en: 'Recording and auditing financial transactions, preparing statements, and applying accounting standards.',
        AppLang.es: 'Registro y auditoría de operaciones financieras, estados contables y normativa.',
        AppLang.fr: 'Enregistrement et audit des opérations financières, états comptables et normes.',
      },
      skills: {
        AppLang.ar: ['دقة الأرقام والتفاصيل', 'النزاهة والانضباط', 'المعايير المحاسبية', 'التحليل المالي الأساسي'],
        AppLang.en: ['Numerical Accuracy', 'Integrity & Discipline', 'Accounting Standards', 'Financial Reporting'],
        AppLang.es: ['Precisión Numérica', 'Integridad y Rigor', 'Normativa Contable', 'Informes Financieros'],
        AppLang.fr: ['Rigueur Chiffrée', 'Intégrité & Discipline', 'Normes Comptables', 'Analyse Financière'],
      },
      careers: {
        AppLang.ar: ['محاسب مالي أو تكاليف', 'مدقق حسابات', 'محلل تقارير مالية'],
        AppLang.en: ['Financial/Cost Accountant', 'Auditor', 'Financial Reporting Analyst'],
        AppLang.es: ['Contador Financiero/de Costos', 'Auditor', 'Analista Contable'],
        AppLang.fr: ['Comptable / Contrôleur de Gestion', 'Auditeur', 'Analyste Financier'],
      },
      courses: {
        AppLang.ar: ['المحاسبة المالية والإدارية', 'محاسبة التكاليف', 'المراجعة والرقابة الداخلية', 'الأنظمة الضريبية والمعايير'],
        AppLang.en: ['Financial & Managerial Accounting', 'Cost Accounting', 'Auditing & Internal Controls', 'Taxation & Standards'],
        AppLang.es: ['Contabilidad Financiera y de Gestión', 'Contabilidad de Costos', 'Auditoría y Control', 'Fiscalidad y Normas'],
        AppLang.fr: ['Comptabilité Financière & Gestion', 'Comptabilité Analytique', 'Audit & Contrôle Interne', 'Fiscalité & Normes'],
      },
      advice: {
        AppLang.ar: 'يناسب من يحب الدقة والترتيب والوضوح في الأرقام والقواعد المنظمة.',
        AppLang.en: 'Well suited to those who value precision, order, and clear rules around financial records.',
        AppLang.es: 'Ideal para quienes valoran el orden, la exactitud y las reglas claras en las cifras.',
        AppLang.fr: 'Adapté aux profils rigoureux, organisés et attentifs à la clarté des chiffres.',
      },
      icon: Icons.calculate,
    ),
    CareerTrack(
      id: 'finance',
      categoryKey: 'business',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'التمويل والاستثمار وإدارة المخاطر',
        AppLang.en: 'Finance, Investment & Risk',
        AppLang.es: 'Finanzas, Inversión y Riesgo',
        AppLang.fr: 'Finance, Investissement & Risques',
      },
      category: {
        AppLang.ar: 'الأعمال والمحاسبة والتمويل والتسويق',
        AppLang.en: 'Business, Accounting, Finance & Marketing',
        AppLang.es: 'Empresa, Contabilidad, Finanzas y Marketing',
        AppLang.fr: 'Gestion, Comptabilité, Finance & Marketing',
      },
      summary: {
        AppLang.ar: 'دراسة تخصيص رأس المال وتقييم المشاريع والاستثمار وإدارة السيولة والمخاطر المالية.',
        AppLang.en: 'Study of capital allocation, project valuation, investment, liquidity, and financial risk.',
        AppLang.es: 'Estudio de asignación de capital, valoración de proyectos, inversión y riesgo financiero.',
        AppLang.fr: 'Étude de l’allocation du capital, de l’évaluation de projets, de l’investissement et des risques.',
      },
      skills: {
        AppLang.ar: ['التحليل الكمي والمالي', 'تقييم المخاطر والعائد', 'التفكير طويل المدى', 'الاطلاع الاقتصادي'],
        AppLang.en: ['Quantitative & Financial Analysis', 'Risk-Return Evaluation', 'Long-Term Perspective', 'Economic Awareness'],
        AppLang.es: ['Análisis Cuantitativo y Financiero', 'Evaluación de Riesgo y Retorno', 'Visión a Largo Plazo', 'Economía'],
        AppLang.fr: ['Analyse Quantitative & Financière', 'Évaluation Risque/Rendement', 'Vision Long Terme', 'Culture Économique'],
      },
      careers: {
        AppLang.ar: ['محلل مالي', 'مختص ائتمان أو تمويل مشاريع', 'مخطط مالي وميزانيات'],
        AppLang.en: ['Financial Analyst', 'Credit/Project Finance Specialist', 'Budget & Financial Planner'],
        AppLang.es: ['Analista Financiero', 'Especialista en Crédito/Financiación', 'Planificador Financiero'],
        AppLang.fr: ['Analyste Financier', 'Chargé de Financement/Crédit', 'Contrôleur Budgétaire'],
      },
      courses: {
        AppLang.ar: ['التمويل المؤسسي', 'الأسواق والأدوات المالية', 'تقييم الاستثمار والمخاطر', 'الإحصاء والنمذجة المالية'],
        AppLang.en: ['Corporate Finance', 'Financial Markets & Instruments', 'Investment & Risk Valuation', 'Statistics & Financial Modeling'],
        AppLang.es: ['Finanzas Corporativas', 'Mercados e Instrumentos', 'Valoración y Riesgo', 'Estadística Financiera'],
        AppLang.fr: ['Finance d’Entreprise', 'Marchés & Instruments', 'Évaluation & Risques', 'Modélisation Financière'],
      },
      advice: {
        AppLang.ar: 'افرّق بين التعلّم المالي الرصين وبين الشائعات أو الوعود السريعة غير المدروسة.',
        AppLang.en: 'Separate disciplined financial analysis from hype or unverified shortcuts.',
        AppLang.es: 'Distingue el análisis financiero riguroso de las promesas rápidas sin fundamento.',
        AppLang.fr: 'Distinguez l’analyse financière rigoureuse des raccourcis non fondés.',
      },
      icon: Icons.trending_up,
    ),
    CareerTrack(
      id: 'marketing',
      categoryKey: 'business',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'التسويق وإدارة العلامات والأسواق',
        AppLang.en: 'Marketing & Brand Strategy',
        AppLang.es: 'Marketing y Gestión de Marca',
        AppLang.fr: 'Marketing & Stratégie de Marque',
      },
      category: {
        AppLang.ar: 'الأعمال والمحاسبة والتمويل والتسويق',
        AppLang.en: 'Business, Accounting, Finance & Marketing',
        AppLang.es: 'Empresa, Contabilidad, Finanzas y Marketing',
        AppLang.fr: 'Gestion, Comptabilité, Finance & Marketing',
      },
      summary: {
        AppLang.ar: 'فهم سلوك المستهلك ودراسة الأسواق وصياغة القيمة والرسائل التسويقية وإدارة القنوات.',
        AppLang.en: 'Understanding consumer behavior, market research, value positioning, and channel strategy.',
        AppLang.es: 'Comprensión del consumidor, investigación de mercados, posicionamiento y canales.',
        AppLang.fr: 'Compréhension du marché, du comportement client, du positionnement et des canaux.',
      },
      skills: {
        AppLang.ar: ['فهم الجمهور والسوق', 'وضوح الرسالة والكتابة', 'قراءة المؤشرات', 'الإبداع المنضبط'],
        AppLang.en: ['Audience & Market Insight', 'Clear Messaging', 'Metrics Literacy', 'Disciplined Creativity'],
        AppLang.es: ['Análisis de Mercado', 'Claridad en el Mensaje', 'Lectura de Métricas', 'Creatividad'],
        AppLang.fr: ['Analyse Marché & Public', 'Clarté du Message', 'Lecture des Indicateurs', 'Créativité'],
      },
      careers: {
        AppLang.ar: ['أخصائي تسويق ومحتوى', 'باحث سوق وعملاء', 'مدير علامة أو حملات'],
        AppLang.en: ['Marketing/Content Specialist', 'Market & Consumer Researcher', 'Brand/Campaign Manager'],
        AppLang.es: ['Especialista en Marketing', 'Investigador de Mercado', 'Gestor de Marca'],
        AppLang.fr: ['Chargé de Marketing', 'Chargé d’Études Marché', 'Chef de Produit/Marque'],
      },
      courses: {
        AppLang.ar: ['مبادئ التسويق وبحوث السوق', 'سلوك المستهلك', 'إدارة العلامة التجارية والاتصال', 'التسويق الرقمي وتحليل البيانات'],
        AppLang.en: ['Marketing Principles & Market Research', 'Consumer Behavior', 'Brand & Communications', 'Digital Marketing & Analytics'],
        AppLang.es: ['Marketing e Investigación de Mercados', 'Comportamiento del Consumidor', 'Marca y Comunicación', 'Marketing Digital'],
        AppLang.fr: ['Marketing & Études de Marché', 'Comportement Consommateur', 'Marque & Communication', 'Marketing Numérique'],
      },
      advice: {
        AppLang.ar: 'ركّز على الصدق وفهم حاجة المستفيد الحقيقية وقياس النتائج بوضوح.',
        AppLang.en: 'Focus on honest value, real customer needs, and clear measurement of outcomes.',
        AppLang.es: 'Céntrate en el valor real para el cliente y en medir resultados con claridad.',
        AppLang.fr: 'Privilégiez la valeur réelle pour le client et l’évaluation claire des résultats.',
      },
      icon: Icons.campaign,
    ),
    CareerTrack(
      id: 'law',
      categoryKey: 'law_policy',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'القانون والأنظمة والسياسات العامة',
        AppLang.en: 'Law, Regulations & Public Policy',
        AppLang.es: 'Derecho, Normativa y Políticas Públicas',
        AppLang.fr: 'Droit, Réglementation & Politiques Publiques',
      },
      category: {
        AppLang.ar: 'القانون والسياسات',
        AppLang.en: 'Law & Policy',
        AppLang.es: 'Derecho y Políticas',
        AppLang.fr: 'Droit & Politiques',
      },
      summary: {
        AppLang.ar: 'دراسة القواعد القانونية والعقود والالتزام والعدالة وتنظيم الأنشطة المؤسسية والمدنية.',
        AppLang.en: 'Study of legal rules, contracts, compliance, justice, and civil/institutional governance.',
        AppLang.es: 'Estudio de normas jurídicas, contratos, cumplimiento y organización institucional.',
        AppLang.fr: 'Étude des règles juridiques, des contrats, de la conformité et de l’organisation publique.',
      },
      skills: {
        AppLang.ar: ['القراءة الدقيقة للنصوص', 'الحجاج المنطقي والكتابة', 'البحث النظامي', 'الموضوعية'],
        AppLang.en: ['Close Text Analysis', 'Legal Argument & Writing', 'Statutory Research', 'Objectivity'],
        AppLang.es: ['Lectura Precisa', 'Argumentación y Redacción', 'Investigación Jurídica', 'Objetividad'],
        AppLang.fr: ['Analyse Rigoureuse des Textes', 'Argumentation & Rédaction', 'Recherche Juridique', 'Objectivité'],
      },
      careers: {
        AppLang.ar: ['باحث قانوني', 'مستشار عقود وامتثال', 'محامٍ أو ممارس قانوني (حسب الأنظمة)'],
        AppLang.en: ['Legal Researcher', 'Contracts & Compliance Advisor', 'Legal Practitioner (per jurisdiction)'],
        AppLang.es: ['Investigador Jurídico', 'Asesor de Contratos/Cumplimiento', 'Abogado (según normativa)'],
        AppLang.fr: ['Juriste / Chargé de Conformité', 'Conseiller Contrats', 'Avocat (selon cadre national)'],
      },
      courses: {
        AppLang.ar: ['المدخل إلى العلوم القانونية', 'القانون المدني والتجاري', 'القانون الإداري والدستوري', 'صياغة العقود والالتزام'],
        AppLang.en: ['Introduction to Law', 'Civil & Commercial Law', 'Administrative & Constitutional Law', 'Contracts & Compliance'],
        AppLang.es: ['Introducción al Derecho', 'Derecho Civil y Mercantil', 'Derecho Administrativo y Constitucional', 'Contratos'],
        AppLang.fr: ['Introduction au Droit', 'Droit Civil & Commercial', 'Droit Administratif & Constitutionnel', 'Contrats'],
      },
      advice: {
        AppLang.ar: 'يتطلب صبراً على القراءة المتأنية والصياغة الدقيقة والالتزام بالأطر النظامية.',
        AppLang.en: 'Requires patience with careful reading, precise drafting, and adherence to legal frameworks.',
        AppLang.es: 'Requiere paciencia en la lectura detallada, redacción precisa y apego a la norma.',
        AppLang.fr: 'Demande de la rigueur de lecture, une rédaction précise et le respect des cadres légaux.',
      },
      icon: Icons.gavel,
    ),
    CareerTrack(
      id: 'ux_design',
      categoryKey: 'design',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'تصميم تجربة المستخدم والواجهات الرقمية',
        AppLang.en: 'UX & Digital Product Design',
        AppLang.es: 'Diseño UX y Productos Digitales',
        AppLang.fr: 'Design UX & Produits Numériques',
      },
      category: {
        AppLang.ar: 'التصميم',
        AppLang.en: 'Design',
        AppLang.es: 'Diseño',
        AppLang.fr: 'Design',
      },
      summary: {
        AppLang.ar: 'تنظيم تدفق المعلومات وتصميم واجهات واضحة وميسّرة للمستخدمين عبر المواقع والتطبيقات.',
        AppLang.en: 'Structuring information flows and designing clear, accessible interfaces for web and apps.',
        AppLang.es: 'Organización de flujos de información y diseño de interfaces claras y accesibles.',
        AppLang.fr: 'Structuration des parcours et conception d’interfaces claires et accessibles.',
      },
      skills: {
        AppLang.ar: ['تنظيم المعلومات', 'التعاطف مع المستخدم', 'الوضوح البصري', 'اختبار الاستخدام'],
        AppLang.en: ['Information Architecture', 'User Empathy', 'Visual Clarity', 'Usability Testing'],
        AppLang.es: ['Arquitectura de Información', 'Empatía con el Usuario', 'Claridad Visual', 'Pruebas de Uso'],
        AppLang.fr: ['Architecture de l’Information', 'Écoute Utilisateur', 'Clarté Visuelle', 'Tests d’Usage'],
      },
      careers: {
        AppLang.ar: ['مصمم تجربة مستخدم (UX)', 'مصمم واجهات (UI)', 'مصمم منتجات رقمية'],
        AppLang.en: ['UX Designer', 'UI Designer', 'Digital Product Designer'],
        AppLang.es: ['Diseñador UX', 'Diseñador UI', 'Diseñador de Producto Digital'],
        AppLang.fr: ['Designer UX', 'Designer UI', 'Designer Produit Numérique'],
      },
      courses: {
        AppLang.ar: ['أسس التصميم والطباعة والألوان', 'بحث المستخدم وتنظيم المحتوى', 'النماذج الأولية التفاعلية', 'إمكانية الوصول وسهولة الاستخدام'],
        AppLang.en: ['Design, Typography & Color Basics', 'User Research & IA', 'Interactive Prototyping', 'Accessibility & Usability'],
        AppLang.es: ['Fundamentos de Diseño y Tipografía', 'Investigación y Arquitectura', 'Prototipado', 'Accesibilidad'],
        AppLang.fr: ['Fondamentaux Design & Typo', 'Recherche Utilisateur', 'Prototypage Interactif', 'Accessibilité'],
      },
      advice: {
        AppLang.ar: 'اجعل الوضوح والسهولة في القراءة مقدّمين على الزخرفة الكثيرة.',
        AppLang.en: 'Prioritize clarity and readability over visual clutter.',
        AppLang.es: 'Prioriza la claridad y legibilidad por encima del exceso visual.',
        AppLang.fr: 'Privilégiez la clarté et la lisibilité avant tout ornement superflu.',
      },
      icon: Icons.design_services,
    ),
    CareerTrack(
      id: 'languages_edu',
      categoryKey: 'humanities',
      isUniversityDegree: true,
      trackType: {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Degree',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      title: {
        AppLang.ar: 'اللغات والترجمة وعلم النفس والتربية',
        AppLang.en: 'Languages, Translation, Psychology & Education',
        AppLang.es: 'Idiomas, Traducción, Psicología y Educación',
        AppLang.fr: 'Langues, Traduction, Psychologie & Éducation',
      },
      category: {
        AppLang.ar: 'الإنسانيات واللغات والتربية',
        AppLang.en: 'Humanities, Languages & Education',
        AppLang.es: 'Humanidades, Idiomas y Educación',
        AppLang.fr: 'Lettres, Langues & Éducation',
      },
      summary: {
        AppLang.ar: 'تنمية المهارات اللغوية والترجمة التحريرية وفهم السلوك الإنساني وأساليب التعليم والتوجيه.',
        AppLang.en: 'Developing language mastery, translation, understanding human behavior, and teaching methods.',
        AppLang.es: 'Desarrollo lingüístico, traducción, comprensión del comportamiento y pedagogía.',
        AppLang.fr: 'Maîtrise des langues, traduction, compréhension humaine et pédagogie.',
      },
      skills: {
        AppLang.ar: ['الصياغة والتحرير اللغوي', 'الإنصات والفهم الإنساني', 'تبسيط المفاهيم وشرحها', 'البحث النوعي'],
        AppLang.en: ['Writing & Editing', 'Active Listening', 'Clear Explanation', 'Qualitative Inquiry'],
        AppLang.es: ['Redacción y Edición', 'Escucha Activa', 'Explicación Clara', 'Análisis Cualitativo'],
        AppLang.fr: ['Rédaction & Édition', 'Écoute Attentive', 'Pédagogie & Clarté', 'Analyse Qualitative'],
      },
      careers: {
        AppLang.ar: ['مترجم أو مدقق لغوي', 'معلم أو ميسّر تعليمي', 'باحث تربوي أو نفسي'],
        AppLang.en: ['Translator/Editor', 'Educator/Learning Facilitator', 'Educational/Behavioral Researcher'],
        AppLang.es: ['Traductor/Editor', 'Docente/Facilitador', 'Investigador Educativo'],
        AppLang.fr: ['Traducteur/Réviseur', 'Enseignant/Formateur', 'Chargé d’Études'],
      },
      courses: {
        AppLang.ar: ['النحو والصرف والبلاغة والتحرير', 'أسس الترجمة والمصطلحات', 'مبادئ علم النفس والاجتماع', 'طرق التدريس وتصميم المناهج'],
        AppLang.en: ['Grammar, Rhetoric & Composition', 'Translation & Terminology', 'Psychology & Sociology Foundations', 'Teaching & Curriculum'],
        AppLang.es: ['Gramática, Retórica y Redacción', 'Traducción y Terminología', 'Psicología y Sociología', 'Pedagogía'],
        AppLang.fr: ['Grammaire, Rhétorique & Rédaction', 'Traduction & Terminologie', 'Psychologie & Sociologie', 'Pédagogie'],
      },
      advice: {
        AppLang.ar: 'القراءة الواسعة والكتابة المنتظمة هما حجر الأساس في هذا المسار.',
        AppLang.en: 'Wide reading and regular writing are foundational in this track.',
        AppLang.es: 'Leer con amplitud y escribir con regularidad es clave en este camino.',
        AppLang.fr: 'Lire beaucoup et écrire régulièrement constituent le socle de ce parcours.',
      },
      icon: Icons.menu_book,
    ),
    CareerTrack(
      id: 'fine_arts_crafts',
      categoryKey: 'crafts_agri',
      isUniversityDegree: false,
      trackType: {
        AppLang.ar: 'مسار حرفي وتطبيقي',
        AppLang.en: 'Hands-On Craft Track',
        AppLang.es: 'Ruta Artesanal y Práctica',
        AppLang.fr: 'Parcours Artisanal & Pratique',
      },
      title: {
        AppLang.ar: 'الفنون التشكيلية والحرف اليدوية',
        AppLang.en: 'Fine Arts & Applied Crafts',
        AppLang.es: 'Bellas Artes y Artes Aplicadas',
        AppLang.fr: 'Beaux-Arts & Métiers d’Art',
      },
      category: {
        AppLang.ar: 'الفنون والحرف والزراعة العملية',
        AppLang.en: 'Arts, Trades & Practical Farming',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      summary: {
        AppLang.ar: 'إنتاج أعمال فنية وحرفية ملموسة باستخدام الرسم والنحت والخزف والخامات الطبيعية والتطبيقية.',
        AppLang.en: 'Creating tangible artworks and craft pieces using drawing, sculpture, ceramics, and raw materials.',
        AppLang.es: 'Creación de obras y piezas artesanales mediante dibujo, escultura, cerámica y materiales.',
        AppLang.fr: 'Création d’œuvres et pièces artisanales : dessin, sculpture, céramique et matières.',
      },
      skills: {
        AppLang.ar: ['الإحساس باللون والشكل', 'مهارة اليد والتطبيق', 'الصبر والتجريب', 'إتقان الخامات'],
        AppLang.en: ['Color & Form Sense', 'Manual Dexterity', 'Patience & Experimentation', 'Material Mastery'],
        AppLang.es: ['Sentido del Color y Forma', 'Destreza Manual', 'Paciencia y Práctica', 'Manejo de Materiales'],
        AppLang.fr: ['Sens des Formes & Couleurs', 'Dextérité Manuelle', 'Patience & Pratique', 'Maîtrise des Matières'],
      },
      careers: {
        AppLang.ar: ['فنان تشكيلي أو حرفي', 'مصمم قطع فنية وحرفية', 'مؤطر ورش فنية وتطبيقية'],
        AppLang.en: ['Visual Artist/Craftsperson', 'Applied Craft Maker', 'Workshop Instructor'],
        AppLang.es: ['Artista Plástico/Artesano', 'Creador de Piezas', 'Instructor de Taller'],
        AppLang.fr: ['Artiste Plasticien/Artisan', 'Créateur d’Objets', 'Animateur d’Atelier'],
      },
      courses: {
        AppLang.ar: ['أسس الرسم والتكوين', 'الخزف والنحت وتشكيل الخامات', 'نظريات اللون والمنظور', 'إعداد معرض أو ملف أعمال'],
        AppLang.en: ['Drawing & Composition', 'Ceramics, Sculpture & Materials', 'Color & Perspective', 'Portfolio & Exhibition'],
        AppLang.es: ['Dibujo y Composición', 'Cerámica, Escultura y Materiales', 'Color y Perspectiva', 'Portafolio'],
        AppLang.fr: ['Dessin & Composition', 'Céramique, Sculpture & Matières', 'Couleur & Perspective', 'Portfolio'],
      },
      advice: {
        AppLang.ar: 'داوم على التمرين اليومي وتوثيق أعمالك بمراحلها المختلفة.',
        AppLang.en: 'Practice consistently and document your work from sketch to finished piece.',
        AppLang.es: 'Practica a diario y documenta cada etapa de tus creaciones.',
        AppLang.fr: 'Pratiquez régulièrement et documentez chaque étape de vos réalisations.',
      },
      icon: Icons.palette,
    ),
    CareerTrack(
      id: 'trades_mech_elec',
      categoryKey: 'crafts_agri',
      isUniversityDegree: false,
      trackType: {
        AppLang.ar: 'مسار حرفي ومهني عملي',
        AppLang.en: 'Technical Trade Track',
        AppLang.es: 'Oficio Técnico Práctico',
        AppLang.fr: 'Métier Technique Pratique',
      },
      title: {
        AppLang.ar: 'النجارة والتمديدات الكهربائية والسباكة والحرف الفنية',
        AppLang.en: 'Carpentry, Electrical Wiring, Plumbing & Trades',
        AppLang.es: 'Carpintería, Instalaciones Eléctricas, Fontanería y Oficios',
        AppLang.fr: 'Menuiserie, Électricité, Plomberie & Métiers Techniques',
      },
      category: {
        AppLang.ar: 'الفنون والحرف والزراعة العملية',
        AppLang.en: 'Arts, Trades & Practical Farming',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      summary: {
        AppLang.ar: 'تنفيذ وصيانة الأعمال الخشبية والنجارة والتمديدات الكهربائية والسباكة والصيانة العملية وفق معايير السلامة.',
        AppLang.en: 'Executing and maintaining woodwork, electrical wiring, plumbing, and practical repairs safely.',
        AppLang.es: 'Ejecución y mantenimiento en carpintería, instalaciones eléctricas, fontanería y reparación.',
        AppLang.fr: 'Réalisation et entretien en menuiserie, électricité, plomberie et maintenance.',
      },
      skills: {
        AppLang.ar: ['قواعد السلامة المهنية', 'دقة القياس والتركيب', 'تشخيص الأعطال وإصلاحها', 'استخدام العدد والأدوات'],
        AppLang.en: ['Occupational Safety', 'Measurement & Fitting', 'Fault Diagnosis & Repair', 'Tool Mastery'],
        AppLang.es: ['Seguridad Laboral', 'Medición y Montaje', 'Diagnóstico y Reparación', 'Uso de Herramientas'],
        AppLang.fr: ['Sécurité au Travail', 'Précision de Pose', 'Diagnostic & Réparation', 'Maîtrise des Outils'],
      },
      careers: {
        AppLang.ar: ['فني نجارة أو أثاث', 'فني تمديدات وصيانة كهربائية', 'فني تمديدات وصيانة صحية/سباكة'],
        AppLang.en: ['Carpenter/Woodworker', 'Electrical Wiring/Maintenance Tech', 'Plumbing/Sanitary Tech'],
        AppLang.es: ['Carpintero', 'Técnico Electricista', 'Fontanero / Técnico Sanitario'],
        AppLang.fr: ['Menuisier', 'Électricien d’Équipement', 'Plombier / Technicien'],
      },
      courses: {
        AppLang.ar: ['السلامة المهنية وقراءة المخططات البسيطة', 'أعمال النجارة والأخشاب والقياس', 'التمديدات الكهربائية والوقاية', 'تمديدات المياه والسباكة والصيانة'],
        AppLang.en: ['Job Safety & Basic Schematics', 'Carpentry & Woodwork', 'Electrical Wiring & Protection', 'Plumbing & Maintenance'],
        AppLang.es: ['Seguridad y Esquemas Básicos', 'Carpintería y Madera', 'Instalaciones Eléctricas', 'Fontanería y Mantenimiento'],
        AppLang.fr: ['Sécurité & Schémas de Base', 'Menuiserie & Bois', 'Installation Électrique', 'Plomberie & Entretien'],
      },
      advice: {
        AppLang.ar: 'السلامة أولاً ثم دقة القياس والالتزام بالمواصفات الفنية في كل خطوة.',
        AppLang.en: 'Safety first, followed by accurate measurement and clean workmanship at every step.',
        AppLang.es: 'Primero la seguridad, luego la medición precisa y el buen acabado en cada paso.',
        AppLang.fr: 'La sécurité d’abord, puis la précision des mesures et la qualité d’exécution.',
      },
      icon: Icons.handyman,
    ),
    CareerTrack(
      id: 'sewing_tailoring',
      categoryKey: 'crafts_agri',
      isUniversityDegree: false,
      trackType: {
        AppLang.ar: 'مسار حرفي وتطبيقي',
        AppLang.en: 'Hands-On Craft Track',
        AppLang.es: 'Ruta Artesanal y Práctica',
        AppLang.fr: 'Parcours Artisanal & Pratique',
      },
      title: {
        AppLang.ar: 'الخياطة والتفصيل والحرف النسيجية',
        AppLang.en: 'Sewing, Tailoring & Textile Craft',
        AppLang.es: 'Costura, Patronaje y Artes Textiles',
        AppLang.fr: 'Couture, Modélisme & Arts Textiles',
      },
      category: {
        AppLang.ar: 'الفنون والحرف والزراعة العملية',
        AppLang.en: 'Arts, Trades & Practical Farming',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      summary: {
        AppLang.ar: 'أخذ المقاسات ورسم الباترون واختيار الأقمشة وتفصيل وخياطة وتعديل الملابس والمنسوجات بإتقان.',
        AppLang.en: 'Taking measurements, drafting patterns, selecting fabrics, and tailoring or altering garments.',
        AppLang.es: 'Toma de medidas, patronaje, selección de telas, confección y arreglos textiles.',
        AppLang.fr: 'Prise de mesures, patronage, choix des tissus, confection et retouches.',
      },
      skills: {
        AppLang.ar: ['أخذ المقاسات والباترون', 'معرفة أنواع الأقمشة', 'تشغيل ماكينات الخياطة والتشطيب', 'التركيز والصبر'],
        AppLang.en: ['Measurements & Pattern Drafting', 'Fabric Knowledge', 'Sewing & Finishing', 'Patience & Precision'],
        AppLang.es: ['Medidas y Patronaje', 'Conocimiento de Tejidos', 'Costura y Acabados', 'Precisión'],
        AppLang.fr: ['Mesures & Patronage', 'Connaissance des Tissus', 'Couture & Finitions', 'Précision'],
      },
      careers: {
        AppLang.ar: ['مصمم باترون ومفصّل', 'خياط ومعدّل ملابس', 'منتج منسوجات وحرف يدوية'],
        AppLang.en: ['Pattern Maker/Tailor', 'Garment Sewer/Alterations Specialist', 'Textile Craft Maker'],
        AppLang.es: ['Patronista/Sastre', 'Costurero/Arreglos', 'Artesano Textil'],
        AppLang.fr: ['Modéliste/Couturier', 'Retoucheur/Confectionneur', 'Créateur Textile'],
      },
      courses: {
        AppLang.ar: ['أساسيات المقاسات والباترون', 'خصائص الأقمشة والقص', 'تقنيات الغرز وماكينات الخياطة', 'التشطيب والتعديلات'],
        AppLang.en: ['Measurements & Basic Patterns', 'Fabrics & Cutting', 'Stitching & Sewing Machines', 'Finishing & Alterations'],
        AppLang.es: ['Medidas y Patrones Base', 'Tejidos y Corte', 'Costura y Máquinas', 'Acabados y Arreglos'],
        AppLang.fr: ['Mesures & Patrons de Base', 'Tissus & Coupe', 'Couture & Machines', 'Finitions & Retouches'],
      },
      advice: {
        AppLang.ar: 'ابدأ بالقطع البسيطة وضبط القياسات والتشطيب الداخلي قبل الانتقال للتصاميم المعقدة.',
        AppLang.en: 'Start with simple garments and clean inner finishing before tackling complex designs.',
        AppLang.es: 'Empieza con prendas sencillas y buenos acabados antes de diseños complejos.',
        AppLang.fr: 'Commencez par des pièces simples et des finitions soignées avant les modèles complexes.',
      },
      icon: Icons.checkroom,
    ),
    CareerTrack(
      id: 'practical_farming',
      categoryKey: 'crafts_agri',
      isUniversityDegree: false,
      trackType: {
        AppLang.ar: 'مسار زراعي عملي وميداني',
        AppLang.en: 'Practical Farming Track',
        AppLang.es: 'Ruta Agrícola Práctica',
        AppLang.fr: 'Parcours Agricole Pratique',
      },
      title: {
        AppLang.ar: 'الزراعة العملية ورعاية المحاصيل والحدائق',
        AppLang.en: 'Practical Farming, Crop Care & Horticulture',
        AppLang.es: 'Agricultura Práctica, Cultivos y Jardinería',
        AppLang.fr: 'Agriculture Pratique, Cultures & Horticulture',
      },
      category: {
        AppLang.ar: 'الفنون والحرف والزراعة العملية',
        AppLang.en: 'Arts, Trades & Practical Farming',
        AppLang.es: 'Artes, Oficios y Agricultura',
        AppLang.fr: 'Arts, Métiers & Agriculture',
      },
      summary: {
        AppLang.ar: 'العمل الميداني في تجهيز التربة، الزراعة، الري المنتظم، رعاية المحاصيل والنباتات، والحصاد والفرز.',
        AppLang.en: 'Hands-on field work in soil preparation, planting, irrigation, crop and plant care, and harvesting.',
        AppLang.es: 'Trabajo práctico en preparación de suelo, siembra, riego, cuidado de cultivos y cosecha.',
        AppLang.fr: 'Travail concret : préparation des sols, semis, arrosage, soin des cultures et récolte.',
      },
      skills: {
        AppLang.ar: ['رعاية النباتات والمحاصيل', 'تنظيم الري والتربة', 'الملاحظة اليومية للنمو', 'التحمل والعمل الميداني'],
        AppLang.en: ['Crop & Plant Care', 'Irrigation & Soil Routine', 'Daily Growth Observation', 'Field Endurance'],
        AppLang.es: ['Cuidado de Cultivos', 'Riego y Suelo', 'Observación Diaria', 'Resistencia en Campo'],
        AppLang.fr: ['Soin des Cultures', 'Arrosage & Sols', 'Observation Quotidienne', 'Travail de Terrain'],
      },
      careers: {
        AppLang.ar: ['مزارع أو فني إنتاج نباتي', 'منسق مشاتل وحدائق', 'مشرف رعاية محاصيل وري'],
        AppLang.en: ['Farmer/Crop Care Worker', 'Nursery & Garden Specialist', 'Irrigation & Crop Supervisor'],
        AppLang.es: ['Agricultor/Cuidado de Cultivos', 'Viverista / Jardinería', 'Supervisor de Riego y Cultivos'],
        AppLang.fr: ['Maraîcher / Soin des Cultures', 'Pépiniériste / Jardinage', 'Suivi Irrigation & Récoltes'],
      },
      courses: {
        AppLang.ar: ['تجهيز التربة والأسمدة والكمبوست', 'البذور والشتلات والزراعة الموسمية', 'جدولة الري وحفظ المياه', 'العناية بالمحاصيل والوقاية الآمنة'],
        AppLang.en: ['Soil Prep & Composting', 'Seeds, Seedlings & Seasonal Planting', 'Irrigation Scheduling & Water Care', 'Crop Care & Safe Protection'],
        AppLang.es: ['Preparación de Suelo y Compost', 'Semillas y Siembra por Temporada', 'Riego y Cuidado del Agua', 'Cuidado de Cultivos'],
        AppLang.fr: ['Préparation des Sols & Compost', 'Semis & Cultures de Saison', 'Arrosage & Gestion de l’Eau', 'Soin des Cultures'],
      },
      advice: {
        AppLang.ar: 'دوّن مواعيد الزراعة والري وملاحظات النمو لتتعلم من كل موسم عملياً.',
        AppLang.en: 'Keep a simple log of planting dates, watering, and crop growth to learn every season.',
        AppLang.es: 'Anota fechas de siembra, riego y crecimiento para aprender en cada temporada.',
        AppLang.fr: 'Notez semis, arrosages et observations pour progresser à chaque saison.',
      },
      icon: Icons.grass,
    ),
  ];

  static const List<LibraryBook> libraryBooks = [
    LibraryBook(
      id: 'b_covey',
      shelfKey: 'habits',
      shelfLabel: {
        AppLang.ar: 'العادات والفعالية',
        AppLang.en: 'Habits & Effectiveness',
        AppLang.es: 'Hábitos y Efectividad',
        AppLang.fr: 'Habitudes & Efficacité',
      },
      title: {
        AppLang.ar: 'العادات السبع للناس الأكثر فعالية',
        AppLang.en: 'The 7 Habits of Highly Effective People',
        AppLang.es: 'Los 7 Hábitos de la Gente Altamente Efectiva',
        AppLang.fr: 'Les 7 Habitudes de ceux qui réalisent tout ce qu’ils entreprennent',
      },
      author: {
        AppLang.ar: 'ستيفن ر. كوفي (Stephen R. Covey)',
        AppLang.en: 'Stephen R. Covey',
        AppLang.es: 'Stephen R. Covey',
        AppLang.fr: 'Stephen R. Covey',
      },
      benefit: {
        AppLang.ar: 'يساعد الطالب على المبادرة الذاتية، تحديد الأولويات المهمة قبل العاجلة، وتنمية الثقة والعمل التعاوني.',
        AppLang.en: 'Helps students build proactivity, prioritize important goals over urgent noise, and collaborate effectively.',
        AppLang.es: 'Ayuda a desarrollar proactividad, priorizar lo importante y colaborar con responsabilidad.',
        AppLang.fr: 'Aide à cultiver la proactivité, la priorisation des objectifs et la coopération.',
      },
      icon: Icons.auto_awesome_mosaic_outlined,
    ),
    LibraryBook(
      id: 'b_atomic',
      shelfKey: 'habits',
      shelfLabel: {
        AppLang.ar: 'العادات والفعالية',
        AppLang.en: 'Habits & Effectiveness',
        AppLang.es: 'Hábitos y Efectividad',
        AppLang.fr: 'Habitudes & Efficacité',
      },
      title: {
        AppLang.ar: 'العادات الذرية',
        AppLang.en: 'Atomic Habits',
        AppLang.es: 'Hábitos Atómicos',
        AppLang.fr: 'Un rien peut tout changer',
      },
      author: {
        AppLang.ar: 'جيمس كلير (James Clear)',
        AppLang.en: 'James Clear',
        AppLang.es: 'James Clear',
        AppLang.fr: 'James Clear',
      },
      benefit: {
        AppLang.ar: 'يوضّح كيف تبني التحسينات اليومية الصغيرة نظاماً دراسياً ومهنياً ثابتاً دون إرهاق مفاجئ.',
        AppLang.en: 'Shows how small daily improvements create sustainable study and skill systems over time.',
        AppLang.es: 'Explica cómo pequeñas mejoras diarias construyen sistemas de estudio y oficio duraderos.',
        AppLang.fr: 'Montre comment de petites améliorations quotidiennes bâtissent des progrès durables.',
      },
      icon: Icons.repeat,
    ),
    LibraryBook(
      id: 'b_rich_dad',
      shelfKey: 'finance',
      shelfLabel: {
        AppLang.ar: 'الوعي المالي',
        AppLang.en: 'Financial Awareness',
        AppLang.es: 'Educación Financiera',
        AppLang.fr: 'Culture Financière',
      },
      title: {
        AppLang.ar: 'الأب الغني والأب الفقير',
        AppLang.en: 'Rich Dad Poor Dad',
        AppLang.es: 'Padre Rico, Padre Pobre',
        AppLang.fr: 'Père Riche, Père Pauvre',
      },
      author: {
        AppLang.ar: 'روبرت ت. كيوساكي (Robert T. Kiyosaki)',
        AppLang.en: 'Robert T. Kiyosaki',
        AppLang.es: 'Robert T. Kiyosaki',
        AppLang.fr: 'Robert T. Kiyosaki',
      },
      benefit: {
        AppLang.ar: 'يقرّب للطالب مفاهيم الثقافة المالية، والفرق بين الأصول والالتزامات، وأهمية التعلّم المستمر حول المال.',
        AppLang.en: 'Introduces financial literacy, the distinction between assets and liabilities, and continuous financial learning.',
        AppLang.es: 'Acercamiento a la cultura financiera, activos frente a pasivos y aprendizaje continuo.',
        AppLang.fr: 'Initie à la culture financière, à la distinction actifs/passifs et à l’apprentissage continu.',
      },
      icon: Icons.account_balance_wallet_outlined,
    ),
    LibraryBook(
      id: 'b_psych_money',
      shelfKey: 'finance',
      shelfLabel: {
        AppLang.ar: 'الوعي المالي',
        AppLang.en: 'Financial Awareness',
        AppLang.es: 'Educación Financiera',
        AppLang.fr: 'Culture Financière',
      },
      title: {
        AppLang.ar: 'سيكولوجية المال',
        AppLang.en: 'The Psychology of Money',
        AppLang.es: 'La Psicología del Dinero',
        AppLang.fr: 'Psychologie de l’Argent',
      },
      author: {
        AppLang.ar: 'مورغان هاوسل (Morgan Housel)',
        AppLang.en: 'Morgan Housel',
        AppLang.es: 'Morgan Housel',
        AppLang.fr: 'Morgan Housel',
      },
      benefit: {
        AppLang.ar: 'يركّز على الصبر وتجنّب القرارات العاطفية والادخار الواقعي وبناء الاستقرار طويل المدى.',
        AppLang.en: 'Highlights patience, avoiding emotional financial decisions, and steady long-term stability.',
        AppLang.es: 'Destaca la paciencia, evitar decisiones impulsivas y construir estabilidad a largo plazo.',
        AppLang.fr: 'Met l’accent sur la patience, la maîtrise des émotions et la stabilité à long terme.',
      },
      icon: Icons.savings_outlined,
    ),
    LibraryBook(
      id: 'b_mars_venus',
      shelfKey: 'communication',
      shelfLabel: {
        AppLang.ar: 'التواصل وفهم الآخرين',
        AppLang.en: 'Communication & Empathy',
        AppLang.es: 'Comunicación y Empatía',
        AppLang.fr: 'Communication & Écoute',
      },
      title: {
        AppLang.ar: 'الرجال من المريخ والنساء من الزهرة',
        AppLang.en: 'Men Are from Mars, Women Are from Venus',
        AppLang.es: 'Los Hombres Son de Marte, las Mujeres Son de Venus',
        AppLang.fr: 'Les Hommes viennent de Mars, les Femmes viennent de Vénus',
      },
      author: {
        AppLang.ar: 'جون غراي (John Gray)',
        AppLang.en: 'John Gray',
        AppLang.es: 'John Gray',
        AppLang.fr: 'John Gray',
      },
      benefit: {
        AppLang.ar: 'يساعد الطالب على فهم اختلاف أساليب التعبير والتواصل واحترام وجهات النظر في العلاقات والحياة العملية.',
        AppLang.en: 'Helps students recognize differences in communication styles and build mutual understanding in life and work.',
        AppLang.es: 'Ayuda a comprender distintos estilos de comunicación y fomentar el entendimiento mutuo.',
        AppLang.fr: 'Aide à mieux comprendre les différences de communication dans la vie et le travail.',
      },
      icon: Icons.people_outline,
    ),
    LibraryBook(
      id: 'b_carnegie',
      shelfKey: 'communication',
      shelfLabel: {
        AppLang.ar: 'التواصل وفهم الآخرين',
        AppLang.en: 'Communication & Empathy',
        AppLang.es: 'Comunicación y Empatía',
        AppLang.fr: 'Communication & Écoute',
      },
      title: {
        AppLang.ar: 'كيف تكسب الأصدقاء وتؤثر في الناس',
        AppLang.en: 'How to Win Friends and Influence People',
        AppLang.es: 'Cómo Ganar Amigos e Influir sobre las Personas',
        AppLang.fr: 'Comment se faire des amis et influencer les autres',
      },
      author: {
        AppLang.ar: 'ديل كارنيغي (Dale Carnegie)',
        AppLang.en: 'Dale Carnegie',
        AppLang.es: 'Dale Carnegie',
        AppLang.fr: 'Dale Carnegie',
      },
      benefit: {
        AppLang.ar: 'ينمّي مهارات الإصغاء الصادق، التقدير، واللباقة في فرق الدراسة والعمل والمجتمع.',
        AppLang.en: 'Strengthens genuine listening, appreciation, and constructive rapport in study teams and workplaces.',
        AppLang.es: 'Fortalece la escucha sincera, el respeto y el trato constructivo en equipos.',
        AppLang.fr: 'Développe l’écoute sincère, la courtoisie et la qualité des échanges en équipe.',
      },
      icon: Icons.handshake_outlined,
    ),
    LibraryBook(
      id: 'b_mindset',
      shelfKey: 'mindset',
      shelfLabel: {
        AppLang.ar: 'العقلية والهدف',
        AppLang.en: 'Mindset & Purpose',
        AppLang.es: 'Mentalidad y Propósito',
        AppLang.fr: 'État d’Esprit & Sens',
      },
      title: {
        AppLang.ar: 'العقلية (Mindset)',
        AppLang.en: 'Mindset: The New Psychology of Success',
        AppLang.es: 'Mindset: La Actitud del Éxito',
        AppLang.fr: 'État d’esprit',
      },
      author: {
        AppLang.ar: 'كارول س. دويك (Carol S. Dweck)',
        AppLang.en: 'Carol S. Dweck',
        AppLang.es: 'Carol S. Dweck',
        AppLang.fr: 'Carol S. Dweck',
      },
      benefit: {
        AppLang.ar: 'يشجّع الطالب على رؤية القدرات كمهارات قابلة للتطوير بالمثابرة والتعلّم من الأخطاء.',
        AppLang.en: 'Encourages viewing abilities as skills that grow through effort, strategy, and learning from setbacks.',
        AppLang.es: 'Impulsa a ver las capacidades como habilidades que crecen con esfuerzo y aprendizaje.',
        AppLang.fr: 'Encourage à voir les capacités comme des compétences qui grandissent par l’effort.',
      },
      icon: Icons.psychology_alt_outlined,
    ),
    LibraryBook(
      id: 'b_meaning',
      shelfKey: 'mindset',
      shelfLabel: {
        AppLang.ar: 'العقلية والهدف',
        AppLang.en: 'Mindset & Purpose',
        AppLang.es: 'Mentalidad y Propósito',
        AppLang.fr: 'État d’Esprit & Sens',
      },
      title: {
        AppLang.ar: 'البحث عن المعنى',
        AppLang.en: 'Man’s Search for Meaning',
        AppLang.es: 'El Hombre en Busca de Sentido',
        AppLang.fr: 'Découvrir un sens à sa vie',
      },
      author: {
        AppLang.ar: 'فيكتور إ. فرانكل (Viktor E. Frankl)',
        AppLang.en: 'Viktor E. Frankl',
        AppLang.es: 'Viktor E. Frankl',
        AppLang.fr: 'Viktor E. Frankl',
      },
      benefit: {
        AppLang.ar: 'يعمّق وعي الطالب بالمسؤولية والهدف والصمود الداخلي عند مواجهة الظروف الصعبة.',
        AppLang.en: 'Deepens awareness of personal responsibility, purpose, and inner resilience during difficult times.',
        AppLang.es: 'Profundiza en la responsabilidad personal, el propósito y la resiliencia ante adversidades.',
        AppLang.fr: 'Approfondit le sens des responsabilités, du but et de la résilience face aux épreuves.',
      },
      icon: Icons.compass_calibration_outlined,
    ),
  ];

  final List<CommunityComment> comments = [
    CommunityComment(
      id: 'init_1',
      role: CommentRole.student,
      authorName: 'طالب مرحلة ثانوية',
      topicKey: 'business',
      content: 'سعدت بوجود التفرقة بين إدارة الأعمال والمحاسبة والتمويل والتسويق، لأنها كانت تبدو لي متشابهة.',
      createdAt: DateTime(2026, 12, 1),
    ),
    CommunityComment(
      id: 'init_2',
      role: CommentRole.parent,
      authorName: 'ولي أمر',
      topicKey: 'crafts_agri',
      content: 'إبراز المسارات الحرفية والزراعة العملية والنجارة والكهرباء والخياطة خطوة واقعية ومفيدة للطلبة.',
      createdAt: DateTime(2026, 12, 1),
    ),
    CommunityComment(
      id: 'init_3',
      role: CommentRole.university,
      authorName: 'مكتب الإرشاد الأكاديمي',
      topicKey: 'general',
      content: 'التنويه بأن الاختبار استرشادي وليس مضموناً بنسبة 100% يساعد الطلبة على استكمال البحث ومراجعة الخطط الدراسية.',
      createdAt: DateTime(2026, 12, 2),
    ),
  ];

  // ===========================================================================
  // QUIZ 1: ACADEMIC FIELD ASSESSMENT (20 QUESTIONS)
  // ===========================================================================
  List<QuizQuestion> _buildAcademicQuiz() {
    const List> raw = [
      {
        'q': {
          AppLang.ar: '1. أي نشاط دراسي تستمتع به أكثر عند قراءة موضوع جديد؟',
          AppLang.en: '1. Which study activity do you enjoy most when learning a new topic?',
          AppLang.es: '1. ¿Qué actividad de estudio disfrutas más al aprender un tema nuevo?',
          AppLang.fr: '1. Quelle activité d’étude préférez-vous en découvrant un sujet ?',
        },
        'opts': [
          {'k': 'tech', 't': {AppLang.ar: 'تجربة البرمجة وبناء الأنظمة وفهم الخوارزميات', AppLang.en: 'Coding, building systems, and understanding algorithms', AppLang.es: 'Programar, crear sistemas y entender algoritmos', AppLang.fr: 'Programmer, concevoir des systèmes et algorithmes'}},
          {'k': 'health', 't': {AppLang.ar: 'فهم وظائف الأعضاء والأمراض والعلوم الحيوية', AppLang.en: 'Understanding physiology, health, and biosciences', AppLang.es: 'Entender fisiología, salud y biociencias', AppLang.fr: 'Comprendre la physiologie, la santé et les sciences du vivant'}},
          {'k': 'engineering', 't': {AppLang.ar: 'تحليل القوانين الفيزيائية وتصميم الهياكل أو الدوائر أو البيئة', AppLang.en: 'Applying physics, structures, circuits, or environmental systems', AppLang.es: 'Aplicar física, estructuras, circuitos o sistemas ambientales', AppLang.fr: 'Appliquer physique, structures, circuits ou environnement'}},
          {'k': 'business', 't': {AppLang.ar: 'قراءة الأرقام والأسواق والمحاسبة والتمويل وإدارة المشاريع', AppLang.en: 'Analyzing numbers, markets, accounting, finance, and management', AppLang.es: 'Analizar cifras, mercados, contabilidad, finanzas y gestión', AppLang.fr: 'Analyser chiffres, marchés, comptabilité, finance et gestion'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '2. ما المواد الدراسية التي تجد فيها سهولة أو شغفاً أكبر؟',
          AppLang.en: '2. Which subjects feel most engaging or natural to you?',
          AppLang.es: '2. ¿Qué materias te resultan más atractivas o naturales?',
          AppLang.fr: '2. Quelles matières vous attirent le plus naturellement ?',
        },
        'opts': [
          {'k': 'law_policy', 't': {AppLang.ar: 'النصوص القانونية والأنظمة والحجج المنطقية', AppLang.en: 'Legal texts, regulations, and structured argumentation', AppLang.es: 'Textos legales, normas y argumentación estructurada', AppLang.fr: 'Textes juridiques, règlements et argumentation'}},
          {'k': 'design', 't': {AppLang.ar: 'التصميم البصري وتنظيم الواجهات وتجربة المستخدم', AppLang.en: 'Visual design, interface layout, and user experience', AppLang.es: 'Diseño visual, interfaces y experiencia de usuario', AppLang.fr: 'Design visuel, interfaces et expérience utilisateur'}},
          {'k': 'humanities', 't': {AppLang.ar: 'اللغات والترجمة وعلم النفس والتربية والعلوم الإنسانية', AppLang.en: 'Languages, translation, psychology, and education', AppLang.es: 'Idiomas, traducción, psicología y educación', AppLang.fr: 'Langues, traduction, psychologie et éducation'}},
          {'k': 'tech', 't': {AppLang.ar: 'الرياضيات التطبيقية والحاسب والمنطق التقني', AppLang.en: 'Applied math, computing, and technical logic', AppLang.es: 'Matemática aplicada, informática y lógica técnica', AppLang.fr: 'Mathématiques appliquées, informatique et logique'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '3. إذا طلب منك إعداد مشروع بحثي أو تطبيقي، ماذا تختار؟',
          AppLang.en: '3. If asked to prepare a project, what do you choose?',
          AppLang.es: '3. Si debes preparar un proyecto, ¿qué eliges?',
          AppLang.fr: '3. Si vous devez réaliser un projet, que choisissez-vous ?',
        },
        'opts': [
          {'k': 'business', 't': {AppLang.ar: 'دراسة جدوى مالية وخطة تسويق وإدارة لمشروع', AppLang.en: 'Financial feasibility, marketing plan, and business operations', AppLang.es: 'Viabilidad financiera, marketing y gestión de un proyecto', AppLang.fr: 'Faisabilité financière, marketing et gestion de projet'}},
          {'k': 'engineering', 't': {AppLang.ar: 'مخطط هندسي أو معماري أو نظام ري وبيئة', AppLang.en: 'Engineering/architectural plan or irrigation/environmental design', AppLang.es: 'Plano de ingeniería/arquitectura o sistema ambiental', AppLang.fr: 'Plan d’ingénierie/architecture ou système environnemental'}},
          {'k': 'health', 't': {AppLang.ar: 'بحث حول الوقاية الصحية أو علم الدواء والعلوم الحيوية', AppLang.en: 'Research on disease prevention, health, or pharmacology', AppLang.es: 'Investigación sobre prevención sanitaria o fármacos', AppLang.fr: 'Recherche sur la prévention santé ou le médicament'}},
          {'k': 'design', 't': {AppLang.ar: 'تصميم نموذج تفاعلي واضح وسهل الاستخدام للناس', AppLang.en: 'Designing a clear, usable interactive prototype', AppLang.es: 'Diseñar un prototipo interactivo claro y usable', AppLang.fr: 'Concevoir une maquette interactive claire et ergonomique'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '4. ما أكثر ما يشدّك في المجالات المالية والإدارية؟',
          AppLang.en: '4. What attracts you most in business, accounting, finance, and marketing?',
          AppLang.es: '4. ¿Qué te atrae más en empresa, contabilidad, finanzas y marketing?',
          AppLang.fr: '4. Qu’est-ce qui vous attire en gestion, comptabilité, finance et marketing ?',
        },
        'opts': [
          {'k': 'business', 't': {AppLang.ar: 'دقة الحسابات والمراجعة أو تحليل الاستثمار أو فهم سلوك السوق', AppLang.en: 'Accounting accuracy, financial analysis, or market strategy', AppLang.es: 'Precisión contable, análisis financiero o estrategia de mercado', AppLang.fr: 'Rigueur comptable, analyse financière ou stratégie marché'}},
          {'k': 'law_policy', 't': {AppLang.ar: 'الجوانب التنظيمية والعقود والامتثال القانوني للشركات', AppLang.en: 'Regulatory rules, contracts, and corporate compliance', AppLang.es: 'Normativa, contratos y cumplimiento legal', AppLang.fr: 'Règles juridiques, contrats et conformité'}},
          {'k': 'tech', 't': {AppLang.ar: 'أتمتة العمليات وتحليل البيانات بالبرمجيات', AppLang.en: 'Automating workflows and analyzing data with software', AppLang.es: 'Automatizar procesos y analizar datos con software', AppLang.fr: 'Automatiser les processus et analyser les données'}},
          {'k': 'humanities', 't': {AppLang.ar: 'التواصل المؤسسي وتدريب الفرق وفهم السلوك البشري', AppLang.en: 'Organizational communication, training, and human behavior', AppLang.es: 'Comunicación organizacional, formación y conducta humana', AppLang.fr: 'Communication, formation et comportement humain'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '5. أي سؤال يثير فضولك أكثر؟',
          AppLang.en: '5. Which question sparks your curiosity most?',
          AppLang.es: '5. ¿Qué pregunta despierta más tu curiosidad?',
          AppLang.fr: '5. Quelle question éveille le plus votre curiosité ?',
        },
        'opts': [
          {'k': 'health', 't': {AppLang.ar: 'كيف يتفاعل الجسم والدواء وكيف نحد من الأمراض؟', AppLang.en: 'How do bodies and medicines interact and prevent illness?', AppLang.es: '¿Cómo actúan el cuerpo y los fármacos para prevenir enfermedades?', AppLang.fr: 'Comment agissent corps et médicaments pour prévenir les maladies ?'}},
          {'k': 'engineering', 't': {AppLang.ar: 'كيف نُصمّم منشأة أو دائرة كهربائية أو نظاماً بيئياً متيناً؟', AppLang.en: 'How do we design sturdy structures, circuits, or eco-systems?', AppLang.es: '¿Cómo diseñar estructuras, circuitos o sistemas ambientales sólidos?', AppLang.fr: 'Comment concevoir structures, circuits ou systèmes durables ?'}},
          {'k': 'tech', 't': {AppLang.ar: 'كيف تعمل الشبكات والذكاء الاصطناعي وتُحمى البيانات؟', AppLang.en: 'How do networks and AI work and stay secure?', AppLang.es: '¿Cómo funcionan las redes y la IA y cómo se protegen datos?', AppLang.fr: 'Comment fonctionnent réseaux et IA et comment sécuriser les données ?'}},
          {'k': 'humanities', 't': {AppLang.ar: 'كيف تتطور اللغات والتعلّم والترجمة وفهم الإنسان؟', AppLang.en: 'How do languages, translation, learning, and human minds evolve?', AppLang.es: '¿Cómo evolucionan idiomas, traducción, aprendizaje y mente?', AppLang.fr: 'Comment évoluent langues, traduction, apprentissage et psychologie ?'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '6. أي بيئة دراسية ترتاح فيها أكثر؟',
          AppLang.en: '6. Which study environment suits you best?',
          AppLang.es: '6. ¿Qué entorno de estudio te resulta más cómodo?',
          AppLang.fr: '6. Quel cadre d’étude vous convient le mieux ?',
        },
        'opts': [
          {'k': 'tech', 't': {AppLang.ar: 'مختبر الحاسب والبرمجة والبحث التقني', AppLang.en: 'Computing lab, coding, and technical problem-solving', AppLang.es: 'Laboratorio de cómputo, programación y resolución técnica', AppLang.fr: 'Salle informatique, programmation et résolution technique'}},
          {'k': 'health', 't': {AppLang.ar: 'مختبرات العلوم الحيوية والكيمياء والتطبيق السريري', AppLang.en: 'Bioscience/chemistry labs and clinical learning', AppLang.es: 'Laboratorios biosanitarios y práctica clínica', AppLang.fr: 'Laboratoires scientifiques et apprentissage clinique'}},
          {'k': 'engineering', 't': {AppLang.ar: 'مشاغل التصميم والهندسة والميدان والبيئة', AppLang.en: 'Engineering studios, labs, and field/environmental sites', AppLang.es: 'Talleres de ingeniería y espacios de campo/ambientales', AppLang.fr: 'Ateliers d’ingénierie et visites de terrain/environnement'}},
          {'k': 'business', 't': {AppLang.ar: 'دراسة الحالات الاقتصادية والإدارية والمحاسبية والمالية', AppLang.en: 'Economic, accounting, financial, and business case studies', AppLang.es: 'Casos económicos, contables, financieros y de gestión', AppLang.fr: 'Études de cas économiques, comptables, financiers et de gestion'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '7. ما الأسلوب الذي تفضّله عند شرح فكرة معقدة؟',
          AppLang.en: '7. How do you prefer explaining a complex idea?',
          AppLang.es: '7. ¿Cómo prefieres explicar una idea compleja?',
          AppLang.fr: '7. Comment préférez-vous expliquer une idée complexe ?',
        },
        'opts': [
          {'k': 'design', 't': {AppLang.ar: 'بمخطط بصري أو واجهة توضيحية مبسطة', AppLang.en: 'With a visual diagram or simplified interface mockup', AppLang.es: 'Con un esquema visual o maqueta clara', AppLang.fr: 'Avec un schéma visuel ou une maquette claire'}},
          {'k': 'humanities', 't': {AppLang.ar: 'بقصة أو صياغة لغوية واضحة ومناسبة للمتلقي', AppLang.en: 'With clear wording, examples, and tailored phrasing', AppLang.es: 'Con redacción clara y ejemplos adaptados al público', AppLang.fr: 'Par une formulation claire et adaptée au public'}},
          {'k': 'law_policy', 't': {AppLang.ar: 'بتعريف المصطلحات والبنود والمنطق خطوة بخطوة', AppLang.en: 'By defining terms, rules, and step-by-step logic', AppLang.es: 'Definiendo términos, reglas y lógica paso a paso', AppLang.fr: 'En définissant termes, règles et logique étape par étape'}},
          {'k': 'tech', 't': {AppLang.ar: 'بنموذج عملي أو خطوات منطقية قابلة للتنفيذ', AppLang.en: 'With a working model or executable logical steps', AppLang.es: 'Con un modelo funcional o pasos lógicos ejecutables', AppLang.fr: 'Avec un modèle concret ou des étapes logiques'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '8. ما نوع القراءة التي تستمتع بها أكثر؟',
          AppLang.en: '8. Which kind of reading do you enjoy most?',
          AppLang.es: '8. ¿Qué tipo de lectura disfrutas más?',
          AppLang.fr: '8. Quel type de lecture appréciez-vous le plus ?',
        },
        'opts': [
          {'k': 'humanities', 't': {AppLang.ar: 'الأدب واللغات والترجمة وعلم النفس والتربية', AppLang.en: 'Literature, languages, translation, psychology, education', AppLang.es: 'Literatura, idiomas, traducción, psicología y educación', AppLang.fr: 'Littérature, langues, traduction, psychologie et éducation'}},
          {'k': 'law_policy', 't': {AppLang.ar: 'القوانين والسياسات والأنظمة والحقوق', AppLang.en: 'Laws, public policy, regulations, and governance', AppLang.es: 'Leyes, políticas públicas, normativas y gobernanza', AppLang.fr: 'Lois, politiques publiques, règlements et gouvernance'}},
          {'k': 'business', 't': {AppLang.ar: 'تقارير الأسواق والاقتصاد والمحاسبة والتمويل والتسويق', AppLang.en: 'Market reports, economics, accounting, finance, marketing', AppLang.es: 'Informes de mercado, economía, contabilidad, finanzas y marketing', AppLang.fr: 'Rapports de marché, économie, comptabilité, finance et marketing'}},
          {'k': 'health', 't': {AppLang.ar: 'المقالات الطبية والعلمية والصحية الموثّقة', AppLang.en: 'Evidence-based medical, biological, and health articles', AppLang.es: 'Artículos médicos, biológicos y de salud rigurosos', AppLang.fr: 'Articles médicaux, biologiques et de santé fiables'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '9. أي هدف جامعي يبدو أقرب لطموحك؟',
          AppLang.en: '9. Which university goal aligns best with your ambition?',
          AppLang.es: '9. ¿Qué objetivo universitario se acerca más a tu meta?',
          AppLang.fr: '9. Quel objectif universitaire correspond le mieux à votre projet ?',
        },
        'opts': [
          {'k': 'engineering', 't': {AppLang.ar: 'بناء وتصميم أنظمة كهربائية أو معمارية أو زراعية وبيئية', AppLang.en: 'Designing electrical, architectural, or agricultural/environmental systems', AppLang.es: 'Diseñar sistemas eléctricos, arquitectónicos o agrícolas/ambientales', AppLang.fr: 'Concevoir des systèmes électriques, architecturaux ou agricoles/environnementaux'}},
          {'k': 'tech', 't': {AppLang.ar: 'تطوير البرمجيات أو الذكاء الاصطناعي أو الأمن السيبراني', AppLang.en: 'Building software, AI, or cybersecurity defenses', AppLang.es: 'Desarrollar software, IA o ciberseguridad', AppLang.fr: 'Développer des logiciels, l’IA ou la cybersécurité'}},
          {'k': 'health', 't': {AppLang.ar: 'العمل في المجال الطبي أو الصيدلاني والعلوم الصحية', AppLang.en: 'Serving in medicine, pharmacy, or health sciences', AppLang.es: 'Ejercer en medicina, farmacia o ciencias de la salud', AppLang.fr: 'Exerçer en médecine, pharmacie ou sciences de la santé'}},
          {'k': 'business', 't': {AppLang.ar: 'العمل في الإدارة والمحاسبة والتمويل والتسويق والأعمال', AppLang.en: 'Working in management, accounting, finance, marketing, or business', AppLang.es: 'Trabajar en gestión, contabilidad, finanzas, marketing o empresa', AppLang.fr: 'Travailler en gestion, comptabilité, finance, marketing ou entreprise'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '10. عندما تقرأ خبراً عن تقنية أو اكتشاف جديد، ما الذي يهمك؟',
          AppLang.en: '10. When reading about a new technology or discovery, what matters most?',
          AppLang.es: '10. Al leer sobre una nueva tecnología o descubrimiento, ¿qué te importa más?',
          AppLang.fr: '10. Face à une nouvelle technologie ou découverte, qu’est-ce qui compte le plus ?',
        },
        'opts': [
          {'k': 'tech', 't': {AppLang.ar: 'كيف يعمل تقنياً وكيف يُختبر ويُؤمّن', AppLang.en: 'How it works technically and how it is tested and secured', AppLang.es: 'Cómo funciona técnicamente y cómo se prueba y asegura', AppLang.fr: 'Comment il fonctionne techniquement, se teste et se sécurise'}},
          {'k': 'business', 't': {AppLang.ar: 'ما أثره الاقتصادي والسوقي والمالي والتسويقي', AppLang.en: 'Its economic, market, financial, and marketing impact', AppLang.es: 'Su impacto económico, de mercado, financiero y de marketing', AppLang.fr: 'Son impact économique, de marché, financier et marketing'}},
          {'k': 'law_policy', 't': {AppLang.ar: 'ما الضوابط القانونية والأخلاقية والسياسات المنظمة له', AppLang.en: 'What legal, ethical, and policy rules govern it', AppLang.es: 'Qué normas legales, éticas y políticas lo regulan', AppLang.fr: 'Quelles règles juridiques, éthiques et politiques l’encadrent'}},
          {'k': 'design', 't': {AppLang.ar: 'كيف سيستخدمه الناس بسهولة ووضوح دون تعقيد', AppLang.en: 'How people will use it easily without friction', AppLang.es: 'Cómo lo usarán las personas de forma simple y clara', AppLang.fr: 'Comment les utilisateurs l’adopteront simplement et clairement'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '11. ما الدور الذي تفضّله في فريق مشروع جامعي؟',
          AppLang.en: '11. Which role do you prefer in a university team project?',
          AppLang.es: '11. ¿Qué rol prefieres en un proyecto universitario en equipo?',
          AppLang.fr: '11. Quel rôle préférez-vous dans un projet universitaire en équipe ?',
        },
        'opts': [
          {'k': 'business', 't': {AppLang.ar: 'تنظيم الخطة والميزانية والأرقام والجدول الزمني', AppLang.en: 'Managing the plan, budget, numbers, and schedule', AppLang.es: 'Gestionar el plan, presupuesto, cifras y cronograma', AppLang.fr: 'Piloter le planning, le budget, les chiffres et la coordination'}},
          {'k': 'design', 't': {AppLang.ar: 'تصميم العرض والواجهة وتجربة المستخدم', AppLang.en: 'Designing the presentation, interface, and user experience', AppLang.es: 'Diseñar la interfaz, presentación y experiencia de usuario', AppLang.fr: 'Concevoir l’interface, la présentation et l’expérience utilisateur'}},
          {'k': 'humanities', 't': {AppLang.ar: 'صياغة المحتوى والتحرير والترجمة والشرح للجمهور', AppLang.en: 'Drafting content, editing, translating, and presenting clearly', AppLang.es: 'Redactar contenido, editar, traducir y exponer con claridad', AppLang.fr: 'Rédiger, réviser, traduire et présenter clairement'}},
          {'k': 'engineering', 't': {AppLang.ar: 'بناء النموذج أو الحسابات أو التصميم الهندسي والبيئي', AppLang.en: 'Building calculations, technical models, or environmental/structural plans', AppLang.es: 'Realizar cálculos, modelos técnicos o planes ambientales/estructurales', AppLang.fr: 'Réaliser calculs, modèles techniques ou plans environnementaux'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '12. أي مجال يرتبط أكثر بدقة اللغة والترجمة أو التربية وعلم النفس؟',
          AppLang.en: '12. Which area aligns with language/translation or psychology/education?',
          AppLang.es: '12. ¿Qué área se vincula con idiomas/traducción o psicología/educación?',
          AppLang.fr: '12. Quel domaine rejoint langues/traduction ou psychologie/éducation ?',
        },
        'opts': [
          {'k': 'humanities', 't': {AppLang.ar: 'اللغات والترجمة وعلم النفس والتربية مباشرة', AppLang.en: 'Languages, translation, psychology, and education directly', AppLang.es: 'Idiomas, traducción, psicología y educación directamente', AppLang.fr: 'Langues, traduction, psychologie et éducation directement'}},
          {'k': 'law_policy', 't': {AppLang.ar: 'صياغة النصوص النظامية والبحث القانوني والسياسي', AppLang.en: 'Drafting legal texts and policy research', AppLang.es: 'Redacción jurídica y análisis de políticas', AppLang.fr: 'Rédaction juridique et analyse de politiques'}},
          {'k': 'business', 't': {AppLang.ar: 'التواصل التسويقي وبناء الثقة مع العملاء', AppLang.en: 'Marketing communication and client relations', AppLang.es: 'Comunicación comercial y relación con clientes', AppLang.fr: 'Communication marketing et relation client'}},
          {'k': 'health', 't': {AppLang.ar: 'التوعية الصحية والتواصل مع المرضى والفرق الطبية', AppLang.en: 'Health education and patient/clinical communication', AppLang.es: 'Educación sanitaria y comunicación con pacientes', AppLang.fr: 'Éducation à la santé et communication médicale'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '13. ما مدى ارتياحك للتعامل مع الجداول والأرقام والبيانات؟',
          AppLang.en: '13. How comfortable are you working with tables, numbers, and data?',
          AppLang.es: '13. ¿Qué tan cómodo te sientes trabajando con tablas, cifras y datos?',
          AppLang.fr: '13. Quelle est votre aisance avec les tableaux, chiffres et données ?',
        },
        'opts': [
          {'k': 'business', 't': {AppLang.ar: 'مرتاح جداً، خاصة في المحاسبة والتمويل والبيانات التجارية', AppLang.en: 'Very comfortable, especially in accounting, finance, and business data', AppLang.es: 'Muy cómodo, sobre todo en contabilidad, finanzas y datos', AppLang.fr: 'Très à l’aise, notamment en comptabilité, finance et gestion'}},
          {'k': 'tech', 't': {AppLang.ar: 'مرتاح جداً، خاصة في البيانات والمنطق والبرمجة', AppLang.en: 'Very comfortable, especially with data, logic, and code', AppLang.es: 'Muy cómodo, sobre todo con datos, lógica y programación', AppLang.fr: 'Très à l’aise, surtout avec données, logique et code'}},
          {'k': 'engineering', 't': {AppLang.ar: 'أستخدمها في الحسابات والقياسات الهندسية والبيئية والزراعية', AppLang.en: 'I use them for engineering, environmental, and agricultural calculations', AppLang.es: 'Las uso en cálculos de ingeniería, ambientales y agrícolas', AppLang.fr: 'Je les utilise pour des calculs techniques, environnementaux ou agricoles'}},
          {'k': 'humanities', 't': {AppLang.ar: 'أفضّل التحليل النوعي والنصوص واللغات والسلوك البشري أكثر', AppLang.en: 'I prefer qualitative analysis, texts, languages, and human behavior', AppLang.es: 'Prefiero análisis cualitativo, textos, idiomas y conducta humana', AppLang.fr: 'Je préfère l’analyse qualitative, les textes, les langues et l’humain'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '14. أي وصف يعبّر عن طريقتك في حل مسألة دراسية صعبة؟',
          AppLang.en: '14. Which description fits how you solve a tough study problem?',
          AppLang.es: '14. ¿Qué descripción refleja cómo resuelves un problema difícil?',
          AppLang.fr: '14. Quelle description reflète votre façon de résoudre un problème difficile ?',
        },
        'opts': [
          {'k': 'tech', 't': {AppLang.ar: 'أقسّمها إلى خطوات منطقية وأختبر كل جزء حتى يعمل', AppLang.en: 'Break into logical steps and test each part systematically', AppLang.es: 'Dividir en pasos lógicos y probar cada parte', AppLang.fr: 'Découper en étapes logiques et tester chaque partie'}},
          {'k': 'health', 't': {AppLang.ar: 'أراجع الأسس العلمية والأعراض أو الأسباب المؤثرة بدقة', AppLang.en: 'Review core scientific mechanisms and contributing factors carefully', AppLang.es: 'Revisar bases científicas y factores implicados con rigor', AppLang.fr: 'Vérifier les mécanismes scientifiques et facteurs clés avec rigueur'}},
          {'k': 'law_policy', 't': {AppLang.ar: 'أتحقق من القواعد والضوابط والشروط المنظمة للمسألة', AppLang.en: 'Check governing rules, conditions, and precedent', AppLang.es: 'Verificar normas, requisitos y criterios aplicables', AppLang.fr: 'Vérifier les règles, conditions et critères applicables'}},
          {'k': 'design', 't': {AppLang.ar: 'أعيد ترتيب العرض والفكرة لتصبح أوضح وأبسط', AppLang.en: 'Reframe and simplify the structure so it is clearer', AppLang.es: 'Reordenar y simplificar para hacerlo más claro', AppLang.fr: 'Reformuler et simplifier pour rendre l’ensemble plus clair'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '15. أي مسار ترى أنه يجمع بين الفهم النظري والتطبيق العملي؟',
          AppLang.en: '15. Which path bridges theory and practical application best for you?',
          AppLang.es: '15. ¿Qué ruta une mejor teoría y práctica para ti?',
          AppLang.fr: '15. Quelle voie relie le mieux théorie et pratique selon vous ?',
        },
        'opts': [
          {'k': 'engineering', 't': {AppLang.ar: 'الهندسة الكهربائية أو المعمارية أو الزراعية والبيئية', AppLang.en: 'Electrical, architectural, or agricultural/environmental engineering', AppLang.es: 'Ingeniería eléctrica, arquitectónica o agrícola/ambiental', AppLang.fr: 'Génie électrique, architectural ou agricole/environnemental'}},
          {'k': 'health', 't': {AppLang.ar: 'الطب والصيدلة والعلوم الصحية والتطبيق السريري', AppLang.en: 'Medicine, pharmacy, and clinical/health sciences', AppLang.es: 'Medicina, farmacia y ciencias clínicas', AppLang.fr: 'Médecine, pharmacie et sciences de la santé'}},
          {'k': 'business', 't': {AppLang.ar: 'الإدارة والمحاسبة والتمويل والتسويق وتطبيقاتها السوقية', AppLang.en: 'Management, accounting, finance, and marketing in practice', AppLang.es: 'Gestión, contabilidad, finanzas y marketing aplicados', AppLang.fr: 'Gestion, comptabilité, finance et marketing appliqués'}},
          {'k': 'tech', 't': {AppLang.ar: 'علوم الحاسب والذكاء الاصطناعي والأمن السيبراني وبناء الأنظمة', AppLang.en: 'Computer science, AI, and cybersecurity system building', AppLang.es: 'Informática, IA y ciberseguridad aplicada', AppLang.fr: 'Informatique, IA et cybersécurité appliquée'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '16. ما مدى اهتمامك بتعدد اللغات والترجمة والتواصل الثقافي؟',
          AppLang.en: '16. How interested are you in languages, translation, and cross-cultural communication?',
          AppLang.es: '16. ¿Qué interés tienes en idiomas, traducción y comunicación intercultural?',
          AppLang.fr: '16. Quel est votre intérêt pour les langues, la traduction et l’interculturel ?',
        },
        'opts': [
          {'k': 'humanities', 't': {AppLang.ar: 'اهتمام كبير جداً وأحب دقة المعنى والترجمة والتعليم', AppLang.en: 'Very high—I value nuance, translation, and teaching', AppLang.es: 'Muy alto—valoro el matiz, la traducción y la enseñanza', AppLang.fr: 'Très fort—j’apprécie la nuance, la traduction et la pédagogie'}},
          {'k': 'business', 't': {AppLang.ar: 'مفيد للتواصل التجاري والتسويق وإدارة الأعمال الدولية', AppLang.en: 'Helpful for international business, finance, and marketing', AppLang.es: 'Útil para negocios, finanzas y marketing internacionales', AppLang.fr: 'Utile pour le commerce, la finance et le marketing'}},
          {'k': 'law_policy', 't': {AppLang.ar: 'مفيد لفهم الاتفاقيات والمعايير والأنظمة الدولية', AppLang.en: 'Helpful for international standards, agreements, and policy', AppLang.es: 'Útil para normas, acuerdos y políticas internacionales', AppLang.fr: 'Utile pour les normes, accords et politiques'}},
          {'k': 'tech', 't': {AppLang.ar: 'مفيد لقراءة المراجع والتوثيق التقني العالمي', AppLang.en: 'Helpful for reading global technical documentation', AppLang.es: 'Útil para leer documentación técnica internacional', AppLang.fr: 'Utile pour lire la documentation technique internationale'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '17. ما الذي يقلقك أكثر عند اختيار التخصص الجامعي؟',
          AppLang.en: '17. What concerns you most when choosing a university major?',
          AppLang.es: '17. ¿Qué te preocupa más al elegir una carrera universitaria?',
          AppLang.fr: '17. Qu’est-ce qui vous préoccupe le plus au moment de choisir une filière ?',
        },
        'opts': [
          {'k': 'business', 't': {AppLang.ar: 'وضوح المسار المهني والطلب العملي والملاءمة لقدراتي', AppLang.en: 'Clear career pathways, practical demand, and fit with my strengths', AppLang.es: 'Salidas claras, demanda práctica y ajuste a mis capacidades', AppLang.fr: 'Débouchés clairs, utilité pratique et adéquation avec mon profil'}},
          {'k': 'health', 't': {AppLang.ar: 'طول سنوات الدراسة والالتزام الأكاديمي والعملي الكبير', AppLang.en: 'Length of study and heavy academic and clinical demands', AppLang.es: 'Duración de los estudios y alta exigencia académica y clínica', AppLang.fr: 'Durée des études et forte exigence académique et clinique'}},
          {'k': 'engineering', 't': {AppLang.ar: 'صعوبة الرياضيات أو الفيزياء أو متطلبات المشاريع الهندسية', AppLang.en: 'Math/physics intensity or engineering project workload', AppLang.es: 'Exigencia de matemáticas/física o carga de proyectos', AppLang.fr: 'Exigence en maths/physique ou charge de projets techniques'}},
          {'k': 'law_policy', 't': {AppLang.ar: 'كثافة النصوص والقراءة والحفظ والفهم النظامي', AppLang.en: 'Volume of legal reading, texts, and regulatory detail', AppLang.es: 'Volumen de lectura, textos y detalle normativo', AppLang.fr: 'Volume de lecture, textes et précision réglementaire'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '18. أي عبارة تصف علاقتك بالإبداع والتصميم؟',
          AppLang.en: '18. Which statement describes your relationship with creativity and design?',
          AppLang.es: '18. ¿Qué frase describe tu relación con la creatividad y el diseño?',
          AppLang.fr: '18. Quelle phrase décrit votre rapport à la créativité et au design ?',
        },
        'opts': [
          {'k': 'design', 't': {AppLang.ar: 'أحب تصميم الواجهات وتجربة المستخدم وتبسيط الشكل والمحتوى', AppLang.en: 'I love designing interfaces, UX, and simplifying visual flow', AppLang.es: 'Me gusta diseñar interfaces, UX y simplificar el flujo visual', AppLang.fr: 'J’aime concevoir interfaces, UX et simplifier l’expérience'}},
          {'k': 'engineering', 't': {AppLang.ar: 'أميل للتصميم الوظيفي للمباني أو الدوائر أو الحلول البيئية', AppLang.en: 'I lean toward functional design of buildings, circuits, or eco-systems', AppLang.es: 'Prefiero diseño funcional de edificios, circuitos o sistemas', AppLang.fr: 'J’aime la conception fonctionnelle de bâtiments, circuits ou systèmes'}},
          {'k': 'business', 't': {AppLang.ar: 'أربط الإبداع بالأفكار التسويقية والمنتجات والحلول الإدارية', AppLang.en: 'I link creativity to marketing ideas, products, and business solutions', AppLang.es: 'Relaciono creatividad con ideas comerciales, productos y gestión', AppLang.fr: 'J’associe créativité aux idées marketing, produits et gestion'}},
          {'k': 'humanities', 't': {AppLang.ar: 'أعبّر عن الإبداع بالكلمة واللغة والترجمة والتعليم وعلم النفس', AppLang.en: 'I express creativity through words, language, teaching, and psychology', AppLang.es: 'Expreso creatividad mediante palabras, idiomas, docencia y psicología', AppLang.fr: 'J’exprime la créativité par les mots, langues, pédagogie et psychologie'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '19. كيف تنظر إلى أهمية القوانين والأنظمة في المجتمع؟',
          AppLang.en: '19. How do you view the role of laws and regulations in society?',
          AppLang.es: '19. ¿Cómo ves el papel de las leyes y normas en la sociedad?',
          AppLang.fr: '19. Quel rôle accordez-vous aux lois et règles dans la société ?',
        },
        'opts': [
          {'k': 'law_policy', 't': {AppLang.ar: 'أساسية لحماية الحقوق وتنظيم المؤسسات وتحقيق العدالة', AppLang.en: 'Essential for protecting rights, governing institutions, and justice', AppLang.es: 'Esenciales para proteger derechos, regular y promover justicia', AppLang.fr: 'Essentielles pour protéger les droits, encadrer et garantir la justice'}},
          {'k': 'business', 't': {AppLang.ar: 'مهمة لضبط المعاملات المالية والمحاسبية والتجارية', AppLang.en: 'Important for governing financial, accounting, and commercial dealings', AppLang.es: 'Importantes para regular operaciones financieras y comerciales', AppLang.fr: 'Importantes pour encadrer les opérations financières et commerciales'}},
          {'k': 'engineering', 't': {AppLang.ar: 'ضرورية لمعايير السلامة والبناء والبيئة والجودة', AppLang.en: 'Vital for safety, construction, environmental, and quality standards', AppLang.es: 'Clave para normas de seguridad, construcción, ambiente y calidad', AppLang.fr: 'Indispensables pour la sécurité, la construction et l’environnement'}},
          {'k': 'tech', 't': {AppLang.ar: 'مهمة لحوكمة البيانات والخصوصية والأمن الرقمي', AppLang.en: 'Important for data governance, privacy, and digital security', AppLang.es: 'Importantes para gobernanza de datos, privacidad y seguridad digital', AppLang.fr: 'Importantes pour la gouvernance des données et la sécurité numérique'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '20. ما أكثر مجال جامعي تشعر أنه يمثّل بدايتك الأنسب للاستكشاف؟',
          AppLang.en: '20. Which academic area feels like the best starting point to explore?',
          AppLang.es: '20. ¿Qué área académica parece el mejor punto de partida para explorar?',
          AppLang.fr: '20. Quel domaine académique semble le meilleur point de départ ?',
        },
        'opts': [
          {'k': 'tech', 't': {AppLang.ar: 'التقنية والحاسب والذكاء الاصطناعي والأمن السيبراني', AppLang.en: 'Tech, Computing, AI & Cybersecurity', AppLang.es: 'Tecnología, Cómputo, IA y Ciberseguridad', AppLang.fr: 'Tech, Informatique, IA & Cybersécurité'}},
          {'k': 'business', 't': {AppLang.ar: 'إدارة الأعمال والمحاسبة والتمويل والتسويق', AppLang.en: 'Business, Accounting, Finance & Marketing', AppLang.es: 'Empresa, Contabilidad, Finanzas y Marketing', AppLang.fr: 'Gestion, Comptabilité, Finance & Marketing'}},
          {'k': 'engineering', 't': {AppLang.ar: 'الهندسة الكهربائية والمعمارية والزراعية والبيئية', AppLang.en: 'Electrical, Architectural & Agricultural/Environmental Engineering', AppLang.es: 'Ingeniería Eléctrica, Arquitectónica y Agrícola/Ambiental', AppLang.fr: 'Génie Électrique, Architectural & Agricole/Environnemental'}},
          {'k': 'health', 't': {AppLang.ar: 'العلوم الصحية والطب والصيدلة (أو الإنسانيات والقانون والتصميم)', AppLang.en: 'Health Sciences, Medicine & Pharmacy (or Humanities, Law & Design)', AppLang.es: 'Ciencias de la Salud, Medicina y Farmacia (o Humanidades, Derecho y Diseño)', AppLang.fr: 'Sciences de la Santé, Médecine & Pharmacie (ou Lettres, Droit & Design)'}},
        ],
      },
    ];

    return raw
        .map(
          (item) => QuizQuestion(
            question: Map<AppLang, String>.from(item['q'] as Map),
            options: (item['opts'] as List)
                .map(
                  (o) => QuizOption(
                    targetKey: o['k'] as String,
                    text: Map<AppLang, String>.from(o['t'] as Map),
                  ),
                )
                .toList(),
          ),
        )
        .toList();
  }

  // ===========================================================================
  // QUIZ 2: CRAFTS, TRADES & PRACTICAL TRACKS ASSESSMENT (20 QUESTIONS)
  // ===========================================================================
  List<QuizQuestion> _buildCraftsQuiz() {
    const List> raw = [
      {
        'q': {
          AppLang.ar: '1. أي عمل عملي يشدّك أكثر في تجربة أولى؟',
          AppLang.en: '1. Which hands-on activity draws your interest most first?',
          AppLang.es: '1. ¿Qué actividad práctica te atrae más en un primer ensayo?',
          AppLang.fr: '1. Quelle activité pratique vous attire le plus d’abord ?',
        },
        'opts': [
          {'k': 'fine_arts', 't': {AppLang.ar: 'الرسم والتشكيل الفني والخزف والحرف اليدوية', AppLang.en: 'Drawing, fine art making, ceramics, and handicrafts', AppLang.es: 'Dibujo, creación artística, cerámica y manualidades', AppLang.fr: 'Dessin, création artistique, céramique et artisanat'}},
          {'k': 'trades', 't': {AppLang.ar: 'النجارة وتشكيل الأخشاب والتمديدات الكهربائية والسباكة', AppLang.en: 'Carpentry/woodwork, electrical wiring, and plumbing', AppLang.es: 'Carpintería/madera, instalaciones eléctricas y fontanería', AppLang.fr: 'Menuiserie/bois, électricité et plomberie'}},
          {'k': 'sewing', 't': {AppLang.ar: 'أخذ المقاسات ورسم الباترون والخياطة وتفصيل الملابس', AppLang.en: 'Taking measurements, pattern drafting, sewing, and tailoring', AppLang.es: 'Toma de medidas, patronaje, costura y confección', AppLang.fr: 'Prise de mesures, patronage, couture et confection'}},
          {'k': 'farming', 't': {AppLang.ar: 'تجهيز التربة والزراعة ورعاية المحاصيل والنباتات', AppLang.en: 'Preparing soil, planting, and caring for crops and plants', AppLang.es: 'Preparar suelo, sembrar y cuidar cultivos y plantas', AppLang.fr: 'Préparer le sol, planter et entretenir cultures et plantes'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '2. ما الأدوات أو الخامات التي تستمتع بالتعامل معها أكثر؟',
          AppLang.en: '2. Which tools or materials do you enjoy working with most?',
          AppLang.es: '2. ¿Con qué herramientas o materiales disfrutas trabajar más?',
          AppLang.fr: '2. Avec quels outils ou matières aimez-vous travailler ?',
        },
        'opts': [
          {'k': 'fine_arts', 't': {AppLang.ar: 'الألوان والفرش والصلصال والخزف والورق والخامات الفنية', AppLang.en: 'Paints, brushes, clay, ceramics, and artistic media', AppLang.es: 'Pinturas, pinceles, arcilla, cerámica y medios artísticos', AppLang.fr: 'Peintures, pinceaux, terre, céramique et supports artistiques'}},
          {'k': 'trades', 't': {AppLang.ar: 'أدوات القياس والنجارة والعدد الكهربائية والصحية', AppLang.en: 'Measuring tools, woodworking, electrical, and plumbing gear', AppLang.es: 'Instrumentos de medida y herramientas de carpintería, luz o agua', AppLang.fr: 'Outils de mesure, menuiserie, électricité et plomberie'}},
          {'k': 'sewing', 't': {AppLang.ar: 'شريط القياس والباترون والمقص والأقمشة وماكينة الخياطة', AppLang.en: 'Measuring tape, patterns, shears, fabrics, and sewing machine', AppLang.es: 'Cinta métrica, patrones, tijeras, telas y máquina de coser', AppLang.fr: 'Mètre ruban, patrons, ciseaux, tissus et machine à coudre'}},
          {'k': 'farming', 't': {AppLang.ar: 'التربة والشتلات والبذور وأدوات الري والعناية الزراعية', AppLang.en: 'Soil, seedlings, seeds, and irrigation/garden tools', AppLang.es: 'Suelo, plantones, semillas y herramientas de riego/cultivo', AppLang.fr: 'Terre, plants, graines et outils d’arrosage/culture'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '3. أي نتيجة نهائية تمنحك رضا أكبر عند إنجازها؟',
          AppLang.en: '3. Which finished result gives you the greatest satisfaction?',
          AppLang.es: '3. ¿Qué resultado terminado te da mayor satisfacción?',
          AppLang.fr: '3. Quel résultat final vous apporte le plus de satisfaction ?',
        },
        'opts': [
          {'k': 'sewing', 't': {AppLang.ar: 'قطعة ملابس أو تفصيل متقن بمقاسات مضبوطة وتشطيب نظيف', AppLang.en: 'A well-fitted tailored garment with clean finishing', AppLang.es: 'Una prenda bien entallada y con buenos acabados', AppLang.fr: 'Un vêtement bien ajusté aux finitions soignées'}},
          {'k': 'trades', 't': {AppLang.ar: 'قطعة خشبية متينة أو تمديد كهربائي أو مائي يعمل بأمان', AppLang.en: 'Sturdy woodwork or safe, working electrical/plumbing work', AppLang.es: 'Trabajo en madera sólido o instalación eléctrica/hidráulica segura', AppLang.fr: 'Ouvrage bois solide ou installation électrique/hydraulique sûre'}},
          {'k': 'farming', 't': {AppLang.ar: 'نباتات ومواسم محاصيل سليمة ونامية بعناية منتظمة', AppLang.en: 'Healthy crops and plants thriving with steady care', AppLang.es: 'Cultivos y plantas sanos creciendo con cuidado constante', AppLang.fr: 'Cultures et plantes saines entretenues avec régularité'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'عمل فني أو قطعة حرفية تعبّر عن ذائقة وتكوين واضح', AppLang.en: 'An expressive artwork or craft piece with clear form', AppLang.es: 'Una obra o pieza artesanal con forma y carácter propios', AppLang.fr: 'Une création artistique ou artisanale soignée et expressive'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '4. ما طبيعة المكان الذي تفضّل العمل فيه عملياً؟',
          AppLang.en: '4. Which practical setting do you prefer for hands-on work?',
          AppLang.es: '4. ¿Qué espacio práctico prefieres para trabajar?',
          AppLang.fr: '4. Quel cadre pratique préférez-vous pour travailler ?',
        },
        'opts': [
          {'k': 'farming', 't': {AppLang.ar: 'حقل أو مزرعة أو مشتل أو مساحة خضراء خارجية', AppLang.en: 'Open field, farm, nursery, or outdoor garden space', AppLang.es: 'Campo abierto, huerto, vivero o espacio exterior', AppLang.fr: 'Champ, exploitation, pépinière ou espace extérieur'}},
          {'k': 'trades', 't': {AppLang.ar: 'ورشة عمل أو موقع صيانة وتنفيذ فني', AppLang.en: 'Workshop or maintenance/installation site', AppLang.es: 'Taller o sitio de instalación y mantenimiento', AppLang.fr: 'Atelier ou chantier d’installation et maintenance'}},
          {'k': 'sewing', 't': {AppLang.ar: 'مشغل خياطة أو طاولة تفصيل وقص منظمة', AppLang.en: 'Sewing studio or organized cutting and tailoring table', AppLang.es: 'Taller de costura o mesa ordenada de patronaje y corte', AppLang.fr: 'Atelier de couture ou table de coupe et patronage'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'مرسم فني أو مشغل حرف يدوية بإضاءة جيدة', AppLang.en: 'Art studio or craft workshop with good lighting', AppLang.es: 'Estudio de arte o taller artesanal bien iluminado', AppLang.fr: 'Atelier d’art ou de métiers d’art bien éclairé'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '5. كيف تتعامل مع الدقة والقياس في العمل اليدوي؟',
          AppLang.en: '5. How do you approach precision and measurement in hands-on work?',
          AppLang.es: '5. ¿Cómo abordas la precisión y las medidas en el trabajo manual?',
          AppLang.fr: '5. Comment abordez-vous la précision et les mesures en pratique ?',
        },
        'opts': [
          {'k': 'trades', 't': {AppLang.ar: 'أقيس وأراجع بدقة قبل القطع أو التوصيل لضمان السلامة والملاءمة', AppLang.en: 'Measure and double-check before cutting or wiring for safety and fit', AppLang.es: 'Mido y verifico antes de cortar o conectar para seguridad y ajuste', AppLang.fr: 'Je mesure et vérifie avant coupe ou raccordement pour la sécurité'}},
          {'k': 'sewing', 't': {AppLang.ar: 'أضبط المقاسات والباترون بدقة حتى تنطبق القطع دون شد أو انحراف', AppLang.en: 'Align measurements and patterns carefully so seams lie smoothly', AppLang.es: 'Ajusto medidas y patrones para que las costuras encajen bien', AppLang.fr: 'J’ajuste mesures et patrons pour un tombé net sans tension'}},
          {'k': 'farming', 't': {AppLang.ar: 'أراعي كميات الماء والغذاء والمسافات بين النباتات حسب حاجتها', AppLang.en: 'Balance water, nutrients, and spacing to plant needs', AppLang.es: 'Ajusto agua, nutrientes y distancias según el cultivo', AppLang.fr: 'J’adapte eau, nutriments et espacements aux besoins des plantes'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'أوازن بين النسب البصرية والتلقائية المدروسة في التنفيذ', AppLang.en: 'Balance visual proportions with thoughtful execution', AppLang.es: 'Equilibro proporciones visuales con ejecución cuidada', AppLang.fr: 'J’équilibre proportions visuelles et geste maîtrisé'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '6. أي مهمة صيانة أو تحسين في المنزل أو الحي تثير اهتمامك؟',
          AppLang.en: '6. Which home or local improvement task interests you?',
          AppLang.es: '6. ¿Qué tarea de mejora o reparación te interesa más?',
          AppLang.fr: '6. Quelle tâche d’amélioration ou d’entretien vous intéresse ?',
        },
        'opts': [
          {'k': 'trades', 't': {AppLang.ar: 'إصلاح قطعة خشبية أو فحص توصيل كهربائي أو تسريب مائي بسيط', AppLang.en: 'Fixing woodwork, checking electrical wiring, or a water leak', AppLang.es: 'Reparar madera, revisar cableado o una fuga de agua', AppLang.fr: 'Réparer du bois, vérifier un circuit ou une fuite d’eau'}},
          {'k': 'farming', 't': {AppLang.ar: 'تنسيق حديقة أو تحسين التربة ونظام الري للنباتات', AppLang.en: 'Tending a garden, improving soil, or plant watering', AppLang.es: 'Cuidar un jardín, mejorar la tierra o el riego de plantas', AppLang.fr: 'Entretenir un jardin, améliorer la terre ou l’arrosage'}},
          {'k': 'sewing', 't': {AppLang.ar: 'تعديل مقاس قطعة قماش أو خياطة فتق أو إعداد غطاء قماشي', AppLang.en: 'Hemming/altering clothing, mending seams, or sewing fabric covers', AppLang.es: 'Ajustar prendas, coser roturas o confeccionar textiles', AppLang.fr: 'Retoucher un vêtement, reprendre une couture ou coudre du tissu'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'تجديد مظهر قطعة أو لوحة أو عمل يدوي ديكوري', AppLang.en: 'Refreshing a decorative piece, artwork, or handcrafted item', AppLang.es: 'Renovar una pieza decorativa, cuadro o manualidad', AppLang.fr: 'Redonner vie à un objet décoratif, tableau ou création'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '7. ما أكثر ما تحرص عليه قبل البدء بأي عمل حرفي أو عملي؟',
          AppLang.en: '7. What do you prioritize most before starting practical work?',
          AppLang.es: '7. ¿Qué priorizas más antes de iniciar un trabajo práctico?',
          AppLang.fr: '7. Que priorisez-vous avant de lancer un travail pratique ?',
        },
        'opts': [
          {'k': 'trades', 't': {AppLang.ar: 'إجراءات السلامة وفصل التيار أو الماء وتجهيز الأدوات السليمة', AppLang.en: 'Safety steps, power/water shutoff, and sound tools', AppLang.es: 'Medidas de seguridad, corte de luz/agua y herramientas seguras', AppLang.fr: 'Consignes de sécurité, coupure énergie/eau et outils adaptés'}},
          {'k': 'sewing', 't': {AppLang.ar: 'تجهيز الباترون والمقاسات وفحص القماش والماكينة', AppLang.en: 'Preparing patterns and measurements and checking fabric/machine', AppLang.es: 'Preparar patrones y medidas y revisar tela y máquina', AppLang.fr: 'Préparer patrons et mesures et vérifier tissu et machine'}},
          {'k': 'farming', 't': {AppLang.ar: 'فحص التربة والطقس ومصدر المياه واختيار البذور أو الشتلات', AppLang.en: 'Checking soil, weather, water supply, and seeds/seedlings', AppLang.es: 'Revisar suelo, clima, agua y semillas o plantones', AppLang.fr: 'Vérifier sol, météo, eau et graines ou plants'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'تحديد الفكرة والخامة والألوان وتنظيم مساحة العمل', AppLang.en: 'Clarifying the idea, medium, palette, and workspace', AppLang.es: 'Definir idea, material, colores y espacio de trabajo', AppLang.fr: 'Définir l’idée, le support, les couleurs et l’espace'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '8. أي مهارة تود إتقانها لتكون مصدراً للعمل أو الإنتاج الذاتي؟',
          AppLang.en: '8. Which skill would you like to master for self-reliant production or work?',
          AppLang.es: '8. ¿Qué habilidad te gustaría dominar para trabajar o producir?',
          AppLang.fr: '8. Quel savoir-faire souhaitez-vous maîtriser pour produire ou travailler ?',
        },
        'opts': [
          {'k': 'sewing', 't': {AppLang.ar: 'التفصيل والخياطة وإنتاج وتعديل الملابس والمنسوجات', AppLang.en: 'Tailoring, sewing, and garment/textile production', AppLang.es: 'Patronaje, costura y confección textil', AppLang.fr: 'Patronage, couture et confection textile'}},
          {'k': 'farming', 't': {AppLang.ar: 'الزراعة العملية وإنتاج ورعاية المحاصيل والنباتات', AppLang.en: 'Practical farming and crop/plant production', AppLang.es: 'Agricultura práctica y producción de cultivos', AppLang.fr: 'Agriculture pratique et production végétale'}},
          {'k': 'trades', 't': {AppLang.ar: 'النجارة أو التمديدات الكهربائية أو السباكة والصيانة', AppLang.en: 'Carpentry, electrical wiring, or plumbing and maintenance', AppLang.es: 'Carpintería, instalaciones eléctricas o fontanería', AppLang.fr: 'Menuiserie, électricité ou plomberie et entretien'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'الفنون التشكيلية والحرف اليدوية وصناعة القطع المميزة', AppLang.en: 'Fine arts and handcrafted pieces', AppLang.es: 'Artes visuales y piezas artesanales', AppLang.fr: 'Arts visuels et pièces artisanales'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '9. كيف تصف صبرك عند مواجهة خطوة بطيئة أو متكررة؟',
          AppLang.en: '9. How would you describe your patience with slow or repetitive steps?',
          AppLang.es: '9. ¿Cómo describirías tu paciencia ante pasos lentos o repetitivos?',
          AppLang.fr: '9. Quelle est votre patience face à des étapes lentes ou répétitives ?',
        },
        'opts': [
          {'k': 'farming', 't': {AppLang.ar: 'أصبر لأن نمو النباتات والمحاصيل يحتاج وقتاً ومتابعة مستمرة', AppLang.en: 'Patient—crops and plants grow steadily over time', AppLang.es: 'Paciente—los cultivos crecen de forma gradual y constante', AppLang.fr: 'Patient—les cultures évoluent progressivement dans le temps'}},
          {'k': 'sewing', 't': {AppLang.ar: 'أصبر على الغرز والتفاصيل الدقيقة حتى يكتمل التفصيل بنظافة', AppLang.en: 'Patient with careful stitching and details until finishing is clean', AppLang.es: 'Paciente con costuras y detalles hasta lograr un buen acabado', AppLang.fr: 'Patient sur les points et détails jusqu’à une finition nette'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'أصبر على طبقات العمل والتشكيل حتى تصل القطعة لشكلها المطلوب', AppLang.en: 'Patient through layers and shaping until the piece comes together', AppLang.es: 'Paciente con las capas y el modelado hasta lograr la forma', AppLang.fr: 'Patient dans les étapes et le façonnage jusqu’au résultat'}},
          {'k': 'trades', 't': {AppLang.ar: 'ألتزم بالخطوات بالترتيب دون استعجال كي يكون التركيب متيناً', AppLang.en: 'Follow steps in order without rushing so work is solid', AppLang.es: 'Sigo el orden sin prisas para que el montaje sea sólido', AppLang.fr: 'Je respecte l’ordre sans précipitation pour un montage fiable'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '10. ما نوع التعلّم الذي تفضّله في هذه المسارات؟',
          AppLang.en: '10. How do you learn best in practical and craft paths?',
          AppLang.es: '10. ¿Cómo aprendes mejor en rutas prácticas y de oficio?',
          AppLang.fr: '10. Comment apprenez-vous le mieux dans les métiers pratiques ?',
        },
        'opts': [
          {'k': 'trades', 't': {AppLang.ar: 'مشاهدة التطبيق العملي ثم التجربة المباشرة تحت إشراف فني', AppLang.en: 'Watching a demo and practicing hands-on under guidance', AppLang.es: 'Ver una demostración y practicar con guía técnica', AppLang.fr: 'Observer une démonstration et pratiquer sous encadrement'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'التجريب الحر المدروس وملاحظة التكوين والضوء والخامات', AppLang.en: 'Guided experimentation observing form, light, and materials', AppLang.es: 'Experimentación observando forma, luz y materiales', AppLang.fr: 'Expérimentation en observant formes, lumière et matières'}},
          {'k': 'sewing', 't': {AppLang.ar: 'تطبيق خطوات الباترون والخياطة على عينات عملية متدرجة', AppLang.en: 'Practicing pattern and sewing steps on graded fabric samples', AppLang.es: 'Practicar patronaje y costura en muestras progresivas', AppLang.fr: 'Pratiquer patronage et couture sur des essais progressifs'}},
          {'k': 'farming', 't': {AppLang.ar: 'المتابعة الميدانية اليومية للتربة والنبات والري والمواسم', AppLang.en: 'Daily field observation of soil, plants, irrigation, and seasons', AppLang.es: 'Seguimiento diario en campo de suelo, plantas y riego', AppLang.fr: 'Suivi quotidien sur le terrain des sols, plantes et arrosage'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '11. أي جانب في الزراعة العملية يجذبك أكثر؟',
          AppLang.en: '11. Which aspect of practical farming appeals most to you?',
          AppLang.es: '11. ¿Qué aspecto de la agricultura práctica te atrae más?',
          AppLang.fr: '11. Quel aspect de l’agriculture pratique vous attire le plus ?',
        },
        'opts': [
          {'k': 'farming', 't': {AppLang.ar: 'زراعة المحاصيل والخضروات والأشجار وتنظيم الري والعناية بها', AppLang.en: 'Growing crops, vegetables, and trees and managing watering', AppLang.es: 'Cultivar hortalizas, árboles y gestionar el riego', AppLang.fr: 'Cultiver légumes, arbres et gérer l’arrosage et l’entretien'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'تنسيق النباتات والألوان والزوايا الجمالية في الحدائق', AppLang.en: 'Arranging plants, colors, and aesthetic garden corners', AppLang.es: 'Combinar plantas, colores y composiciones en jardines', AppLang.fr: 'Composer plantes, couleurs et aménagements esthétiques'}},
          {'k': 'trades', 't': {AppLang.ar: 'تمديد خطوط الري والأنابيب والهياكل الخشبية أو الزراعية', AppLang.en: 'Laying irrigation lines, pipes, and wooden/farm structures', AppLang.es: 'Instalar tuberías de riego y estructuras de madera o cultivo', AppLang.fr: 'Installer canalisations d’arrosage et structures bois/culture'}},
          {'k': 'sewing', 't': {AppLang.ar: 'تجهيز أغطية أو حقائب أو مستلزمات قماشية عملية', AppLang.en: 'Making practical fabric covers, bags, or utility items', AppLang.es: 'Confeccionar fundas, bolsas o útiles de tela', AppLang.fr: 'Confectionner housses, sacs ou accessoires en tissu'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '12. أي جانب في النجارة والكهرباء والسباكة يشدّك أكثر؟',
          AppLang.en: '12. Which aspect of carpentry, electrical wiring, or plumbing attracts you?',
          AppLang.es: '12. ¿Qué aspecto de carpintería, electricidad o fontanería te atrae?',
          AppLang.fr: '12. Quel aspect de menuiserie, électricité ou plomberie vous attire ?',
        },
        'opts': [
          {'k': 'trades', 't': {AppLang.ar: 'الجمع بين فهم توصيل الأسلاك والمياه وتشكيل الأخشاب والصيانة', AppLang.en: 'Combining wiring/plumbing skills with woodwork and maintenance', AppLang.es: 'Combinar electricidad/fontanería con madera y mantenimiento', AppLang.fr: 'Allier électricité/plomberie, travail du bois et entretien'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'تشكيل الخشب والقطع الزخرفية والتشطيب الفني', AppLang.en: 'Shaping wood, decorative pieces, and artistic finishing', AppLang.es: 'Dar forma a la madera y acabados decorativos', AppLang.fr: 'Façonner le bois et réaliser des finitions décoratives'}},
          {'k': 'sewing', 't': {AppLang.ar: 'تنظيم المساحات والتجهيزات الدقيقة للعمل التفصيلي', AppLang.en: 'Organizing detailed workbenches and precise fixtures', AppLang.es: 'Organizar puestos de trabajo precisos para detalle', AppLang.fr: 'Organiser des postes précis pour le travail minutieux'}},
          {'k': 'farming', 't': {AppLang.ar: 'إمداد المياه وتجهيز البيوت أو الأحواض الزراعية', AppLang.en: 'Water supply and building beds or farm enclosures', AppLang.es: 'Suministro de agua y preparación de bancales o cercados', AppLang.fr: 'Alimentation en eau et aménagement de parcelles ou abris'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '13. أي جانب في الخياطة والتفصيل يثير اهتمامك أكثر؟',
          AppLang.en: '13. Which aspect of sewing and tailoring interests you most?',
          AppLang.es: '13. ¿Qué aspecto de la costura y el patronaje te interesa más?',
          AppLang.fr: '13. Quel aspect de la couture et du patronage vous intéresse ?',
        },
        'opts': [
          {'k': 'sewing', 't': {AppLang.ar: 'رسم الباترون وضبط المقاسات وخياطة القطع وتعديلها', AppLang.en: 'Pattern drafting, fitting, sewing garments, and alterations', AppLang.es: 'Patronaje, ajuste, confección de prendas y arreglos', AppLang.fr: 'Patronage, ajustement, confection de vêtements et retouches'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'تناسق الألوان والخامات والتطريز أو اللمسات الفنية', AppLang.en: 'Color/fabric harmony, embroidery, and artistic touches', AppLang.es: 'Armonía de colores/telas, bordados y detalles artísticos', AppLang.fr: 'Harmonie des couleurs/tissus, broderie et touches créatives'}},
          {'k': 'trades', 't': {AppLang.ar: 'فهم آلية الماكينة وصيانتها البسيطة وضبط شد الخيط', AppLang.en: 'Understanding basic machine mechanics, tension, and upkeep', AppLang.es: 'Comprender mecánica básica de la máquina y su ajuste', AppLang.fr: 'Comprendre la mécanique simple de la machine et son réglage'}},
          {'k': 'farming', 't': {AppLang.ar: 'استخدام الألياف والمنتجات الطبيعية المرتبطة بالزراعة', AppLang.en: 'Working with natural fibers and plant-based materials', AppLang.es: 'Trabajar con fibras naturales y materias de origen vegetal', AppLang.fr: 'Travailler des fibres naturelles et matières d’origine végétale'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '14. ما مدى رغبتك في العمل بيديك مقارنة بالعمل المكتبي؟',
          AppLang.en: '14. How much do you prefer hands-on work over desk work?',
          AppLang.es: '14. ¿Cuánto prefieres el trabajo manual frente al de escritorio?',
          AppLang.fr: '14. Préférez-vous le travail manuel au travail de bureau ?',
        },
        'opts': [
          {'k': 'trades', 't': {AppLang.ar: 'أفضّل العمل اليدوي والتطبيقي المباشر بشكل كبير', AppLang.en: 'Strongly prefer direct hands-on and practical work', AppLang.es: 'Prefiero claramente el trabajo manual y práctico directo', AppLang.fr: 'Je préfère nettement le travail manuel et concret'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'أفضّل العمل اليدوي الإبداعي وصناعة الأشياء بنفسي', AppLang.en: 'Prefer creative hands-on making with my own hands', AppLang.es: 'Prefiero crear y fabricar cosas con mis propias manos', AppLang.fr: 'Je préfère créer et fabriquer de mes propres mains'}},
          {'k': 'sewing', 't': {AppLang.ar: 'أفضّل العمل اليدوي الدقيق في التفصيل والخياطة', AppLang.en: 'Prefer precise hands-on tailoring and sewing work', AppLang.es: 'Prefiero el trabajo manual preciso de costura y patronaje', AppLang.fr: 'Je préfère le travail manuel précis de couture et patronage'}},
          {'k': 'farming', 't': {AppLang.ar: 'أفضّل العمل الميداني والزراعي في الطبيعة والهواء الطلق', AppLang.en: 'Prefer outdoor agricultural and field work in nature', AppLang.es: 'Prefiero el trabajo agrícola y de campo al aire libre', AppLang.fr: 'Je préfère le travail agricole et de terrain en plein air'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '15. كيف تتصرف إذا واجهت مشكلة أثناء تنفيذ قطعة أو مهمة؟',
          AppLang.en: '15. How do you respond when a snag happens during a practical task?',
          AppLang.es: '15. ¿Cómo reaccionas si surge un fallo durante una tarea práctica?',
          AppLang.fr: '15. Comment réagissez-vous face à un imprévu en cours de réalisation ?',
        },
        'opts': [
          {'k': 'trades', 't': {AppLang.ar: 'أفحص المصدر والوصلات أو القياس وأصحّح الخطأ بهدوء', AppLang.en: 'Inspect the source, connections, or measurement and fix calmly', AppLang.es: 'Reviso el origen, conexiones o medida y corrijo con calma', AppLang.fr: 'Je vérifie la source, les raccordements ou la mesure et corrige'}},
          {'k': 'sewing', 't': {AppLang.ar: 'أفك الغرزة أو أعدّل الباترون لأضبط المقاس والخط المستقيم', AppLang.en: 'Unpick or adjust the pattern to restore clean lines and fit', AppLang.es: 'Descoso o ajusto el patrón para recuperar la forma y el ajuste', AppLang.fr: 'Je reprends la couture ou ajuste le patron pour un bon tombé'}},
          {'k': 'farming', 't': {AppLang.ar: 'أفحص رطوبة التربة والضوء وحالة الأوراق وأعدّل العناية', AppLang.en: 'Check soil moisture, light, and leaf condition and adjust care', AppLang.es: 'Reviso humedad, luz y hojas y ajusto el cuidado del cultivo', AppLang.fr: 'J’observe humidité, lumière et feuilles et ajuste l’entretien'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'أجرّب معالجة فنية أو بديلاً مناسباً يحافظ على توازن العمل', AppLang.en: 'Try a creative adjustment or alternative that keeps balance', AppLang.es: 'Pruebo un ajuste creativo o alternativa que mantenga el equilibrio', AppLang.fr: 'J’essaie un ajustement créatif qui préserve l’équilibre'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '16. أي عبارة تصف نظرتك إلى الحرف والمهن العملية؟',
          AppLang.en: '16. Which statement reflects your view of trades and practical crafts?',
          AppLang.es: '16. ¿Qué frase refleja tu visión de los oficios prácticos?',
          AppLang.fr: '16. Quelle phrase reflète votre vision des métiers pratiques ?',
        },
        'opts': [
          {'k': 'trades', 't': {AppLang.ar: 'مهن أساسية ومطلوبة باستمرار وتعتمد على الإتقان والسلامة', AppLang.en: 'Essential, steady trades built on mastery and safety', AppLang.es: 'Oficios esenciales y constantes basados en pericia y seguridad', AppLang.fr: 'Des métiers essentiels reposant sur la maîtrise et la sécurité'}},
          {'k': 'farming', 't': {AppLang.ar: 'عمل حيوي يرتبط بالغذاء والبيئة والإنتاج المستمر', AppLang.en: 'Vital work tied to food, environment, and ongoing production', AppLang.es: 'Labor vital vinculada a alimentación, entorno y producción', AppLang.fr: 'Un travail essentiel lié à l’alimentation, l’environnement et la récolte'}},
          {'k': 'sewing', 't': {AppLang.ar: 'حرفة تجمع الدقة والذوق والقدرة على الإنتاج والتعديل', AppLang.en: 'A craft uniting precision, taste, making, and tailoring', AppLang.es: 'Un oficio que une precisión, gusto, confección y ajuste', AppLang.fr: 'Un métier alliant précision, goût, confection et retouche'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'تعبير فني وحرفي يضيف جمالاً وقيمة ملموسة للحياة', AppLang.en: 'Artistic and craft expression adding beauty and tangible value', AppLang.es: 'Expresión artística y artesanal que aporta belleza y valor', AppLang.fr: 'Une expression artistique et artisanale qui crée de la valeur'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '17. ما الذي يهمك أكثر في الأدوات التي تستخدمها؟',
          AppLang.en: '17. What matters most to you about the tools you use?',
          AppLang.es: '17. ¿Qué es lo que más te importa sobre las herramientas que usas?',
          AppLang.fr: '17. Qu’est-ce qui compte le plus dans les outils que vous utilisez ?',
        },
        'opts': [
          {'k': 'trades', 't': {AppLang.ar: 'المتانة والأمان والدقة وسهولة التحكم', AppLang.en: 'Durability, safety, accuracy, and reliable control', AppLang.es: 'Resistencia, seguridad, precisión y buen control', AppLang.fr: 'Robustesse, sécurité, précision et bonne prise en main'}},
          {'k': 'sewing', 't': {AppLang.ar: 'حدّة القص ودقة القياس وانتظام الغرزة', AppLang.en: 'Sharp cutting, accurate measuring, and steady stitch quality', AppLang.es: 'Buen corte, medida exacta y puntada regular', AppLang.fr: 'Qualité de coupe, précision de mesure et régularité du point'}},
          {'k': 'farming', 't': {AppLang.ar: 'ملاءمتها للتربة والري والعناية بالنبات دون إضرار به', AppLang.en: 'Suitability for soil, watering, and gentle plant care', AppLang.es: 'Adecuación al suelo, riego y cuidado suave de la planta', AppLang.fr: 'Adaptation au sol, à l’arrosage et au respect des plantes'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'استجابتها لحركة اليد وإبراز ملمس الخامة واللون', AppLang.en: 'Responsiveness to hand movement and texture/color expression', AppLang.es: 'Respuesta al gesto y expresión de textura y color', AppLang.fr: 'Réactivité du geste et rendu de la matière et de la couleur'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '18. كيف تفضّل تنظيم وقتك في يوم عملي؟',
          AppLang.en: '18. How do you prefer structuring your time on a practical day?',
          AppLang.es: '18. ¿Cómo prefieres organizar tu tiempo en una jornada práctica?',
          AppLang.fr: '18. Comment préférez-vous organiser une journée pratique ?',
        },
        'opts': [
          {'k': 'farming', 't': {AppLang.ar: 'العمل في الأوقات المناسبة للجو والري والعناية اليومية بالمحاصيل', AppLang.en: 'Working suited to weather, watering schedules, and daily crop care', AppLang.es: 'Ajustado al clima, horarios de riego y cuidado diario', AppLang.fr: 'Adapté à la météo, à l’arrosage et au suivi quotidien'}},
          {'k': 'trades', 't': {AppLang.ar: 'مراحل واضحة: فحص وقياس، تنفيذ وتركيب، ثم اختبار وتشطيب', AppLang.en: 'Clear phases: inspect/measure, install/build, then test/finish', AppLang.es: 'Fases claras: medir/revisar, montar/instalar y comprobar', AppLang.fr: 'Étapes claires : mesurer/contrôler, poser/assembler, vérifier'}},
          {'k': 'sewing', 't': {AppLang.ar: 'تقسيم العمل بين القياس والباترون والقص والخياطة والكي', AppLang.en: 'Dividing time across measuring, pattern, cutting, sewing, and pressing', AppLang.es: 'Dividir entre medidas, patrón, corte, costura y planchado', AppLang.fr: 'Répartir entre mesures, patron, coupe, couture et repassage'}},
          {'k': 'fine_arts', 't': {AppLang.ar: 'جلسات تركيز متواصلة لإنجاز التصميم والتشكيل الفني', AppLang.en: 'Focused studio blocks to complete design and craft work', AppLang.es: 'Bloques concentrados para avanzar en el diseño y la pieza', AppLang.fr: 'Séances concentrées pour faire avancer la création'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '19. هل تفضّل العمل الفردي المتقن أم العمل ضمن فريق صغير؟',
          AppLang.en: '19. Do you prefer focused solo craft or a small practical team?',
          AppLang.es: '19. ¿Prefieres trabajo individual concentrado o un equipo pequeño?',
          AppLang.fr: '19. Préférez-vous un travail individuel soigné ou une petite équipe ?',
        },
        'opts': [
          {'k': 'fine_arts', 't': {AppLang.ar: 'أحب التركيز الفردي لإخراج بصمتي، مع تبادل الآراء في المعارض', AppLang.en: 'Focused solo work for my voice, sharing feedback in critiques', AppLang.es: 'Trabajo individual concentrado, compartiendo ideas en revisiones', AppLang.fr: 'Travail individuel concentré avec échanges lors des retours'}},
          {'k': 'sewing', 't': {AppLang.ar: 'أرتاح للتركيز الدقيق على القطعة أو العمل مع مشغل صغير', AppLang.en: 'Comfortable focusing on a garment or in a small tailoring studio', AppLang.es: 'Cómodo concentrado en la prenda o en un taller pequeño', AppLang.fr: 'À l’aise concentré sur la pièce ou en petit atelier'}},
          {'k': 'trades', 't': {AppLang.ar: 'أستمتع بالتنفيذ الدقيق سواء بمفردي أو ضمن فريق فني متعاون', AppLang.en: 'Enjoy hands-on execution solo or in a coordinated trade crew', AppLang.es: 'Disfruto ejecutar solo o en un equipo técnico coordinado', AppLang.fr: 'J’apprécie l’exécution seul ou en petite équipe technique'}},
          {'k': 'farming', 't': {AppLang.ar: 'أحب العمل الميداني المستقل أو التعاوني في رعاية الأرض والمحاصيل', AppLang.en: 'Like independent or cooperative field care of land and crops', AppLang.es: 'Me gusta el cuidado en campo solo o en equipo en cultivos', AppLang.fr: 'J’aime le travail sur le terrain seul ou en équipe'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '20. أي مسار عملي أو حرفي يبدو الأقرب لميولك الحالية؟',
          AppLang.en: '20. Which practical or craft track feels closest to your current interest?',
          AppLang.es: '20. ¿Qué ruta práctica o artesanal se acerca más a tu interés?',
          AppLang.fr: '20. Quel parcours pratique ou artisanal correspond le mieux à votre intérêt ?',
        },
        'opts': [
          {'k': 'fine_arts', 't': {AppLang.ar: 'الفنون التشكيلية والحرف اليدوية', AppLang.en: 'Fine Arts & Applied Crafts', AppLang.es: 'Bellas Artes y Artes Aplicadas', AppLang.fr: 'Beaux-Arts & Métiers d’Art'}},
          {'k': 'trades', 't': {AppLang.ar: 'النجارة، التمديدات الكهربائية، السباكة والحرف', AppLang.en: 'Carpentry, Electrical, Plumbing & Trades', AppLang.es: 'Carpintería, Electricidad, Fontanería y Oficios', AppLang.fr: 'Menuiserie, Électricité, Plomberie & Métiers'}},
          {'k': 'sewing', 't': {AppLang.ar: 'الخياطة، التفصيل والحرف النسيجية', AppLang.en: 'Sewing, Tailoring & Textile Craft', AppLang.es: 'Costura, Patronaje y Artes Textiles', AppLang.fr: 'Couture, Modélisme & Arts Textiles'}},
          {'k': 'farming', 't': {AppLang.ar: 'الزراعة العملية ورعاية المحاصيل', AppLang.en: 'Practical Farming & Crop Care', AppLang.es: 'Agricultura Práctica y Cultivo', AppLang.fr: 'Agriculture Pratique & Culture'}},
        ],
      },
    ];

    return raw
        .map(
          (item) => QuizQuestion(
            question: Map<AppLang, String>.from(item['q'] as Map),
            options: (item['opts'] as List)
                .map(
                  (o) => QuizOption(
                    targetKey: o['k'] as String,
                    text: Map<AppLang, String>.from(o['t'] as Map),
                  ),
                )
                .toList(),
          ),
        )
        .toList();
  }

  // ===========================================================================
  // QUIZ 3: WORK STYLE & PREFERRED ENVIRONMENT ASSESSMENT (20 QUESTIONS)
  // ===========================================================================
  List<QuizQuestion> _buildWorkStyleQuiz() {
    const List> raw = [
      {
        'q': {
          AppLang.ar: '1. كيف تفضّل أن يبدأ يومك الدراسي أو العملي؟',
          AppLang.en: '1. How do you prefer your study or work day to begin?',
          AppLang.es: '1. ¿Cómo prefieres que empiece tu jornada de estudio o trabajo?',
          AppLang.fr: '1. Comment préférez-vous débuter votre journée d’étude ou de travail ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'بتحليل مسألة أو تجربة أو بحث علمي وتقني مركز', AppLang.en: 'Analyzing a problem, experiment, or technical/scientific topic', AppLang.es: 'Analizando un problema, experimento o tema técnico/científico', AppLang.fr: 'Analysant un problème, une expérience ou un sujet technique'}},
          {'k': 'organizational', 't': {AppLang.ar: 'بمراجعة الجدول والأولويات والميزانية أو القواعد المنظمة', AppLang.en: 'Reviewing schedule, priorities, budgets, or structured rules', AppLang.es: 'Revisando agenda, prioridades, presupuestos o normas', AppLang.fr: 'Vérifiant planning, priorités, budgets ou règles d’organisation'}},
          {'k': 'communicative', 't': {AppLang.ar: 'بالتواصل والنقاش أو الشرح أو التصميم التفاعلي مع الآخرين', AppLang.en: 'Connecting, discussing, teaching, or designing with others', AppLang.es: 'Dialogando, explicando o diseñando con otras personas', AppLang.fr: 'Échangeant, expliquant ou concevant avec d’autres personnes'}},
          {'k': 'practical', 't': {AppLang.ar: 'بالعمل اليدوي أو الميداني المباشر وإنتاج شيء ملموس', AppLang.en: 'Jumping into hands-on or field work to produce tangible results', AppLang.es: 'Pasando a la acción práctica o de campo con resultados tangibles', AppLang.fr: 'Passant à l’action pratique ou sur le terrain avec du concret'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '2. أي بيئة عمل تشعر فيها بأنك أكثر إنتاجية؟',
          AppLang.en: '2. In which work environment do you feel most productive?',
          AppLang.es: '2. ¿En qué entorno de trabajo te sientes más productivo?',
          AppLang.fr: '2. Dans quel environnement êtes-vous le plus productif ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'بيئة بحثية أو مختبرية أو تقنية تتيح التعمق والتحليل', AppLang.en: 'Research, lab, or technical setting allowing deep analysis', AppLang.es: 'Entorno de investigación, laboratorio o análisis técnico profundo', AppLang.fr: 'Cadre de recherche, laboratoire ou analyse technique approfondie'}},
          {'k': 'organizational', 't': {AppLang.ar: 'مؤسسة أو مكتب منظم واضح الأدوار والمواعيد والأهداف', AppLang.en: 'Structured office or organization with clear roles and milestones', AppLang.es: 'Organización u oficina estructurada con metas y plazos claros', AppLang.fr: 'Organisation ou bureau structuré avec rôles et objectifs clairs'}},
          {'k': 'communicative', 't': {AppLang.ar: 'مساحة تفاعلية تجمع بين الحوار والتعليم والتصميم والتواصل', AppLang.en: 'Interactive space combining dialogue, learning, design, and outreach', AppLang.es: 'Espacio interactivo que une diálogo, enseñanza y diseño', AppLang.fr: 'Espace interactif alliant échange, pédagogie et conception'}},
          {'k': 'practical', 't': {AppLang.ar: 'بيئة حركة وتطبيق عملي تبتعد عن الجلوس المكتبي الطويل', AppLang.en: 'Active, hands-on setting away from prolonged desk sitting', AppLang.es: 'Entorno activo y práctico lejos del escritorio continuo', AppLang.fr: 'Cadre actif et concret loin du travail de bureau prolongé'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '3. عندما تواجه قراراً مهماً، على ماذا تعتمد أولاً؟',
          AppLang.en: '3. When facing an important decision, what do you rely on first?',
          AppLang.es: '3. Ante una decisión importante, ¿en qué te apoyas primero?',
          AppLang.fr: '3. Face à une décision importante, sur quoi vous appuyez-vous ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'الأدلة المنطقية والبيانات والفرضيات القابلة للتحقق', AppLang.en: 'Logical evidence, data, and verifiable hypotheses', AppLang.es: 'Evidencia lógica, datos e hipótesis comprobables', AppLang.fr: 'Preuves logiques, données et hypothèses vérifiables'}},
          {'k': 'organizational', 't': {AppLang.ar: 'المقارنة بين التكاليف والمخاطر والقواعد المنظمة', AppLang.en: 'Weighing costs, risks, and governing rules', AppLang.es: 'Comparar costos, riesgos y normas aplicables', AppLang.fr: 'Comparer coûts, risques et règles applicables'}},
          {'k': 'communicative', 't': {AppLang.ar: 'أثر القرار على الناس وقيمهم وتجربتهم اليومية', AppLang.en: 'How the decision affects people, values, and experience', AppLang.es: 'El impacto de la decisión en las personas y su experiencia', AppLang.fr: 'L’impact de la décision sur les personnes et leur vécu'}},
          {'k': 'practical', 't': {AppLang.ar: 'التجربة العملية المباشرة ومدى قابلية التنفيذ على أرض الواقع', AppLang.en: 'Direct practical testing and real-world feasibility', AppLang.es: 'La prueba práctica directa y la viabilidad real', AppLang.fr: 'L’essai pratique direct et la faisabilité concrète'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '4. ما أكثر شيء يزعجك في العمل أو الدراسة؟',
          AppLang.en: '4. What frustrates you most in work or study?',
          AppLang.es: '4. ¿Qué te frustra más en el trabajo o el estudio?',
          AppLang.fr: '4. Qu’est-ce qui vous gêne le plus dans le travail ou les études ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'الاستنتاجات السطحية غير المبنية على دليل أو منطق', AppLang.en: 'Superficial conclusions lacking evidence or logic', AppLang.es: 'Conclusiones superficiales sin evidencia ni lógica', AppLang.fr: 'Conclusions hâtives sans preuve ni logique'}},
          {'k': 'organizational', 't': {AppLang.ar: 'الفوضى وغياب الخطة أو تضارب الصلاحيات', AppLang.en: 'Disorganization, lack of plan, or unclear roles', AppLang.es: 'Desorden, falta de plan o roles confusos', AppLang.fr: 'Désordre, absence de plan ou rôles flous'}},
          {'k': 'communicative', 't': {AppLang.ar: 'العزلة التامة وغياب التفاعل الإنساني أو التعبير الإبداعي', AppLang.en: 'Total isolation without human interaction or expression', AppLang.es: 'Aislamiento total sin interacción humana ni creatividad', AppLang.fr: 'Isolement total sans échange humain ni créativité'}},
          {'k': 'practical', 't': {AppLang.ar: 'الكلام النظري الطويل دون تطبيق ملموس على أرض الواقع', AppLang.en: 'Endless theory without tangible hands-on execution', AppLang.es: 'Teoría interminable sin aplicación práctica tangible', AppLang.fr: 'Théorie interminable sans mise en pratique concrète'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '5. كيف تفضّل التعاون مع الآخرين؟',
          AppLang.en: '5. How do you prefer collaborating with others?',
          AppLang.es: '5. ¿Cómo prefieres colaborar con los demás?',
          AppLang.fr: '5. Comment préférez-vous collaborer avec les autres ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'تبادل البحوث والحلول التقنية والعلمية المتخصصة', AppLang.en: 'Exchanging specialized research and technical solutions', AppLang.es: 'Intercambiar investigación y soluciones técnicas', AppLang.fr: 'Échanger recherches et solutions techniques pointues'}},
          {'k': 'organizational', 't': {AppLang.ar: 'قيادة التنسيق وضبط الجداول والجودة والالتزام', AppLang.en: 'Coordinating schedules, quality, and clear commitments', AppLang.es: 'Coordinar plazos, calidad y compromisos claros', AppLang.fr: 'Coordonner plannings, qualité et engagements clairs'}},
          {'k': 'communicative', 't': {AppLang.ar: 'الشرح والتدريب والاستماع وبناء التفاهم المشترك', AppLang.en: 'Explaining, mentoring, listening, and building shared understanding', AppLang.es: 'Explicar, escuchar y construir entendimiento común', AppLang.fr: 'Expliquer, écouter et bâtir une compréhension commune'}},
          {'k': 'practical', 't': {AppLang.ar: 'العمل جنباً إلى جنب لإنجاز مهمة ميدانية أو حرفية', AppLang.en: 'Working side-by-side to complete a physical or craft task', AppLang.es: 'Trabajar codo a codo en una tarea práctica o de taller', AppLang.fr: 'Travailler côte à côte sur une tâche concrète ou d’atelier'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '6. أي نوع من التغذية الراجعة يساعدك على التحسّن أكثر؟',
          AppLang.en: '6. Which type of feedback helps you improve most?',
          AppLang.es: '6. ¿Qué tipo de retroalimentación te ayuda más a mejorar?',
          AppLang.fr: '6. Quel retour vous aide le plus à progresser ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'مراجعة منهجية لدقة التحليل والمنطق والبيانات', AppLang.en: 'Methodical review of analytical rigor and data accuracy', AppLang.es: 'Revisión metódica del rigor analítico y los datos', AppLang.fr: 'Revue méthodique de la rigueur analytique et des données'}},
          {'k': 'organizational', 't': {AppLang.ar: 'تقييم واضح لمؤشرات الإنجاز والكفاءة والالتزام بالمعايير', AppLang.en: 'Clear evaluation of milestones, efficiency, and standards', AppLang.es: 'Evaluación clara de metas, eficiencia y estándares', AppLang.fr: 'Évaluation claire des jalons, de l’efficacité et des normes'}},
          {'k': 'communicative', 't': {AppLang.ar: 'حوار بنّاء يوضّح أثر الرسالة أو التصميم على المتلقي', AppLang.en: 'Constructive dialogue on how a message or design is received', AppLang.es: 'Diálogo constructivo sobre el impacto en las personas', AppLang.fr: 'Dialogue constructif sur la réception par le public'}},
          {'k': 'practical', 't': {AppLang.ar: 'توجيه عملي مباشر أثناء التجربة في الورشة أو المختبر', AppLang.en: 'Direct hands-on coaching during workshop or lab practice', AppLang.es: 'Guía práctica directa durante la ejecución en taller', AppLang.fr: 'Conseil pratique direct lors de l’exécution en atelier'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '7. ما درجة التنظيم التي تفضّلها في مهامك اليومية؟',
          AppLang.en: '7. What level of structure do you prefer in daily tasks?',
          AppLang.es: '7. ¿Qué nivel de estructura prefieres en tus tareas diarias?',
          AppLang.fr: '7. Quel degré de structure préférez-vous au quotidien ?',
        },
        'opts': [
          {'k': 'organizational', 't': {AppLang.ar: 'إجراءات واضحة وجداول دقيقة وقوائم تحقق', AppLang.en: 'Clear procedures, schedules, and checklists', AppLang.es: 'Procedimientos claros, horarios y listas de control', AppLang.fr: 'Procédures claires, plannings et listes de contrôle'}},
          {'k': 'analytical', 't': {AppLang.ar: 'مساحة كافية للتفكير العميق وحل المشكلات المعقدة دون مقاطعة', AppLang.en: 'Uninterrupted blocks for deep problem-solving', AppLang.es: 'Bloques sin interrupciones para resolver problemas complejos', AppLang.fr: 'Plages sans interruption pour résoudre des problèmes complexes'}},
          {'k': 'communicative', 't': {AppLang.ar: 'توازن مرن بين التحضير الفردي واللقاءات التفاعلية', AppLang.en: 'Flexible balance between preparation and interactive sessions', AppLang.es: 'Equilibrio flexible entre preparación y reuniones', AppLang.fr: 'Équilibre souple entre préparation et échanges'}},
          {'k': 'practical', 't': {AppLang.ar: 'مهام تطبيقية متجددة ترتبط بنتائج ملموسة في المكان', AppLang.en: 'Varied hands-on tasks tied to tangible physical results', AppLang.es: 'Tareas prácticas variadas con resultados tangibles', AppLang.fr: 'Tâches pratiques variées liées à des résultats concrets'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '8. أي مهارة ترى أنها نقطة قوتك في التعامل مع الضغوط؟',
          AppLang.en: '8. Which strength helps you most under pressure?',
          AppLang.es: '8. ¿Qué fortaleza te ayuda más bajo presión?',
          AppLang.fr: '8. Quel atout vous aide le plus sous pression ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'الهدوء الذهني وتفكيك المشكلة إلى أسبابها الجذرية', AppLang.en: 'Mental calm and breaking problems down to root causes', AppLang.es: 'Calma mental y análisis de causas raíz', AppLang.fr: 'Calme intellectuel et recherche des causes profondes'}},
          {'k': 'organizational', 't': {AppLang.ar: 'إعادة ترتيب الأولويات وتوزيع الوقت والموارد بحزم', AppLang.en: 'Re-prioritizing tasks, time, and resources decisively', AppLang.es: 'Reordenar prioridades, tiempo y recursos con firmeza', AppLang.fr: 'Réorganiser priorités, temps et ressources avec méthode'}},
          {'k': 'communicative', 't': {AppLang.ar: 'تهدئة الأجواء وتوضيح الصورة وبناء الثقة بين الأطراف', AppLang.en: 'Calming tension, clarifying goals, and building trust', AppLang.es: 'Calmar tensiones, aclarar objetivos y generar confianza', AppLang.fr: 'Apaiser les tensions, clarifier et instaurer la confiance'}},
          {'k': 'practical', 't': {AppLang.ar: 'التدخل العملي السريع والمنضبط لإصلاح الخلل', AppLang.en: 'Prompt, disciplined hands-on action to fix the issue', AppLang.es: 'Intervención práctica rápida y disciplinada', AppLang.fr: 'Intervention concrète rapide et disciplinée'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '9. كيف تفضّل عرض نتائج عملك في نهاية المشروع؟',
          AppLang.en: '9. How do you prefer presenting outcomes at the end of a project?',
          AppLang.es: '9. ¿Cómo prefieres presentar los resultados de un proyecto?',
          AppLang.fr: '9. Comment préférez-vous présenter les résultats d’un projet ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'تقرير علمي أو تقني موثّق بالأدلة والبيانات', AppLang.en: 'Documented technical or research report with data', AppLang.es: 'Informe técnico o científico respaldado por datos', AppLang.fr: 'Rapport technique ou scientifique étayé par des données'}},
          {'k': 'organizational', 't': {AppLang.ar: 'ملخص تنفيذي يبيّن التكلفة والعائد والخطوات القادمة', AppLang.en: 'Executive summary highlighting cost, return, and next steps', AppLang.es: 'Resumen ejecutivo con costos, retorno y siguientes pasos', AppLang.fr: 'Synthèse exécutive avec coûts, rendement et étapes suivantes'}},
          {'k': 'communicative', 't': {AppLang.ar: 'عرض تفاعلي أو بصري يسهّل الفهم ويثير النقاش البنّاء', AppLang.en: 'Interactive or visual presentation sparking clear understanding', AppLang.es: 'Presentación visual e interactiva fácil de comprender', AppLang.fr: 'Présentation visuelle et interactive claire et engageante'}},
          {'k': 'practical', 't': {AppLang.ar: 'نموذج عملي جاهز للتشغيل أو منتج ملموس بين يدي الجمهور', AppLang.en: 'Working prototype or tangible finished product', AppLang.es: 'Prototipo funcional o producto tangible terminado', AppLang.fr: 'Prototype fonctionnel ou réalisation concrète achevée'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '10. ما نوع التعلّم المستمر الذي تستمتع به بعد التخرج؟',
          AppLang.en: '10. Which ongoing learning do you enjoy after graduation?',
          AppLang.es: '10. ¿Qué aprendizaje continuo disfrutas tras graduarte?',
          AppLang.fr: '10. Quel apprentissage continu appréciez-vous après vos études ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'متابعة الأبحاث العلمية والتقنيات الحديثة والمنهجيات', AppLang.en: 'Following scientific research, new technologies, and methods', AppLang.es: 'Seguir investigaciones científicas y nuevas metodologías', AppLang.fr: 'Suivre la recherche scientifique et les nouvelles méthodes'}},
          {'k': 'organizational', 't': {AppLang.ar: 'تطوير مهارات القيادة والإدارة المالية والتخطيط الاستراتيجي', AppLang.en: 'Developing leadership, financial management, and strategy', AppLang.es: 'Desarrollar liderazgo, gestión financiera y estrategia', AppLang.fr: 'Développer leadership, gestion financière et stratégie'}},
          {'k': 'communicative', 't': {AppLang.ar: 'تعلّم لغات جديدة ومهارات الإقناع والتصميم التفاعلي', AppLang.en: 'Learning languages, persuasion, and interactive design', AppLang.es: 'Aprender idiomas, comunicación y diseño interactivo', AppLang.fr: 'Apprendre des langues, la communication et le design'}},
          {'k': 'practical', 't': {AppLang.ar: 'إتقان أدوات وخامات وتقنيات تنفيذ ميدانية وحرفية جديدة', AppLang.en: 'Mastering new tools, materials, and field/craft techniques', AppLang.es: 'Dominar nuevas herramientas, materiales y técnicas de oficio', AppLang.fr: 'Maîtriser de nouveaux outils, matériaux et techniques pratiques'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '11. أي جملة تصف نظرتك إلى التفاصيل؟',
          AppLang.en: '11. Which statement best describes your view of details?',
          AppLang.es: '11. ¿Qué frase describe mejor tu relación con los detalles?',
          AppLang.fr: '11. Quelle phrase décrit le mieux votre rapport aux détails ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'التفاصيل الدقيقة تكشف صحة الفرضية أو موضع الخلل', AppLang.en: 'Fine details reveal whether a hypothesis or model holds', AppLang.es: 'Los detalles revelan si una hipótesis o modelo es sólido', AppLang.fr: 'Les détails révèlent la validité d’une hypothèse ou d’un modèle'}},
          {'k': 'organizational', 't': {AppLang.ar: 'ضبط التفاصيل المالية والقانونية يحمي المؤسسة من المخاطر', AppLang.en: 'Controlling financial and legal details prevents risk', AppLang.es: 'Controlar detalles financieros y legales previene riesgos', AppLang.fr: 'Maîtriser les détails financiers et juridiques prévient les risques'}},
          {'k': 'communicative', 't': {AppLang.ar: 'التفاصيل اللغوية والبصرية تصنع وضوح الرسالة وجمالها', AppLang.en: 'Linguistic and visual details create clarity and appeal', AppLang.es: 'Los detalles lingüísticos y visuales aportan claridad', AppLang.fr: 'Les détails linguistiques et visuels créent clarté et harmonie'}},
          {'k': 'practical', 't': {AppLang.ar: 'دقة القياس والتشطيب اليدوي تميّز العمل المتقن', AppLang.en: 'Accurate measurement and finishing distinguish quality craft', AppLang.es: 'La medición exacta y el acabado distinguen el buen oficio', AppLang.fr: 'La précision de mesure et de finition distingue le travail soigné'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '12. كيف تتصرف عندما تُكلّف بمهمة جديدة تماماً؟',
          AppLang.en: '12. How do you act when assigned a completely unfamiliar task?',
          AppLang.es: '12. ¿Cómo actúas ante una tarea totalmente nueva?',
          AppLang.fr: '12. Comment agissez-vous face à une tâche entièrement nouvelle ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'أبحث عن المراجع والأسس النظرية لفهمها من الجذور', AppLang.en: 'Search references and fundamentals to understand it deeply', AppLang.es: 'Busco referencias y fundamentos para comprenderla a fondo', AppLang.fr: 'Je cherche les références et fondements pour comprendre en profondeur'}},
          {'k': 'organizational', 't': {AppLang.ar: 'أحدّد الهدف والجدول الزمني والموارد المطلوبة قبل البدء', AppLang.en: 'Define scope, timeline, and required resources first', AppLang.es: 'Defino objetivo, cronograma y recursos antes de empezar', AppLang.fr: 'Je définis objectif, calendrier et ressources avant de démarrer'}},
          {'k': 'communicative', 't': {AppLang.ar: 'أستشير أصحاب الخبرة وأناقش الزملاء لتبادل الرؤى', AppLang.en: 'Consult experienced peers and exchange perspectives', AppLang.es: 'Consulto a personas con experiencia e intercambio ideas', AppLang.fr: 'Je consulte des personnes expérimentées et échange des idées'}},
          {'k': 'practical', 't': {AppLang.ar: 'أبدأ بتجربة نموذج أولي صغير لأتعلم بالممارسة المباشرة', AppLang.en: 'Start with a small hands-on trial to learn by doing', AppLang.es: 'Empiezo con una prueba práctica pequeña para aprender haciendo', AppLang.fr: 'Je commence par un petit essai concret pour apprendre par la pratique'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '13. أي أسلوب قيادة أو عمل تحترمه أكثر؟',
          AppLang.en: '13. Which style of leadership or work do you respect most?',
          AppLang.es: '13. ¿Qué estilo de liderazgo o trabajo respetas más?',
          AppLang.fr: '13. Quel style de leadership ou de travail respectez-vous le plus ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'الاعتماد على العلم والمعرفة الموضوعية لا التخمين', AppLang.en: 'Relying on objective knowledge and evidence over guesswork', AppLang.es: 'Basarse en conocimiento objetivo y evidencia', AppLang.fr: 'S’appuyer sur la connaissance objective et les preuves'}},
          {'k': 'organizational', 't': {AppLang.ar: 'الانضباط والوضوح والعدل في توزيع المسؤوليات', AppLang.en: 'Discipline, clarity, and fairness in responsibilities', AppLang.es: 'Disciplina, claridad y equidad en responsabilidades', AppLang.fr: 'Discipline, clarté et équité dans les responsabilités'}},
          {'k': 'communicative', 't': {AppLang.ar: 'الإنصات والتشجيع وبناء بيئة محفزة للتعلّم', AppLang.en: 'Listening, encouragement, and fostering a learning culture', AppLang.es: 'Escucha, estímulo y entorno favorable al aprendizaje', AppLang.fr: 'Écoute, encouragement et climat propice à l’apprentissage'}},
          {'k': 'practical', 't': {AppLang.ar: 'القدوة العملية والعمل المباشر وإتقان الصنعة', AppLang.en: 'Leading by hands-on example and mastery of craft', AppLang.es: 'Dar ejemplo práctico y dominar el oficio', AppLang.fr: 'Donner l’exemple par la pratique et la maîtrise du geste'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '14. ما طبيعة الحركة اليومية التي تناسبك في العمل؟',
          AppLang.en: '14. Which daily physical pace suits you best at work?',
          AppLang.es: '14. ¿Qué ritmo físico diario te conviene más en el trabajo?',
          AppLang.fr: '14. Quel rythme physique quotidien vous convient le mieux ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'جلسات تركيز هادئة أمام الحاسوب أو المختبر أو الكتب', AppLang.en: 'Calm focus sessions at a computer, lab, or library', AppLang.es: 'Sesiones tranquilas de concentración en ordenador o laboratorio', AppLang.fr: 'Séances calmes de concentration sur ordinateur ou en labo'}},
          {'k': 'organizational', 't': {AppLang.ar: 'تنقّل منظم بين المكتب والاجتماعات ومتابعة المشاريع', AppLang.en: 'Structured mix of desk work, meetings, and project reviews', AppLang.es: 'Combinación ordenada de oficina, reuniones y seguimiento', AppLang.fr: 'Alternance organisée entre bureau, réunions et suivi'}},
          {'k': 'communicative', 't': {AppLang.ar: 'تفاعل مستمر مع الطلاب أو العملاء أو فرق التصميم', AppLang.en: 'Ongoing interaction with students, clients, or design teams', AppLang.es: 'Interacción continua con estudiantes, clientes o equipos', AppLang.fr: 'Interaction continue avec étudiants, clients ou équipes'}},
          {'k': 'practical', 't': {AppLang.ar: 'عمل حركي ونشاط بدني في الورشة أو الحقل أو الموقع', AppLang.en: 'Active physical work in a workshop, field, or site', AppLang.es: 'Trabajo activo y físico en taller, campo u obra', AppLang.fr: 'Travail actif et physique en atelier, sur le terrain ou chantier'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '15. أي نوع من المشكلات يسعدك حلّه للآخرين؟',
          AppLang.en: '15. Which kind of problem do you enjoy solving for others?',
          AppLang.es: '15. ¿Qué tipo de problema disfrutas resolver para otros?',
          AppLang.fr: '15. Quel type de problème aimez-vous résoudre pour autrui ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'مشكلات تقنية أو طبية أو هندسية معقدة', AppLang.en: 'Complex technical, medical, or engineering problems', AppLang.es: 'Problemas técnicos, médicos o de ingeniería complejos', AppLang.fr: 'Problèmes techniques, médicaux ou d’ingénierie complexes'}},
          {'k': 'organizational', 't': {AppLang.ar: 'مشكلات التنظيم والتمويل والعقود وتطوير الأعمال', AppLang.en: 'Organizational, financial, legal, or business problems', AppLang.es: 'Problemas organizativos, financieros, legales o de negocio', AppLang.fr: 'Problèmes organisationnels, financiers, juridiques ou commerciaux'}},
          {'k': 'communicative', 't': {AppLang.ar: 'صعوبات الفهم والتعلّم والتواصل وتجربة المستخدم', AppLang.en: 'Learning, communication, language, or usability barriers', AppLang.es: 'Dificultades de aprendizaje, comunicación o usabilidad', AppLang.fr: 'Difficultés d’apprentissage, de communication ou d’ergonomie'}},
          {'k': 'practical', 't': {AppLang.ar: 'أعطال الصيانة والتفصيل والزراعة والأعمال الحرفية', AppLang.en: 'Maintenance, tailoring, cultivation, and craft needs', AppLang.es: 'Necesidades de mantenimiento, costura, cultivo y oficio', AppLang.fr: 'Besoins d’entretien, couture, culture et artisanat'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '16. عندما تقرأ سيرة شخصية ملهمة، ما الجانب الذي يشدّك فيها؟',
          AppLang.en: '16. When reading a biography, which aspect inspires you most?',
          AppLang.es: '16. Al leer una biografía, ¿qué aspecto te inspira más?',
          AppLang.fr: '16. En lisant une biographie, quel aspect vous inspire le plus ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'الاكتشافات العلمية والابتكارات التقنية والبحثية', AppLang.en: 'Scientific discoveries and technical breakthroughs', AppLang.es: 'Descubrimientos científicos e innovaciones técnicas', AppLang.fr: 'Découvertes scientifiques et avancées techniques'}},
          {'k': 'organizational', 't': {AppLang.ar: 'بناء المؤسسات والانضباط المالي والإداري والقيادة', AppLang.en: 'Building institutions, financial discipline, and leadership', AppLang.es: 'Construir instituciones, disciplina financiera y liderazgo', AppLang.fr: 'Bâtir des institutions, discipline financière et leadership'}},
          {'k': 'communicative', 't': {AppLang.ar: 'التأثير التربوي والأدبي والإنساني في حياة الناس', AppLang.en: 'Educational, literary, and human impact on people’s lives', AppLang.es: 'Impacto educativo, literario y humano en las personas', AppLang.fr: 'Impact éducatif, littéraire et humain sur la vie des gens'}},
          {'k': 'practical', 't': {AppLang.ar: 'إتقان الحرفة والصبر في العمل اليدوي والزراعي والفني', AppLang.en: 'Mastery of craft and patience in hands-on work', AppLang.es: 'Maestría artesanal y paciencia en el trabajo manual', AppLang.fr: 'Maîtrise artisanale et patience dans le travail manuel'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '17. ما أكثر قيمة مهنية تحرص عليها في مستقبلك؟',
          AppLang.en: '17. Which professional value matters most to you?',
          AppLang.es: '17. ¿Qué valor profesional es más importante para ti?',
          AppLang.fr: '17. Quelle valeur professionnelle compte le plus pour vous ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'الدقة العلمية والموضوعية والاستمرار في التعلّم', AppLang.en: 'Scientific accuracy, objectivity, and lifelong learning', AppLang.es: 'Precisión científica, objetividad y aprendizaje continuo', AppLang.fr: 'Rigueur scientifique, objectivité et apprentissage continu'}},
          {'k': 'organizational', 't': {AppLang.ar: 'الأمانة والنزاهة والالتزام بالقواعد والمعايير', AppLang.en: 'Integrity, accountability, and adherence to standards', AppLang.es: 'Integridad, responsabilidad y cumplimiento de normas', AppLang.fr: 'Intégrité, responsabilité et respect des règles'}},
          {'k': 'communicative', 't': {AppLang.ar: 'الوضوح والتعاطف وخدمة الإنسان والمجتمع', AppLang.en: 'Clarity, empathy, and serving people and community', AppLang.es: 'Claridad, empatía y servicio a las personas', AppLang.fr: 'Clarté, empathie et service aux personnes'}},
          {'k': 'practical', 't': {AppLang.ar: 'الإتقان العملي والسلامة والاعتماد على مهارة اليد', AppLang.en: 'Craftsmanship, safety, and self-reliant hands-on skill', AppLang.es: 'Buen oficio, seguridad y destreza práctica', AppLang.fr: 'Savoir-faire, sécurité et autonomie pratique'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '18. كيف تفضّل قياس أثر عملك في المجتمع؟',
          AppLang.en: '18. How do you prefer measuring your impact on society?',
          AppLang.es: '18. ¿Cómo prefieres medir el impacto de tu trabajo?',
          AppLang.fr: '18. Comment préférez-vous mesurer l’impact de votre travail ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'تطوير حلول علمية وهندسية وصحية تحل مشكلات حقيقية', AppLang.en: 'Advancing scientific, health, or engineering solutions', AppLang.es: 'Desarrollar soluciones científicas, de salud o ingeniería', AppLang.fr: 'Développer des solutions scientifiques, médicales ou techniques'}},
          {'k': 'organizational', 't': {AppLang.ar: 'بناء مؤسسات مستقرة وعادلة توفر فرصاً وقيمة مستدامة', AppLang.en: 'Building fair, stable organizations creating sustainable value', AppLang.es: 'Construir organizaciones estables y justas con valor sostenible', AppLang.fr: 'Bâtir des organisations stables et justes créant de la valeur'}},
          {'k': 'communicative', 't': {AppLang.ar: 'تمكين الأفراد بالمعرفة واللغة والتصميم الواضح', AppLang.en: 'Empowering individuals through education, language, and clear design', AppLang.es: 'Empoderar mediante educación, lenguaje y diseño claro', AppLang.fr: 'Accompagner par l’éducation, les langues et un design clair'}},
          {'k': 'practical', 't': {AppLang.ar: 'توفير منتجات وحرف وخدمات صيانة وغذاء متقن للناس', AppLang.en: 'Providing well-crafted goods, maintenance, and quality crops', AppLang.es: 'Proveer bienes artesanales, mantenimiento y cultivos de calidad', AppLang.fr: 'Fournir créations artisanales, entretien et récoltes de qualité'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '19. أي عبارة تشبه طريقتك في التخطيط لمستقبلك؟',
          AppLang.en: '19. Which statement resembles how you plan your future?',
          AppLang.es: '19. ¿Qué frase se parece a tu forma de planificar el futuro?',
          AppLang.fr: '19. Quelle phrase ressemble à votre manière de planifier l’avenir ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'أختار مجالاً علمياً أو تقنياً عميقاً أبني فيه خبرة تخصصية', AppLang.en: 'Choose a deep scientific or technical field to master', AppLang.es: 'Elegir un campo científico o técnico profundo para dominar', AppLang.fr: 'Choisir un domaine scientifique ou technique approfondi'}},
          {'k': 'organizational', 't': {AppLang.ar: 'أفهم المال والإدارة والقانون لأكون قادراً على التنظيم والقيادة', AppLang.en: 'Understand finance, management, and law to organize and lead', AppLang.es: 'Comprender finanzas, gestión y derecho para liderar', AppLang.fr: 'Maîtriser finance, gestion et droit pour organiser et diriger'}},
          {'k': 'communicative', 't': {AppLang.ar: 'أستثمر في قدرتي على التواصل والتعليم والتصميم وفهم الإنسان', AppLang.en: 'Invest in communication, teaching, design, and human insight', AppLang.es: 'Invertir en comunicación, docencia, diseño y comprensión humana', AppLang.fr: 'Investir dans la communication, la pédagogie et le design'}},
          {'k': 'practical', 't': {AppLang.ar: 'أتقن مهارة عملية ملموسة تجعلني قادراً على الإنتاج والتنفيذ', AppLang.en: 'Master a tangible hands-on craft to produce and build', AppLang.es: 'Dominar un oficio tangible para producir y construir', AppLang.fr: 'Maîtriser un savoir-faire concret pour produire et bâtir'}},
        ],
      },
      {
        'q': {
          AppLang.ar: '20. ما الخلاصة الأقرب لأسلوب عملك المفضّل؟',
          AppLang.en: '20. Which summary best fits your preferred work style?',
          AppLang.es: '20. ¿Qué resumen encaja mejor con tu estilo de trabajo?',
          AppLang.fr: '20. Quel résumé correspond le mieux à votre style de travail ?',
        },
        'opts': [
          {'k': 'analytical', 't': {AppLang.ar: 'أسلوب تحليلي وبحثي — التقنية، العلوم الصحية، والهندسة', AppLang.en: 'Analytical & Research Style — Tech, Health, Engineering', AppLang.es: 'Estilo Analítico e Investigador — Tecnología, Salud, Ingeniería', AppLang.fr: 'Style Analytique & Recherche — Tech, Santé, Ingénierie'}},
          {'k': 'organizational', 't': {AppLang.ar: 'أسلوب تنظيمي ومؤسسي — الأعمال، المحاسبة، التمويل، والقانون', AppLang.en: 'Organizational & Institutional Style — Business, Finance, Law', AppLang.es: 'Estilo Organizativo e Institucional — Negocios, Finanzas, Derecho', AppLang.fr: 'Style Organisationnel — Gestion, Finance, Comptabilité, Droit'}},
          {'k': 'communicative', 't': {AppLang.ar: 'أسلوب تواصلي وإبداعي — التصميم، اللغات، التربية، والإنسانيات', AppLang.en: 'Communicative & Creative Style — Design, Languages, Education', AppLang.es: 'Estilo Comunicativo y Creativo — Diseño, Idiomas, Educación', AppLang.fr: 'Style Communicatif & Créatif — Design, Langues, Éducation'}},
          {'k': 'practical', 't': {AppLang.ar: 'أسلوب عملي وميداني — الفنون التطبيقية، الحرف، الخياطة، والزراعة', AppLang.en: 'Hands-On & Field Style — Arts, Trades, Tailoring, Farming', AppLang.es: 'Estilo Práctico y de Campo — Artes, Oficios, Costura, Cultivo', AppLang.fr: 'Style Pratique & Terrain — Arts, Métiers, Couture, Agriculture'}},
        ],
      },
    ];

    return raw
        .map(
          (item) => QuizQuestion(
            question: Map<AppLang, String>.from(item['q'] as Map),
            options: (item['opts'] as List)
                .map(
                  (o) => QuizOption(
                    targetKey: o['k'] as String,
                    text: Map<AppLang, String>.from(o['t'] as Map),
                  ),
                )
                .toList(),
          ),
        )
        .toList();
  }

  // ===========================================================================
  // COMMENT MODERATION & PROFANITY / SPAM PROTECTION
  // ===========================================================================
  String _normalizeArabicAndText(String input) {
    var s = input.toLowerCase().trim();
    s = s.replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '');
    s = s
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll('ؤ', 'و')
        .replaceAll('ئ', 'ي');
    s = s.replaceAll(RegExp(r'(.)\1{2,}'), r'$1');
    return s;
  }

  String? _validateComment(String author, String body, AppLang lang) {
    final t = uiText[lang]!;
    final cleanAuthor = author.trim();
    final cleanBody = body.trim();

    if (cleanBody.length < 10) {
      return t['errShort'];
    }
    if (cleanBody.length > 500 || cleanAuthor.length > 80) {
      return t['errLong'];
    }

    final combinedRaw = '$cleanAuthor $cleanBody'.toLowerCase();
    final spamPattern = RegExp(
      r'(http://|https://|www\.|\.com|\.net|\.org|t\.me/|wa\.me/|bit\.ly|@\w+|\+?\d{8,})',
      caseSensitive: false,
    );
    if (spamPattern.hasMatch(combinedRaw)) {
      return t['errSpam'];
    }

    const List<String> blockedTerms = [
      'حمار',
      'كلب',
      'غبي',
      'تافه',
      'احمق',
      'حقير',
      'سافل',
      'منحط',
      'وسخ',
      'لعنه',
      'يلعن',
      'قذر',
      'معتوه',
      'زباله',
      'حيوان',
      'idiot',
      'stupid',
      'moron',
      'dumb',
      'trash',
      'loser',
      'shut up',
      'fuck',
      'shit',
      'bitch',
      'asshole',
      'bastard',
      'idiota',
      'estupido',
      'imbecil',
      'basura',
      'mierda',
      'puta',
      'con',
      'connard',
      'merde',
      'imbecile',
      'salaud',
    ];

    final normalizedCombined = _normalizeArabicAndText('$cleanAuthor $cleanBody');
    final compactNoSpaces = normalizedCombined.replaceAll(RegExp(r'[\s\-_.*]+'), '');

    for (final term in blockedTerms) {
      final normTerm = _normalizeArabicAndText(term);
      if (normalizedCombined.contains(normTerm) || compactNoSpaces.contains(normTerm)) {
        return t['errProfanity'];
      }
    }

    final isDuplicate = comments.any(
      (c) => _normalizeArabicAndText(c.content) == _normalizeArabicAndText(cleanBody),
    );
    if (isDuplicate) {
      return t['errDuplicate'];
    }

    return null;
  }

  void _submitComment() {
    final lang = widget.currentLang;
    final t = uiText[lang]!;
    final author = _commentAuthorController.text.trim().isEmpty
        ? _roleDisplayLabel(selectedCommentRole, lang)
        : _commentAuthorController.text.trim();
    final body = _commentBodyController.text.trim();

    final errorMsg = _validateComment(author, body, lang);
    if (errorMsg != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMsg),
          backgroundColor: const Color(0xFF991B1B),
        ),
      );
      return;
    }

    setState(() {
      comments.insert(
        0,
        CommunityComment(
          id: 'user_${DateTime.now().millisecondsSinceEpoch}',
          role: selectedCommentRole,
          authorName: author,
          topicKey: selectedCommentTopic,
          content: body,
          createdAt: DateTime.now(),
        ),
      );
      _commentBodyController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(t['commentSuccess']!),
        backgroundColor: const Color(0xFF166534),
      ),
    );
  }

  // ===========================================================================
  // HELPER LABELS & DIALOGS
  // ===========================================================================
  String _langLabel(AppLang lang) {
    switch (lang) {
      case AppLang.ar:
        return 'العربية';
      case AppLang.en:
        return 'English';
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

  String _craftTargetLabel(String key, AppLang lang) {
    const Map<String, Map<AppLang, String>> labels = {
      'fine_arts': {
        AppLang.ar: 'الفنون التشكيلية والحرف اليدوية',
        AppLang.en: 'Fine Arts & Applied Crafts',
        AppLang.es: 'Bellas Artes y Artes Aplicadas',
        AppLang.fr: 'Beaux-Arts et Métiers d’Art',
      },
      'trades': {
        AppLang.ar: 'النجارة، التمديدات الكهربائية، السباكة والحرف',
        AppLang.en: 'Carpentry, Electrical, Plumbing & Trades',
        AppLang.es: 'Carpintería, Electricidad, Fontanería y Oficios',
        AppLang.fr: 'Menuiserie, Électricité, Plomberie & Métiers',
      },
      'sewing': {
        AppLang.ar: 'الخياطة، التفصيل والحرف النسيجية',
        AppLang.en: 'Sewing, Tailoring & Textile Craft',
        AppLang.es: 'Costura, Patronaje y Artes Textiles',
        AppLang.fr: 'Couture, Modélisme & Arts Textiles',
      },
      'farming': {
        AppLang.ar: 'الزراعة العملية ورعاية المحاصيل',
        AppLang.en: 'Practical Farming & Crop Care',
        AppLang.es: 'Agricultura Práctica y Cultivo',
        AppLang.fr: 'Agriculture Pratique & Culture',
      },
    };
    return labels[key]?[lang] ?? key;
  }

  String _workStyleTargetLabel(String key, AppLang lang) {
    const Map<String, Map<AppLang, String>> labels = {
      'analytical': {
        AppLang.ar: 'أسلوب تحليلي وبحثي (التقنية، العلوم الصحية، الهندسة)',
        AppLang.en: 'Analytical & Research Style (Tech, Health, Engineering)',
        AppLang.es: 'Estilo Analítico e Investigador (Tecnología, Salud, Ingeniería)',
        AppLang.fr: 'Style Analytique & Recherche (Tech, Santé, Ingénierie)',
      },
      'organizational': {
        AppLang.ar: 'أسلوب تنظيمي ومؤسسي (الأعمال، المحاسبة، التمويل، القانون)',
        AppLang.en: 'Organizational & Institutional Style (Business, Finance, Law)',
        AppLang.es: 'Estilo Organizativo e Institucional (Negocios, Finanzas, Derecho)',
        AppLang.fr: 'Style Organisationnel (Gestion, Finance, Comptabilité, Droit)',
      },
      'communicative': {
        AppLang.ar: 'أسلوب تواصلي وإبداعي (التصميم، اللغات، التربية، الإنسانيات)',
        AppLang.en: 'Communicative & Creative Style (Design, Languages, Education)',
        AppLang.es: 'Estilo Comunicativo y Creativo (Diseño, Idiomas, Educación)',
        AppLang.fr: 'Style Communicatif & Créatif (Design, Langues, Éducation)',
      },
      'practical': {
        AppLang.ar: 'أسلوب عملي وميداني (الفنون التطبيقية، الحرف، الخياطة، الزراعة)',
        AppLang.en: 'Hands-On & Field Style (Arts, Trades, Tailoring, Farming)',
        AppLang.es: 'Estilo Práctico y de Campo (Artes, Oficios, Costura, Cultivo)',
        AppLang.fr: 'Style Pratique & Terrain (Arts, Métiers, Couture, Agriculture)',
      },
    };
    return labels[key]?[lang] ?? key;
  }

  String _roleDisplayLabel(CommentRole role, AppLang lang) {
    final t = uiText[lang]!;
    switch (role) {
      case CommentRole.student:
        return t['roleStudent']!;
      case CommentRole.parent:
        return t['roleParent']!;
      case CommentRole.university:
        return t['roleUniversity']!;
    }
  }

  String _topicDisplayLabel(String key, AppLang lang) {
    if (key == 'general') {
      switch (lang) {
        case AppLang.ar:
          return 'عام — التوجيه الأكاديمي والمهني';
        case AppLang.en:
          return 'General — Academic & Career Guidance';
        case AppLang.es:
          return 'General — Orientación Académica y Profesional';
        case AppLang.fr:
          return 'Général — Orientation Académique et Professionnelle';
      }
    }
    return _categoryLabel(key, lang);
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

  void _openAssessmentModal(BuildContext context, QuizType quizType, AppLang lang) {
    final t = uiText[lang]!;
    final isRtl = lang == AppLang.ar;

    final String quizTitle;
    final List<QuizQuestion> questions;
    switch (quizType) {
      case QuizType.academic:
        quizTitle = t['quiz1Title']!;
        questions = _buildAcademicQuiz();
        break;
      case QuizType.crafts:
        quizTitle = t['quiz2Title']!;
        questions = _buildCraftsQuiz();
        break;
      case QuizType.workStyle:
        quizTitle = t['quiz3Title']!;
        questions = _buildWorkStyleQuiz();
        break;
    }

    int stepIndex = 0;
    final List<String?> selectedAnswers = List<String?>.filled(questions.length, null);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final bool isFinished = stepIndex >= questions.length;

            final Map<String, int> tally = {};
            for (final ans in selectedAnswers) {
              if (ans != null) {
                tally[ans] = (tally[ans] ?? 0) + 1;
              }
            }

            final sortedEntries = tally.entries.toList()
              ..sort((a, b) => b.value.compareTo(a.value));

            final String topKey = sortedEntries.isNotEmpty
                ? sortedEntries.first.key
                : (quizType == QuizType.academic
                    ? 'tech'
                    : (quizType == QuizType.crafts ? 'fine_arts' : 'analytical'));

            String resultTitleText;
            String filterCategoryKey = 'all';
            List<CareerTrack> matchedTracks = [];

            if (quizType == QuizType.academic) {
              resultTitleText = _categoryLabel(topKey, lang);
              filterCategoryKey = topKey;
              matchedTracks = tracks
                  .where((item) => item.categoryKey == topKey)
                  .toList();
            } else if (quizType == QuizType.crafts) {
              resultTitleText = _craftTargetLabel(topKey, lang);
              filterCategoryKey = 'crafts_agri';
              matchedTracks = tracks
                  .where((item) => item.categoryKey == 'crafts_agri')
                  .toList();
            } else {
              resultTitleText = _workStyleTargetLabel(topKey, lang);
              if (topKey == 'analytical') {
                filterCategoryKey = 'tech';
                matchedTracks = tracks
                    .where((item) =>
                        item.categoryKey == 'tech' ||
                        item.categoryKey == 'health' ||
                        item.categoryKey == 'engineering')
                    .take(4)
                    .toList();
              } else if (topKey == 'organizational') {
                filterCategoryKey = 'business';
                matchedTracks = tracks
                    .where((item) =>
                        item.categoryKey == 'business' ||
                        item.categoryKey == 'law_policy')
                    .take(4)
                    .toList();
              } else if (topKey == 'communicative') {
                filterCategoryKey = 'humanities';
                matchedTracks = tracks
                    .where((item) =>
                        item.categoryKey == 'design' ||
                        item.categoryKey == 'humanities')
                    .take(4)
                    .toList();
              } else {
                filterCategoryKey = 'crafts_agri';
                matchedTracks = tracks
                    .where((item) => item.categoryKey == 'crafts_agri')
                    .toList();
              }
            }

            String labelForKey(String k) {
              if (quizType == QuizType.academic) return _categoryLabel(k, lang);
              if (quizType == QuizType.crafts) return _craftTargetLabel(k, lang);
              return _workStyleTargetLabel(k, lang);
            }

            return Directionality(
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              child: AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                title: Row(
                  children: [
                    const Icon(Icons.assignment_turned_in_outlined, color: navyPrimary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        quizTitle,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: navyPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                content: SingleChildScrollView(
                  child: SizedBox(
                    width: 540,
                    child: !isFinished
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${t['questionOf']!} ${stepIndex + 1} ${t['ofWord']!} ${questions.length}',
                                    style: const TextStyle(
                                      color: navyPrimary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13.5,
                                    ),
                                  ),
                                  Text(
                                    '${(((stepIndex + 1) / questions.length) * 100).round()}%',
                                    style: TextStyle(
                                      color: Colors.blueGrey.shade600,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              LinearProgressIndicator(
                                value: (stepIndex + 1) / questions.length,
                                backgroundColor: const Color(0xFFE2E8F0),
                                color: navyPrimary,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                questions[stepIndex].question[lang]!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 12),
                              ...questions[stepIndex].options.map(
                                    (opt) => Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: SizedBox(
                                        width: double.infinity,
                                        child: OutlinedButton(
                                          onPressed: () {
                                            setDialogState(() {
                                              selectedAnswers[stepIndex] = opt.targetKey;
                                              stepIndex++;
                                            });
                                          },
                                          style: OutlinedButton.styleFrom(
                                            alignment: AlignmentDirectional.centerStart,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                              vertical: 12,
                                            ),
                                            side: BorderSide(
                                              color: selectedAnswers[stepIndex] == opt.targetKey
                                                  ? navyPrimary
                                                  : Colors.blueGrey.shade200,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                          ),
                                          child: Text(
                                            opt.text[lang]!,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Color(0xFF1E293B),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFFBEB),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: const Color(0xFFFDE68A)),
                                ),
                                child: Text(
                                  t['resultDisclaimerShort']!,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    color: Color(0xFF92400E),
                                    height: 1.4,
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
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13.5,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: surfaceTint,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: const Color(0xFFCBD5E1)),
                                ),
                                child: Text(
                                  resultTitleText,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: navyPrimary,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFFBEB),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: const Color(0xFFF59E0B)),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(
                                      Icons.warning_amber_rounded,
                                      color: Color(0xFFB45309),
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        t['resultDisclaimerShort']!,
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: Color(0xFF78350F),
                                          height: 1.45,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                t['scoreBreakdown']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13.5,
                                  color: navyPrimary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              ...sortedEntries.map(
                                (entry) => Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          labelForKey(entry.key),
                                          style: const TextStyle(fontSize: 13),
                                        ),
                                      ),
                                      Text(
                                        '${entry.value} / ${questions.length}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                          color: navyPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const Divider(height: 22),
                              ...matchedTracks.map(
                                (item) => ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: CircleAvatar(
                                    backgroundColor: const Color(0xFFE2E8F0),
                                    child: Icon(item.icon, color: navyPrimary),
                                  ),
                                  title: Text(
                                    item.title[lang]!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  subtitle: Text(
                                    item.trackType[lang]!,
                                    style: const TextStyle(fontSize: 12),
                                  ),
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
                              for (int i = 0; i < selectedAnswers.length; i++) {
                                selectedAnswers[i] = null;
                              }
                            });
                          },
                          child: Text(t['retakeQuiz']!),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: navyPrimary,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            setState(() {
                              selectedCategoryKey = filterCategoryKey;
                              trackKindFilter = 'all';
                              activeNavIndex = 0;
                            });
                            Navigator.of(dialogContext).pop();
                          },
                          child: Text(t['applyFilter']!),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          child: Text(t['closeBtn']!),
                        ),
                      ]
                    : [
                        if (stepIndex > 0)
                          TextButton(
                            onPressed: () {
                              setDialogState(() {
                                stepIndex--;
                              });
                            },
                            child: Text(t['prevQuestion']!),
                          ),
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          title: Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFE2E8F0),
                child: Icon(track.icon, color: navyPrimary),
              ),
              const SizedBox(width: 12),
