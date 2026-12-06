import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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

  // التخصصات والورش (جاهزة للإضافة من تسجيلكِ المباشر)
  String query = '';
  String selectedGroup = 'ALL';
  String? expandedTrackTitle;

  // المكتبة
  String selectedShelf = 'ALL';

  // المستلزمات الدراسية عبر مواقع الشركات (نظام العمولة)
  String selectedStage = 'ALL';
  String selectedSupplyCat = 'ALL';

  // التعليقات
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
      'brandTitle': 'CareerMap',
      'brandTag': 'مساري واضح',
      'editionLine': 'النسخة الإرشادية للطلبة والمدارس والجامعات',
      'heroHook': 'اكتشف ذاتك واختر مسارك بثقة — خطوتك الأولى نحو تخصصك ومستقبلك',
      'heroSub':
          'منصة إرشادية تجمع بين فهم الشخصية، عادات الدراسة، التخصصات الجامعية والورش الصيفية، والاختبارات، ودليل المستلزمات الدراسية.',
      'heroImage':
          'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=1200&q=80',
      'introTitle': 'بناء شخصية الطالب',
      'introBody':
          'يجمع بناء شخصية الطالب بين السمات الداخلية — كالثقة بالنفس والعادات العاطفية — وبين التجارب الاجتماعية اليومية، والدعم الصفي، وبناء المهارات بوعي. وبينما يمنح الطبع الفطري للطلاب نقطة انطلاق أساسية، يُظهر علم النفس أن العادات وطريقة التفكير والبيئة المحيطة تشكّل بقوة كيفية نموهم وتطورهم بمرور الوقت.',
      'introSource':
          'المصدر: International Journal of Education and Social Science Research (IJESSR), ISSN 2581-5148, Vol. 9, Issue 2, March–April 2026, pp. 24–42. Joy S. GODWYNS-AGBUDE (2026): "THE BIG FIVE PERSONALITY TRAITS AND STUDY HABITS: A COMPARATIVE ANALYSIS OF SOME SELECTED STUDENTS", Article No. 1204, Sub Id 1855.',
      'habitsTitle': 'عادات الطلاب والطالبات في الدراسة اليومية والسمات الشخصية الخمس الكبرى',
      'habitsBody':
          'تُظهر الدراسات حول عادات الدراسة الذاتية اليومية لدى الطلاب والطالبات أن تحديد أهداف واضحة للدرجات يعزز الالتزام والتحصيل (حيث حدّد 48% من الذكور و46% من الإناث في دراسة شملت 750 طالباً وطالبة أهدافاً لدرجاتهم، وذكر 33% من الذكور و29% من الإناث أنهم يدرسون يومياً وفق جداول قراءة شخصية ويستشيرون معلميهم عند عدم فهم المفاهيم)، مع الحاجة إلى تعزيز الاستفادة من المكتبة وتخصيص وقت بعد المدرسة ومجموعات الدراسة الجماعية. كما يربط نموذج السمات الشخصية الخمس الكبرى (الانفتاح على الخبرة، الضمير/اليقظة، الانبساط، الوفاق، والعصابية) بين الفروق الشخصية وعادات الدراسة والتنظيم الذاتي والتحفيز.',
      'habitsSource':
          'المراجع المذكورة: Credé & Kuncel (2008), Perspectives on Psychological Science, 3, 425–453؛ Chata, Kangumu, & Abah (2023), Creative Education, Vol. 14 No. 5؛ IJESSR (p. 25).',
      'disclaimer':
          'تنويه: النتائج استرشادية لمساعدة الطالب وليست مضمونة أو صحيحة بنسبة 100% بسبب احتمال سوء فهم الأسئلة أو عدم دقة الإجابات.',
      'partnerBannerTitle': 'شراكات ومستلزمات الدراسة عبر مواقع الشركات (عمولة)',
      'partnerBannerSub':
          'روابط مباشرة لمواقع الشركات المزوّدة للقرطاسية والدفاتر والحقائب من الابتدائية حتى الجامعة مع عمولة على عمليات البيع.',
      'openSuppliesTab': 'استعراض روابط الشركات',
      'testsBoxTitle': 'مركز الاختبارات والمقاييس الموحد (جميع الاختبارات في مكان واحد)',
      'testsBoxSub':
          'اختر الاختبار أو المرجع المناسب وانسخ الرابط لفتحه فوراً في نافذة جديدة (تظهر النتائج الفورية على المنصة الخارجية وغالباً باللغة الإنجليزية مع إمكانية استخدام ترجمة المتصفح):',
      'copyLink': 'نسخ الرابط',
      'copiedMsg': 'تم نسخ الرابط إلى الحافظة؛ الصقيه في شريط العنوان لفتح الموقع.',
      'tab0': 'التخصصات والورش الصيفية',
      'tab1': 'مستلزمات الدراسة (شركات وعمولة)',
      'tab2': 'المكتبة',
      'tab3': 'التعليقات والمصادر',
      'search': 'ابحث عن تخصص أو ورشة صيفية أو مهارة...',
      'grpAll': 'الكل',
      'grpUni': 'تخصصات جامعية',
      'grpWorkshop': 'ورش صيفية ومهارية',
      'details': 'التفاصيل',
      'hideDetails': 'إخفاء التفاصيل',
      'about': 'نبذة عن المجال / الورشة:',
      'skills': 'أبرز المهارات المكتسبة:',
      'steps': 'كيف تساعد هذه الخطوة في اختيار التخصص المناسب؟',
      'shopTitle': 'دليل القرطاسية والدفاتر والحقائب عبر مواقع الشركات',
      'shopSub':
          'يتم توجيه الطالب إلى مواقع الشركات والجهات المزوّدة للقرطاسية والدفاتر والحقائب من الابتدائية حتى الجامعة، ويحقق الموقع عمولة على عمليات الشراء التي تتم عبر الروابط المعتمدة.',
      'partnerLabel': 'الجهة / الشركة المزوّدة',
      'copyPartnerLink': 'نسخ رابط الشركة',
      'stageAll': 'كل المراحل',
      'stageElem': 'الابتدائية',
      'stageSec': 'المتوسطة والثانوية',
      'stageUni': 'الجامعية',
      'catAll': 'كل الفئات',
      'catNotebook': 'دفاتر',
      'catStationery': 'قرطاسية',
      'catBag': 'حقائب',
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
      'refs':
          'المصادر: يستند التنظيم الاسترشادي إلى نموذج هولاند (RIASEC)، والسمات الشخصية الخمس الكبرى (Big Five / OCEAN)، ومفاهيم O*NET، ومعايير NCDA، وأبعاد الشخصية (مثل MBTI) والقيم المهنية.',
    },
    'EN': {
      'brandTitle': 'CareerMap',
      'brandTag': 'Clear Pathway',
      'editionLine': 'Guidance Edition for Students, Schools & Universities',
      'heroHook': 'Discover Yourself & Choose Your Path with Confidence — Your First Step Toward Your Future',
      'heroSub':
          'A guidance hub bringing together personality insights, study habits, university majors and summer workshops, assessments, and partner school supply links.',
      'heroImage':
          'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=1200&q=80',
      'introTitle': 'Building a Student\'s Personality',
      'introBody':
          'Building a student\'s personality combines inner traits—like self-belief and emotional habits—with everyday social experiences, classroom support, and conscious skill-building. While temperament gives students a starting baseline, psychology shows that habits, mindset, and environment strongly shape how they grow over time.',
      'introSource':
          'Source: International Journal of Education and Social Science Research (IJESSR), ISSN 2581-5148, Vol. 9, Issue 2, March–April 2026, pp. 24–42. Joy S. GODWYNS-AGBUDE (2026).',
      'habitsTitle': 'Daily Study Habits of Male & Female Students and the Big Five',
      'habitsBody':
          'Research on daily self-study habits among students shows that setting clear grade targets strengthens commitment and achievement (48% of male and 46% of female learners in a 750-learner survey set mark/grade targets, and 33% of male and 29% of female learners studied daily using personal reading timetables and consulted teachers when concepts were unclear). The Big Five model links personality differences to study habits, motivation, and self-regulation.',
      'habitsSource':
          'Cited works: Credé & Kuncel (2008); Chata, Kangumu, & Abah (2023); IJESSR (p. 25).',
      'disclaimer':
          'Disclaimer: Results are for guidance only and not 100% guaranteed due to possible misunderstanding of questions or imprecise answers.',
      'partnerBannerTitle': 'Partner School Supplies via Company Sites (Commission)',
      'partnerBannerSub':
          'Direct links to partner company websites for stationery, notebooks, and bags from elementary to university with commission on qualifying sales.',
      'openSuppliesTab': 'Browse Partner Links',
      'testsBoxTitle': 'Unified Assessments & Personality Hub (All Tests in One Place)',
      'testsBoxSub':
          'Copy any link below to open it in a new tab with instant external results (mostly in English; browser translation is available):',
      'copyLink': 'Copy Link',
      'copiedMsg': 'Link copied to clipboard; paste it in your browser address bar.',
      'tab0': 'Majors & Summer Workshops',
      'tab1': 'School Supplies (Partner Links)',
      'tab2': 'Library',
      'tab3': 'Community & Sources',
      'search': 'Search a major, summer workshop, or skill...',
      'grpAll': 'All',
      'grpUni': 'University Majors',
      'grpWorkshop': 'Summer Workshops',
      'details': 'Details',
      'hideDetails': 'Hide Details',
      'about': 'About the Field / Workshop:',
      'skills': 'Key Skills Gained:',
      'steps': 'How This Helps Choose the Right Major:',
      'shopTitle': 'Stationery, Notebooks & Bags via Partner Companies',
      'shopSub':
          'Students are directed to partner company websites for stationery, notebooks, and bags from elementary school to university, with a commission earned on qualifying purchases.',
      'partnerLabel': 'Partner / Company',
      'copyPartnerLink': 'Copy Partner Link',
      'stageAll': 'All Stages',
      'stageElem': 'Elementary',
      'stageSec': 'Middle & High School',
      'stageUni': 'University',
      'catAll': 'All Categories',
      'catNotebook': 'Notebooks',
      'catStationery': 'Stationery',
      'catBag': 'Bags',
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
      'refs':
          'Sources: Guidance draws on Holland (RIASEC), Big Five Personality Traits (OCEAN), O*NET concepts, NCDA standards, personality dimensions (such as MBTI), and work values.',
    },
    'FR': {
      'brandTitle': 'CareerMap',
      'brandTag': 'Parcours Clair',
      'editionLine': 'Édition d’Orientation pour Élèves, Écoles et Universités',
      'heroHook': 'Découvrez-vous et choisissez votre voie avec confiance — Votre premier pas vers l’avenir',
      'heroSub':
          'Un espace d’orientation réunissant personnalité, habitudes d’étude, filières et ateliers d’été, tests et liens partenaires pour les fournitures.',
      'heroImage':
          'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=1200&q=80',
      'introTitle': 'Construire la personnalité de l’étudiant',
      'introBody':
          'La construction de la personnalité d’un étudiant associe des traits intérieurs — comme la confiance en soi et les habitudes émotionnelles — aux expériences sociales quotidiennes, au soutien en classe et au développement conscient des compétences.',
      'introSource':
          'Source : International Journal of Education and Social Science Research (IJESSR), Vol. 9, Issue 2, 2026.',
      'habitsTitle': 'Habitudes d’étude quotidiennes des élèves et modèle des Big Five',
      'habitsBody':
          'Les études sur les habitudes d’étude autonome montrent que fixer des objectifs de notes renforce l’engagement et la réussite, tandis que le modèle des Big Five relie les différences de personnalité aux habitudes d’étude et à l’autorégulation.',
      'habitsSource':
          'Références citées : Credé & Kuncel (2008) ; Chata, Kangumu & Abah (2023) ; IJESSR (p. 25).',
      'disclaimer':
          'Avertissement : Les résultats sont indicatifs et non garantis à 100 % en raison d’une mauvaise compréhension des questions ou de réponses imprécises.',
      'partnerBannerTitle': 'Fournitures Scolaires via Sites Partenaires (Commission)',
      'partnerBannerSub':
          'Liens directs vers les sites partenaires pour cahiers, papeterie et sacs du primaire à l’université avec commission sur les ventes éligibles.',
      'openSuppliesTab': 'Voir les liens partenaires',
      'testsBoxTitle': 'Espace unifié des tests et modèles de personnalité',
      'testsBoxSub':
          'Copiez un lien ci-dessous pour l’ouvrir dans un nouvel onglet avec résultat immédiat (souvent en anglais ; la traduction du navigateur peut aider) :',
      'copyLink': 'Copier le lien',
      'copiedMsg': 'Lien copié dans le presse-papiers ; collez-le dans la barre d’adresse.',
      'tab0': 'Filières & Ateliers d’Été',
      'tab1': 'Fournitures (Liens Partenaires)',
      'tab2': 'Bibliothèque',
      'tab3': 'Communauté & Sources',
      'search': 'Rechercher une filière, un atelier d’été ou une compétence...',
      'grpAll': 'Tous',
      'grpUni': 'Filières Universitaires',
      'grpWorkshop': 'Ateliers d’Été',
      'details': 'Détails',
      'hideDetails': 'Masquer les détails',
      'about': 'À propos du domaine / de l’atelier :',
      'skills': 'Compétences clés acquises :',
      'steps': 'Comment cela aide à choisir la bonne filière :',
      'shopTitle': 'Papeterie, Cahiers & Sacs via Entreprises Partenaires',
      'shopSub':
          'Les élèves sont orientés vers les sites des entreprises partenaires pour les fournitures du primaire à l’université, avec une commission sur les achats éligibles.',
      'partnerLabel': 'Entreprise / Partenaire',
      'copyPartnerLink': 'Copier le lien partenaire',
      'stageAll': 'Tous niveaux',
      'stageElem': 'Primaire',
      'stageSec': 'Collège & Lycée',
      'stageUni': 'Université',
      'catAll': 'Toutes catégories',
      'catNotebook': 'Cahiers',
      'catStationery': 'Papeterie',
      'catBag': 'Sacs',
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
      'refs':
          'Sources : Cadres généraux incluant Holland (RIASEC), Big Five (OCEAN), O*NET, NCDA, dimensions de personnalité (type MBTI) et valeurs professionnelles.',
    },
  };

  static const List allTestsAndLinks = [
    {
      'num': '1',
      'title_AR': 'السمات الشخصية الخمس الكبرى: نموذج العوامل الخمسة للشخصية (Simply Psychology)',
      'title_EN': 'Big Five Personality Traits: The 5-Factor Model of Personality (Simply Psychology)',
      'title_FR': 'Les cinq grands traits de personnalité : modèle OCEAN (Simply Psychology)',
      'desc_AR':
          'سمات الشخصية الخمس الكبرى، والمعروفة أيضًا باسم OCEAN أو CANOE، هي نموذج نفسي يصف خمسة أبعاد واسعة للشخصية: الانفتاح، والضمير، والانبساط، والوفاق، والعصابية.',
      'desc_EN':
          'The Big Five personality traits, also known as OCEAN or CANOE, is a psychological model describing five broad dimensions: Openness, Conscientiousness, Extraversion, Agreeableness, and Neuroticism.',
      'desc_FR':
          'Les cinq grands traits (OCEAN ou CANOE) décrivent cinq dimensions larges : Ouverture, Conscienciosité, Extraversion, Agréabilité et Névrosisme.',
      'url': 'https://www.simplypsychology.org/big-five-personality.html',
    },
    {
      'num': '2',
      'title_AR': 'اختبار هولاند للميول المهنية والأكاديمية (Holland Code Career Quiz — Truity)',
      'title_EN': 'Holland Code Career Quiz (Truity)',
      'title_FR': 'Test du code de Holland (Holland Code Career Quiz — Truity)',
      'desc_AR':
          'يساعد الطالب على معرفة ميوله المهنية والأكاديمية وفق نموذج هولاند (RIASEC) وظهور النتيجة الفورية على موقع Truity.',
      'desc_EN':
          'Helps students discover career and academic interests via the Holland (RIASEC) model with instant results on Truity.',
      'desc_FR':
          'Aide à découvrir les intérêts selon le modèle de Holland (RIASEC) avec résultat immédiat sur Truity.',
      'url': 'https://www.truity.com/test/holland-code-career-test',
    },
    {
      'num': '3',
      'title_AR': 'اختبار الشخصية المجاني (Free Personality Test — MBTI / Truity)',
      'title_EN': 'Free Personality Test (MBTI / Truity)',
      'title_FR': 'Test de personnalité gratuit (MBTI / Truity)',
      'desc_AR':
          'يساعد الطالب على استكشاف نمط شخصيته (MBTI) وكيف يتواصل ويتخذ قراراته وتظهر النتيجة فوراً على موقع Truity.',
      'desc_EN':
          'Helps students explore their personality type (MBTI), communication, and decisions with instant results on Truity.',
      'desc_FR':
          'Aide à explorer son type de personnalité (MBTI) et sa prise de décision avec résultat immédiat sur Truity.',
      'url': 'https://www.truity.com/test/type-finder-personality-test-new',
    },
  ];

  // قائمة التخصصات الجامعية والورش الصيفية:
  // أرسلي أي تخصص جديد أو ورشة صيفية تسجلينها لإضافتها هنا.
  static const List tracks = [
    {
      'group': 'UNI',
      'image':
          'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=900&q=80',
      'title_AR': 'التخصصات الجامعية (قيد التحديث من مواقع الجامعات)',
      'title_EN': 'University Majors (Updating from University Sites)',
      'title_FR': 'Filières Universitaires (En cours de mise à jour)',
      'desc_AR':
          'سيتم إدراج التخصصات الجامعية التي تسجلينها وتُرسلينها مباشرةً هنا لتكون محدثة ومطابقة لبرامج الجامعات.',
      'desc_EN':
          'University majors you record and send will be added directly here to match current university offerings.',
      'desc_FR':
          'Les filières universitaires que vous enregistrerez seront ajoutées ici selon l’offre actuelle.',
      'skills_AR': 'تُحدَّد حسب كل تخصص جامعي مُضاف.',
      'skills_EN': 'Specified per added university major.',
      'skills_FR': 'Précisées pour chaque filière ajoutée.',
      'steps_AR':
          'مقارنة المواد الدراسية ومتطلبات التخصص مع ميولك ونقاط قوتك.',
      'steps_EN':
          'Compare coursework and major requirements with your interests and strengths.',
      'steps_FR':
          'Comparer les matières et exigences avec vos centres d’intérêt et points forts.',
    },
    {
      'group': 'WORKSHOP',
      'image':
          'https://images.unsplash.com/photo-1581092921461-eab62e97a780?auto=format&fit=crop&w=900&q=80',
      'title_AR': 'الورش الصيفية لطلبة المدارس (قيد الإضافة)',
      'title_EN': 'Summer Workshops for School Students (To Be Added)',
      'title_FR': 'Ateliers d’Été pour Élèves (À ajouter)',
      'desc_AR':
          'سيتم إدراج أسماء الورش الصيفية ومهاراتها هنا لتمنح طلبة المدارس تجربة عملية قبل اختيار التخصص.',
      'desc_EN':
          'Summer workshop titles and skills will be listed here to give school students hands-on exploration.',
      'desc_FR':
          'Les titres et compétences des ateliers d’été seront ajoutés ici pour une découverte pratique.',
      'skills_AR': 'خبرة عملية ومهارية مباشرة في المهن والأنشطة.',
      'skills_EN': 'Direct practical and occupational experience.',
      'skills_FR': 'Expérience pratique et professionnelle directe.',
      'steps_AR':
          'تجربة الورشة عملياً لمعرفة مدى توافق طبيعة العمل مع اهتمامات الطالب.',
      'steps_EN':
          'Try the workshop in practice to see how well the work fits the student’s interests.',
      'steps_FR':
          'Tester l’atelier afin d’évaluer l’adéquation avec les intérêts de l’élève.',
    },
  ];

  // فئات المستلزمات الدراسية عبر مواقع الشركات (نظام العمولة)
  static const List schoolSupplies = [
    {
      'id': 'bag_elem',
      'stage': 'ELEM',
      'cat': 'BAG',
      'partner': 'متجر شريك — الحقائب المدرسية (رابط عمولة)',
      'url': 'https://www.amazon.com/s?k=kids+school+backpack',
      'image':
          'https://images.unsplash.com/photo-1588072432836-e10032774350?auto=format&fit=crop&w=900&q=80',
      'title_AR': 'حقائب مدرسية للمرحلة الابتدائية',
      'title_EN': 'School Bags for Elementary Stage',
      'title_FR': 'Sacs d’école pour le primaire',
      'desc_AR': 'توجيه إلى موقع الشركة المزوّدة لاختيار الحقائب المناسبة لطلاب المرحلة الابتدائية.',
      'desc_EN': 'Directs to the partner company site to browse elementary school bags.',
      'desc_FR': 'Oriente vers le site partenaire pour choisir des sacs adaptés au primaire.',
    },
    {
      'id': 'nb_elem',
      'stage': 'ELEM',
      'cat': 'NOTEBOOK',
      'partner': 'متجر شريك — الدفاتر المدرسية (رابط عمولة)',
      'url': 'https://www.amazon.com/s?k=composition+notebooks',
      'image':
          'https://images.unsplash.com/photo-1517842645767-c639042777db?auto=format&fit=crop&w=900&q=80',
      'title_AR': 'دفاتر مدرسية للمرحلة الابتدائية',
      'title_EN': 'Notebooks for Elementary Stage',
      'title_FR': 'Cahiers pour le primaire',
      'desc_AR': 'توجيه إلى موقع الشركة المزوّدة للدفاتر الدراسية اليومية للابتدائية.',
      'desc_EN': 'Directs to the partner company site for daily elementary notebooks.',
      'desc_FR': 'Oriente vers le site partenaire pour les cahiers du primaire.',
    },
    {
      'id': 'stat_elem',
      'stage': 'ELEM',
      'cat': 'STATIONERY',
      'partner': 'متجر شريك — القرطاسية (رابط عمولة)',
      'url': 'https://www.amazon.com/s?k=kids+school+supplies+kit',
      'image':
          'https://images.unsplash.com/photo-1513542789411-b6a5d4f31634?auto=format&fit=crop&w=900&q=80',
      'title_AR': 'قرطاسية وأدوات مدرسية للمرحلة الابتدائية',
      'title_EN': 'Stationery & Supplies for Elementary Stage',
      'title_FR': 'Papeterie et fournitures pour le primaire',
      'desc_AR': 'توجيه إلى موقع الشركة المزوّدة للأقلام والألوان والأدوات المدرسية الأساسية.',
      'desc_EN': 'Directs to the partner company site for basic school stationery and colors.',
      'desc_FR': 'Oriente vers le site partenaire pour les fournitures et couleurs.',
    },
    {
      'id': 'bag_sec',
      'stage': 'SEC',
      'cat': 'BAG',
      'partner': 'متجر شريك — الحقائب (رابط عمولة)',
      'url': 'https://www.amazon.com/s?k=student+backpack',
      'image':
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=80',
      'title_AR': 'حقائب للمرحلة المتوسطة والثانوية',
      'title_EN': 'Bags for Middle & High School',
      'title_FR': 'Sacs pour collège et lycée',
      'desc_AR': 'توجيه إلى موقع الشركة المزوّدة لحقائب الطلاب في المرحلتين المتوسطة والثانوية.',
      'desc_EN': 'Directs to the partner company site for middle and high school backpacks.',
      'desc_FR': 'Oriente vers le site partenaire pour les sacs collège et lycée.',
    },
    {
      'id': 'nb_sec',
      'stage': 'SEC',
      'cat': 'NOTEBOOK',
      'partner': 'متجر شريك — الدفاتر (رابط عمولة)',
      'url': 'https://www.amazon.com/s?k=spiral+notebooks',
      'image':
          'https://images.unsplash.com/photo-1531346878377-a5be20888e57?auto=format&fit=crop&w=900&q=80',
      'title_AR': 'دفاتر للمرحلة المتوسطة والثانوية',
      'title_EN': 'Notebooks for Middle & High School',
      'title_FR': 'Cahiers pour collège et lycée',
      'desc_AR': 'توجيه إلى موقع الشركة المزوّدة للدفاتر الدراسية وتدوين الملاحظات.',
      'desc_EN': 'Directs to the partner company site for study and note notebooks.',
      'desc_FR': 'Oriente vers le site partenaire pour les cahiers de prise de notes.',
    },
    {
      'id': 'stat_sec',
      'stage': 'SEC',
      'cat': 'STATIONERY',
      'partner': 'متجر شريك — القرطاسية (رابط عمولة)',
      'url': 'https://www.amazon.com/s?k=study+planner+and+highlighters',
      'image':
          'https://images.unsplash.com/photo-1455390582262-044cdead277a?auto=format&fit=crop&w=900&q=80',
      'title_AR': 'قرطاسية ومنظمات دراسة للمتوسطة والثانوية',
      'title_EN': 'Stationery & Study Organizers for Middle & High School',
      'title_FR': 'Papeterie et organiseurs pour collège et lycée',
      'desc_AR': 'توجيه إلى موقع الشركة المزوّدة لأدوات التحديد والتنظيم والمذاكرة.',
      'desc_EN': 'Directs to the partner company site for highlighters and study organizers.',
      'desc_FR': 'Oriente vers le site partenaire pour surligneurs et organiseurs.',
    },
    {
      'id': 'bag_uni',
      'stage': 'UNI',
      'cat': 'BAG',
      'partner': 'متجر شريك — الحقائب الجامعية (رابط عمولة)',
      'url': 'https://www.amazon.com/s?k=laptop+backpack+for+college',
      'image':
          'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=900&q=80',
      'title_AR': 'حقائب للمرحلة الجامعية',
      'title_EN': 'Bags for University Stage',
      'title_FR': 'Sacs pour l’université',
      'desc_AR': 'توجيه إلى موقع الشركة المزوّدة لحقائب الجامعة واللابتوب والملفات.',
      'desc_EN': 'Directs to the partner company site for college and laptop bags.',
      'desc_FR': 'Oriente vers le site partenaire pour sacs universitaires et ordinateur.',
    },
    {
      'id': 'nb_uni',
      'stage': 'UNI',
      'cat': 'NOTEBOOK',
      'partner': 'متجر شريك — الدفاتر الجامعية (رابط عمولة)',
      'url': 'https://www.amazon.com/s?k=college+lecture+notebook',
      'image':
          'https://images.unsplash.com/photo-1506784983877-45594efa4cbe?auto=format&fit=crop&w=900&q=80',
      'title_AR': 'دفاتر ومخططات للمرحلة الجامعية',
      'title_EN': 'Notebooks & Planners for University Stage',
      'title_FR': 'Cahiers et agendas pour l’université',
      'desc_AR': 'توجيه إلى موقع الشركة المزوّدة لدفاتر المحاضرات والتخطيط الفصلي.',
      'desc_EN': 'Directs to the partner company site for lecture notebooks and planners.',
      'desc_FR': 'Oriente vers le site partenaire pour cahiers de cours et agendas.',
    },
    {
      'id': 'stat_uni',
      'stage': 'UNI',
      'cat': 'STATIONERY',
      'partner': 'متجر شريك — القرطاسية الجامعية (رابط عمولة)',
      'url': 'https://www.amazon.com/s?k=office+and+study+stationery+set',
      'image':
          'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?auto=format&fit=crop&w=900&q=80',
      'title_AR': 'قرطاسية وأدوات تنظيم للمرحلة الجامعية',
      'title_EN': 'Stationery & Organization Tools for University Stage',
      'title_FR': 'Papeterie et organisation pour l’université',
      'desc_AR': 'توجيه إلى موقع الشركة المزوّدة لأدوات ترتيب المراجع والملفات الجامعية.',
      'desc_EN': 'Directs to the partner company site for university study and filing tools.',
      'desc_FR': 'Oriente vers le site partenaire pour le classement et l’étude.',
    },
  ];

  static const List books = [
    {
      'shelf': 'DEV',
      'image':
          'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?auto=format&fit=crop&w=900&q=80',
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
      'image':
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?auto=format&fit=crop&w=900&q=80',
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
      'image':
          'https://images.unsplash.com/photo-1554224154-26032ffc0d07?auto=format&fit=crop&w=900&q=80',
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
      'image':
          'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?auto=format&fit=crop&w=900&q=80',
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
      'image':
          'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?auto=format&fit=crop&w=900&q=80',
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
      'image':
          'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=900&q=80',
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
    if (code == 'WORKSHOP') return _t('grpWorkshop');
    return _t('grpAll');
  }

  String _stageLabel(String code) {
    if (code == 'ELEM') return _t('stageElem');
    if (code == 'SEC') return _t('stageSec');
    if (code == 'UNI') return _t('stageUni');
    return _t('stageAll');
  }

  String _supplyCatLabel(String code) {
    if (code == 'NOTEBOOK') return _t('catNotebook');
    if (code == 'STATIONERY') return _t('catStationery');
    if (code == 'BAG') return _t('catBag');
    return _t('catAll');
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

  Future<void> _copyLink(BuildContext context, String rawUrl) async {
    await Clipboard.setData(ClipboardData(text: rawUrl));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_t('copiedMsg'))),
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

  Widget _buildBrandLogo({double size = 42}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF334155)),
      ),
      alignment: Alignment.center,
      child: Text(
        'CM',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.8,
          fontSize: size * 0.35,
        ),
      ),
    );
  }

  Widget _buildEditorialMasthead() {
    const order = ['AR', 'EN', 'FR'];
    final nextCode = order[(order.indexOf(lang) + 1) % order.length];
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      child: Column(
        children: [
          Row(
            children: [
              _buildBrandLogo(size: 38),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _t('brandTitle'),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    Text(
                      '${_t('brandTag')} — ${_t('editionLine')}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ],
                ),
              ),
              ActionChip(
                avatar: const Icon(Icons.language, size: 16, color: Color(0xFF0F172A)),
                label: Text(
                  lang,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
                tooltip: 'Switch to $nextCode',
                onPressed: () => setState(() => lang = nextCode),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoFrame({
    required String url,
    required double height,
    IconData fallbackIcon = Icons.school,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: Image.network(
        url,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          height: height,
          width: double.infinity,
          color: const Color(0xFFF1F5F9),
          alignment: Alignment.center,
          child: Icon(
            fallbackIcon,
            size: 36,
            color: const Color(0xFF0F172A),
          ),
        ),
      ),
    );
  }

  Widget _buildEditorialLeadSection() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1040),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF0F172A), width: 1.4),
              ),
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    color: const Color(0xFF0F172A),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    child: Text(
                      _t('heroHook'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        height: 1.35,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _t('heroSub'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13.5,
                      height: 1.55,
                      color: Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildPhotoFrame(
                    url: _t('heroImage'),
                    height: 185,
                    fallbackIcon: Icons.auto_stories,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final leftCol = Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFCBD5E1)),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        color: const Color(0xFF0284C7),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: Text(
                          _t('introTitle'),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _t('introBody'),
                        style: const TextStyle(
                          fontSize: 13.5,
                          height: 1.65,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _t('introSource'),
                        style: const TextStyle(
                          fontSize: 11.5,
                          height: 1.45,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                );

                final rightCol = Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFCBD5E1)),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        color: const Color(0xFF0F172A),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: Text(
                          _t('habitsTitle'),
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _t('habitsBody'),
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.65,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _t('habitsSource'),
                        style: const TextStyle(
                          fontSize: 11.5,
                          height: 1.45,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                );

                if (constraints.maxWidth >= 780) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: leftCol),
                      const SizedBox(width: 12),
                      Expanded(child: rightCol),
                    ],
                  );
                }

                return Column(
                  children: [
                    leftCol,
                    const SizedBox(height: 12),
                    rightCol,
                  ],
                );
              },
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFFDE68A)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Text(
                _t('disclaimer'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12.5,
                  height: 1.45,
                  color: Color(0xFF78350F),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _t('partnerBannerTitle'),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _t('partnerBannerSub'),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFFE2E8F0),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white70),
                    ),
                    onPressed: () => setState(() => currentTab = 1),
                    child: Text(_t('openSuppliesTab')),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUnifiedTestsPanel() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPhotoFrame(
            url:
                'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?auto=format&fit=crop&w=900&q=80',
            height: 120,
            fallbackIcon: Icons.psychology,
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            color: const Color(0xFF0F172A),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Text(
              _t('testsBoxTitle'),
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _t('testsBoxSub'),
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: Color(0xFF475569),
            ),
          ),
          const SizedBox(height: 12),
          ...allTestsAndLinks.map((item) {
            final numLabel = item['num'] ?? '';
            final url = item['url'] ?? '';
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: const Color(0xFF0F172A),
                        child: Text(
                          numLabel,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _field(item, 'title'),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13.5,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _field(item, 'desc'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.5,
                      color: Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(height: 6),
                  SelectableText(
                    url,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Color(0xFF0284C7),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: Builder(
                      builder: (btnContext) => OutlinedButton.icon(
                        onPressed: () => _copyLink(btnContext, url),
                        icon: const Icon(Icons.copy, size: 16),
                        label: Text(_t('copyLink')),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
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
          '${_field(item, 'title')} ${_field(item, 'desc')} ${_field(item, 'skills')}'
              .toLowerCase();
      return text.contains(q);
    }).toList();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F172A)),
      ),
      home: Directionality(
        textDirection: dir,
        child: Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    _buildEditorialMasthead(),
                    const Divider(height: 2, thickness: 2, color: Color(0xFF0F172A)),
                  ],
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildEditorialLeadSection(),
                      const SizedBox(height: 16),
                      Center(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(tabs.length, (index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 6),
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
                      ),
                      const SizedBox(height: 14),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final activeTabWidget = currentTab == 0
                              ? _buildTracksSection(filtered)
                              : currentTab == 1
                                  ? _buildSuppliesLinksSection()
                                  : currentTab == 2
                                      ? _buildLibrarySection()
                                      : _buildCommunitySection();

                          if (constraints.maxWidth >= 920) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 7, child: activeTabWidget),
                                const SizedBox(width: 16),
                                Expanded(flex: 3, child: _buildUnifiedTestsPanel()),
                              ],
                            );
                          }

                          return Column(
                            children: [
                              activeTabWidget,
                              const SizedBox(height: 16),
                              _buildUnifiedTestsPanel(),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTracksSection(List filtered) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          onChanged: (v) => setState(() => query = v),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintText: _t('search'),
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['ALL', 'UNI', 'WORKSHOP'].map((g) {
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
          final imgUrl = (item['image'] ?? '').toString();
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFCBD5E1)),
            ),
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (imgUrl.isNotEmpty) ...[
                  _buildPhotoFrame(
                    url: imgUrl,
                    height: 145,
                    fallbackIcon: item['group'] == 'WORKSHOP'
                        ? Icons.construction
                        : Icons.school,
                  ),
                  const SizedBox(height: 10),
                ],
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
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _field(item, 'desc'),
                              style: const TextStyle(height: 1.5),
                            ),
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
                  OutlinedButton(
                    onPressed: () => _toggleTrackDetails(keyId),
                    child: Text(_t('hideDetails')),
                  ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSuppliesLinksSection() {
    final stages = ['ALL', 'ELEM', 'SEC', 'UNI'];
    final cats = ['ALL', 'NOTEBOOK', 'STATIONERY', 'BAG'];

    final visibleItems = schoolSupplies.where((item) {
      final okStage = selectedStage == 'ALL' || item['stage'] == selectedStage;
      final okCat = selectedSupplyCat == 'ALL' || item['cat'] == selectedSupplyCat;
      return okStage && okCat;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFCBD5E1)),
          ),
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _t('shopTitle'),
                style: const TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _t('shopSub'),
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.5,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: stages.map((st) {
                  return ChoiceChip(
                    label: Text(_stageLabel(st)),
                    selected: selectedStage == st,
                    onSelected: (_) => setState(() => selectedStage = st),
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: cats.map((c) {
                  return FilterChip(
                    label: Text(_supplyCatLabel(c)),
                    selected: selectedSupplyCat == c,
                    onSelected: (_) => setState(() => selectedSupplyCat = c),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        ...visibleItems.map((item) {
          final partner = (item['partner'] ?? '').toString();
          final url = (item['url'] ?? '').toString();
          final imgUrl = (item['image'] ?? '').toString();

          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFCBD5E1)),
            ),
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (imgUrl.isNotEmpty) ...[
                  _buildPhotoFrame(
                    url: imgUrl,
                    height: 140,
                    fallbackIcon: Icons.storefront,
                  ),
                  const SizedBox(height: 10),
                ],
                Text(
                  '${_stageLabel(item['stage'])} — ${_supplyCatLabel(item['cat'])}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0284C7),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _field(item, 'title'),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _field(item, 'desc'),
                  style: const TextStyle(height: 1.5),
                ),
                if (partner.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    '${_t('partnerLabel')}: $partner',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
                if (url.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  SelectableText(
                    url,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: Builder(
                      builder: (btnContext) => OutlinedButton.icon(
                        onPressed: () => _copyLink(btnContext, url),
                        icon: const Icon(Icons.copy, size: 16),
                        label: Text(_t('copyPartnerLink')),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildLibrarySection() {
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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
          final imgUrl = (b['image'] ?? '').toString();
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFCBD5E1)),
            ),
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (imgUrl.isNotEmpty) ...[
                  _buildPhotoFrame(
                    url: imgUrl,
                    height: 130,
                    fallbackIcon: Icons.menu_book,
                  ),
                  const SizedBox(height: 10),
                ],
                Text(
                  '${_field(b, 'title')} — ${_field(b, 'author')}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _field(b, 'desc'),
                  style: const TextStyle(height: 1.5),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildCommunitySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFCBD5E1)),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _t('commTitle'),
                style: const TextStyle(
                  fontSize: 16.5,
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
        const SizedBox(height: 12),
        ...comments.map((c) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFCBD5E1)),
            ),
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_commentAuthor(c)} (${_roleLabel(c['role'])})',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(_commentText(c)),
              ],
            ),
          );
        }),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFCBD5E1)),
          ),
          padding: const EdgeInsets.all(16),
          child: Text(
            _t('refs'),
            style: const TextStyle(height: 1.55),
          ),
        ),
      ],
    );
  }
}
