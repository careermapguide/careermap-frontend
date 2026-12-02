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
  String lang = 'AR';
  int currentTab = 0;
  String query = '';
  String selectedGroup = 'ALL';
  String? expandedTrackTitle;

  int? activeQuiz;
  int step = 0;
  final List answers = [];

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
      'start': 'فتح الاختبار',
      'backQuizzes': 'العودة إلى قائمة الاختبارات',
      'undoStep': 'السؤال السابق',
      'quizGuide': 'اختر الخيار الأقرب لشخصيتك وميولك وقيمك وقدرتك على الاستمرار فيه.',
      'capAnalytical': 'شخصية تحليلية وتنظيمية (إدارة، محاسبة، تمويل، تسويق، قانون)',
      'capTechnical': 'موهبة تقنية وهندسية وصحية وعلمية',
      'capCraft': 'موهبة حرفية وتطبيقية وزراعية ومهارة يدوية',
      'riasecR': 'الواقعي (R) — أدوات، نجارة، كهرباء، سباكة، زراعة',
      'riasecI': 'الاستقصائي (I) — بحث، تحليل، علوم، برمجة، هندسة',
      'riasecA': 'الفني (A) — تصميم، فنون، حرف، خياطة، إبداع',
      'riasecS': 'الاجتماعي (S) — تواصل، إرشاد، صحة، خدمة الآخرين',
      'riasecE': 'المغامر (E) — قيادة، مبادرة، إدارة، تسويق، أعمال',
      'riasecC': 'التقليدي (C) — تنظيم، دقة، محاسبة، أنظمة، جداول',
      'valAchievement': 'قيمة الإنجاز والتأثير والنتائج الملموسة',
      'valAutonomy': 'قيمة الاستقلالية والإبداع والمرونة',
      'valStability': 'قيمة الاستقرار والانضباط والخدمة والعمل المنظّم',
      'resultTitle': 'ملخص شخصيتك وميولك وقيمك (استرشادي وليس مضموناً بنسبة 100%)',
      'resultNote': 'تنويه: قد تتأثر النتيجة بنسبة خطأ بسبب سوء فهم الأسئلة أو عدم دقة الإجابات، وهي أداة مساعدة لاستكشاف نفسك وليست ضماناً قطعياً.',
      'showTracks': 'عرض التخصصات أو المسارات المرتبطة',
      'retake': 'إعادة الاختبار',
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
      'start': 'Open Test',
      'backQuizzes': 'Back to Tests List',
      'undoStep': 'Previous Question',
      'quizGuide': 'Choose the option closest to your personality, interests, values, and capability.',
      'capAnalytical': 'Analytical & Organizational (Business, Accounting, Finance, Marketing, Law)',
      'capTechnical': 'Technical, Engineering, Science & Health Talent',
      'capCraft': 'Craft, Hands-On & Agricultural Talent',
      'riasecR': 'Realistic (R) — Tools, carpentry, wiring, plumbing, agriculture',
      'riasecI': 'Investigative (I) — Research, analysis, science, coding, engineering',
      'riasecA': 'Artistic (A) — Design, arts, crafts, tailoring, creativity',
      'riasecS': 'Social (S) — Communication, guidance, health, helping others',
      'riasecE': 'Enterprising (E) — Leadership, initiative, management, marketing, business',
      'riasecC': 'Conventional (C) — Organization, accuracy, accounting, systems, records',
      'valAchievement': 'Value of Achievement, Impact & Tangible Results',
      'valAutonomy': 'Value of Autonomy, Creativity & Flexibility',
      'valStability': 'Value of Stability, Discipline, Service & Structure',
      'resultTitle': 'Personality, Interests & Values Summary (Guidance Only — Not 100% Guaranteed)',
      'resultNote': 'Disclaimer: Results may include error due to misunderstanding questions or imprecise answers and serve as an exploratory aid.',
      'showTracks': 'View Matching Majors & Pathways',
      'retake': 'Retake Test',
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
      'start': 'Ouvrir le test',
      'backQuizzes': 'Retour à la liste des tests',
      'undoStep': 'Question précédente',
      'quizGuide': 'Choisissez l’option la plus proche de votre personnalité, intérêts, valeurs et capacités.',
      'capAnalytical': 'Analytique et organisationnel (Gestion, Comptabilité, Finance, Marketing, Droit)',
      'capTechnical': 'Talent technique, ingénierie, sciences et santé',
      'capCraft': 'Talent artisanal, pratique et agricole',
      'riasecR': 'Réaliste (R) — Outils, menuiserie, électricité, plomberie, agriculture',
      'riasecI': 'Investigateur (I) — Recherche, analyse, sciences, code, ingénierie',
      'riasecA': 'Artistique (A) — Design, arts, artisanat, couture, créativité',
      'riasecS': 'Social (S) — Communication, accompagnement, santé, aide aux autres',
      'riasecE': 'Entreprenant (E) — Leadership, initiative, gestion, marketing, affaires',
      'riasecC': 'Conventionnel (C) — Organisation, rigueur, comptabilité, systèmes, dossiers',
      'valAchievement': 'Valeur d’accomplissement, d’impact et de résultats concrets',
      'valAutonomy': 'Valeur d’autonomie, de créativité et de souplesse',
      'valStability': 'Valeur de stabilité, de discipline, de service et de structure',
      'resultTitle': 'Bilan personnalité, intérêts et valeurs (Indicatif — Non garanti à 100 %)',
      'resultNote': 'Avertissement : Le résultat peut comporter une marge d’erreur due à l’interprétation des questions ou à des réponses imprécises.',
      'showTracks': 'Voir les filières ou parcours associés',
      'retake': 'Refaire le test',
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

  static const List quizzes = [
    {
      'kind': 'CAP',
      'title_AR': '1. اختبار المجال الدراسي والشخصية الأكاديمية (15 سؤالاً)',
      'title_EN': '1. Academic Field & Study Personality Test (15 Questions)',
      'title_FR': '1. Test des filières et personnalité d’étude (15 questions)',
      'desc_AR': 'يستكشف شخصيتك وميولك عبر 15 سؤالاً في التحليل والتنظيم والأعمال والقانون والتقنية والهندسة والعلوم الصحية والعمل التطبيقي.',
      'desc_EN': 'Explores personality and interests across 15 questions on analysis, business, law, tech, engineering, health, and practice.',
      'desc_FR': 'Explore personnalité et intérêts sur 15 questions : analyse, gestion, droit, tech, ingénierie, santé et pratique.',
    },
    {
      'kind': 'CAP',
      'title_AR': '2. اختبار المواهب الحرفية والعملية والزراعية (15 سؤالاً)',
      'title_EN': '2. Craft, Practical & Agricultural Talents Test (15 Questions)',
      'title_FR': '2. Test des talents manuels, pratiques et agricoles (15 questions)',
      'desc_AR': 'يختبر مواهبك في الفنون والحرف والنجارة والتمديدات الكهربائية والسباكة والخياطة والزراعة العملية مع السلامة عبر 15 سؤالاً.',
      'desc_EN': 'Tests talents in arts, crafts, carpentry, wiring, plumbing, tailoring, and practical agriculture with safety.',
      'desc_FR': 'Teste talents en arts, artisanat, menuiserie, électricité, plomberie, couture et agriculture pratique.',
    },
    {
      'kind': 'RIASEC',
      'title_AR': '3. اختبار هولاند للميول المهنية (RIASEC — 15 سؤالاً)',
      'title_EN': '3. Holland Occupational Themes Test (RIASEC — 15 Questions)',
      'title_FR': '3. Test des intérêts professionnels de Holland (RIASEC — 15 questions)',
      'desc_AR': 'نافذة خاصة لاختبار هولاند للميول الستة (R الواقعي، I الاستقصائي، A الفني، S الاجتماعي، E المغامر، C التقليدي).',
      'desc_EN': 'Dedicated window for Holland’s 6 themes (Realistic, Investigative, Artistic, Social, Enterprising, Conventional).',
      'desc_FR': 'Fenêtre dédiée au modèle RIASEC de Holland (Réaliste, Investigateur, Artistique, Social, Entreprenant, Conventionnel).',
    },
    {
      'kind': 'VALUES',
      'title_AR': '4. اختبار تحليل الشخصية والقيم (MBTI والقيم المهنية — 15 سؤالاً)',
      'title_EN': '4. Personality & Work Values Analysis Test (MBTI & Values — 15 Questions)',
      'title_FR': '4. Test d’analyse de personnalité et valeurs (MBTI & Valeurs — 15 questions)',
      'desc_AR': 'نافذة خاصة لتحليل أبعاد الشخصية (مثل MBTI) والقيم المهنية (الإنجاز، الاستقلالية والإبداع، الاستقرار والخدمة).',
      'desc_EN': 'Dedicated window analyzing personality dimensions (such as MBTI) and work values across 15 questions.',
      'desc_FR': 'Fenêtre dédiée à l’analyse des dimensions de personnalité (type MBTI) et valeurs professionnelles.',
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

  static const List quiz0Questions = [
    {
      'q_AR': '1. أي نشاط يشدّ فضولك أكثر عند قراءة موضوع جديد؟',
      'q_EN': '1. Which activity sparks your curiosity most on a new topic?',
      'q_FR': '1. Quelle activité éveille le plus votre curiosité sur un nouveau sujet ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'فهم الأرقام والخطط والأنظمة والقواعد المنظمة', 'EN': 'Understanding numbers, plans, systems, and rules', 'FR': 'Comprendre chiffres, plans, systèmes et règles'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'معرفة كيف تعمل الأنظمة التقنية أو الهندسية أو الحيوية', 'EN': 'Figuring out how tech, engineering, or life systems work', 'FR': 'Comprendre systèmes tech, ingénierie ou santé'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'تجربة الفكرة عملياً باليد أو في ورشة أو حقل زراعي', 'EN': 'Testing the idea hands-on in a workshop or field', 'FR': 'Tester l’idée en pratique en atelier ou champ'},
      ],
    },
    {
      'q_AR': '2. في المشاريع الجماعية، أي دور يناسب شخصيتك وموهبتك أكثر؟',
      'q_EN': '2. In group projects, which role fits you best?',
      'q_FR': '2. Dans un projet de groupe, quel rôle vous convient le mieux ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'التنظيم والتخطيط وتنسيق المهام والعرض والحسابات', 'EN': 'Organizing, planning, coordinating, and numbers', 'FR': 'Organiser, planifier, coordonner et chiffres'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'بناء النموذج التقني أو التحليل العلمي أو حل المشكلات', 'EN': 'Building technical models or scientific analysis', 'FR': 'Concevoir modèle technique ou analyse scientifique'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'التنفيذ الميداني واليدوي وإخراج العمل بشكل ملموس', 'EN': 'Hands-on field execution and tangible output', 'FR': 'Exécution pratique et résultat concret'},
      ],
    },
    {
      'q_AR': '3. أي مادة أو مجال تجد فيه سهولة واستمتاعاً أطول؟',
      'q_EN': '3. Which subject area feels easier and more enjoyable?',
      'q_FR': '3. Quel domaine vous semble le plus accessible et motivant ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'الاقتصاد والأعمال والمحاسبة والتسويق أو القانون', 'EN': 'Economics, business, accounting, marketing, or law', 'FR': 'Économie, gestion, comptabilité, marketing ou droit'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'الرياضيات والبرمجة والفيزياء أو الأحياء والكيمياء والطب', 'EN': 'Math, coding, physics, or biology, chemistry, and medicine', 'FR': 'Maths, code, physique, ou biologie, chimie et santé'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'القياسات والنجارة والكهرباء والسباكة والخياطة والزراعة', 'EN': 'Measurements, carpentry, wiring, plumbing, tailoring, farming', 'FR': 'Mesures, menuiserie, électricité, plomberie, couture, agriculture'},
      ],
    },
    {
      'q_AR': '4. كيف تتعامل مع قاعدة أو نظام جديد؟',
      'q_EN': '4. How do you approach a new rule or system?',
      'q_FR': '4. Comment abordez-vous une nouvelle règle ou un système ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'أقرأ بنوده بدقة وأحلل أثره على القرارات والالتزامات', 'EN': 'Read terms carefully and analyze impacts', 'FR': 'Lire attentivement et analyser l’impact'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'أختبر منطق عمله وأبحث عن تحسينه أو أتمتته', 'EN': 'Test its logic and look for optimization', 'FR': 'Tester sa logique et chercher à l’optimiser'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أطبّقه خطوة بخطوة مع الالتزام بالسلامة والجاهزية', 'EN': 'Follow step by step with safety procedures', 'FR': 'Appliquer étape par étape en sécurité'},
      ],
    },
    {
      'q_AR': '5. أي نوع من الإنجازات يمنحك رضا أكبر؟',
      'q_EN': '5. Which achievement gives you stronger satisfaction?',
      'q_FR': '5. Quelle réussite vous apporte le plus de satisfaction ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'ترتيب خطة ناجحة أو تحليل بيانات أو عرض واضح', 'EN': 'Structuring a plan, analyzing data, or clear pitching', 'FR': 'Bâtir un plan, analyser ou convaincre'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'تشغيل برنامج أو دائرة أو نظام أو فهم علمي دقيق', 'EN': 'Getting code, a circuit, or science working', 'FR': 'Faire fonctionner un code ou comprendre la science'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'إتقان صنعة أو إصلاح أو تصميم أو محصول ملموس', 'EN': 'Mastering a craft, repair, design, or crop', 'FR': 'Maîtriser un métier, réparation ou culture'},
      ],
    },
    {
      'q_AR': '6. ما مدى ارتياحك للتعامل مع الأرقام والميزانيات؟',
      'q_EN': '6. How comfortable are you with numbers and budgets?',
      'q_FR': '6. Êtes-vous à l’aise avec les chiffres et les budgets ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'أستمتع بمتابعة التكاليف والميزانيات وتحليل الأرقام', 'EN': 'Enjoy tracking costs, budgets, and numbers', 'FR': 'J’aime suivre coûts, budgets et chiffres'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'أستخدم الحسابات والقياسات العلمية والهندسية الدقيقة', 'EN': 'Use scientific and engineering calculations', 'FR': 'Utiliser calculs scientifiques et mesures'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أفضّل الحسابات العملية المباشرة كالأطوال والكميات والري', 'EN': 'Prefer practical counts like lengths and irrigation', 'FR': 'Préférer mesures concrètes et irrigation'},
      ],
    },
    {
      'q_AR': '7. في قراءة النصوص الطويلة، كيف تتصرف؟',
      'q_EN': '7. How do you handle long texts?',
      'q_FR': '7. Comment réagissez-vous face à des textes longs ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'ألخّص النقاط الرئيسية وأستخرج الحجج أو البنود المهمة', 'EN': 'Summarize key points and extract clauses', 'FR': 'Résumer l’essentiel et repérer les clauses'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'أركّز على المواصفات والتعليمات الفنية أو العلمية', 'EN': 'Focus on technical or scientific specs', 'FR': 'Lire les spécifications techniques ou scientifiques'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أختصرها إلى خطوات عملية قصيرة أطبّقها مباشرة', 'EN': 'Condense into short practical steps', 'FR': 'Réduire en étapes pratiques courtes'},
      ],
    },
    {
      'q_AR': '8. أي بيئة تعليمية تناسب أسلوب تعلمك أكثر؟',
      'q_EN': '8. Which learning environment suits you best?',
      'q_FR': '8. Quel environnement d’apprentissage vous convient ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'دراسات حالة ونقاشات تحليلية وإدارية وقانونية', 'EN': 'Case studies and business or legal discussions', 'FR': 'Études de cas en gestion ou droit'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'مختبرات وتجارب ومشاريع تقنية أو هندسية أو حيوية', 'EN': 'Labs, experiments, and tech or science projects', 'FR': 'Laboratoires et projets tech ou sciences'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'ورش تدريبية عملية ومزارع وتطبيقات فنية وحرفية', 'EN': 'Hands-on workshops, farms, and craft practice', 'FR': 'Ateliers pratiques, fermes et artisanat'},
      ],
    },
    {
      'q_AR': '9. عند مواجهة سؤال صعب، ما أول خطوة تقوم بها؟',
      'q_EN': '9. When facing a hard question, what is your first step?',
      'q_FR': '9. Face à une question difficile, quel est votre premier réflexe ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'أقسّم السؤال إلى عناصر واضحة وأقارن بين البدائل', 'EN': 'Break into clear parts and compare options', 'FR': 'Découper en parties claires et comparer'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'أبحث عن السبب الجذري والقاعدة العلمية أو التقنية', 'EN': 'Look for root cause and scientific rule', 'FR': 'Chercher la cause et la règle scientifique'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أجرّب محاولة عملية صغيرة أو أفحص الأداة واقعياً', 'EN': 'Try a small practical test or inspect tools', 'FR': 'Faire un petit essai pratique'},
      ],
    },
    {
      'q_AR': '10. ما الصفة الشخصية التي يلاحظها الآخرون فيك غالباً؟',
      'q_EN': '10. Which trait do others often notice in you?',
      'q_FR': '10. Quel trait remarque-t-on souvent chez vous ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'القدرة على التنظيم والترتيب والحوار وفهم الصورة العامة', 'EN': 'Organization, discussion, and big-picture view', 'FR': 'Organisation, clarté et vision globale'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'الدقة والفضول العلمي والبحث عن حلول تقنية', 'EN': 'Precision, scientific curiosity, and tech solutions', 'FR': 'Précision, curiosité et solutions techniques'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'الصبر والعمل الجاد والمهارة اليدوية العملية', 'EN': 'Patience, steady effort, and manual skill', 'FR': 'Patience, effort et habileté manuelle'},
      ],
    },
    {
      'q_AR': '11. أي جانب في العلوم والصحة والتقنية يجذبك أكثر؟',
      'q_EN': '11. Which side of science, health, and tech attracts you most?',
      'q_FR': '11. Quel aspect des sciences, santé et tech vous attire ?',
      'opts': [
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'فهم جسم الإنسان والدواء أو البرمجة والأنظمة والهندسة', 'EN': 'Human health/medicine or coding, systems, and engineering', 'FR': 'Santé/médecine ou code, systèmes et ingénierie'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'إدارة المؤسسات الصحية أو التقنية أو أثرها الاقتصادي والقانوني', 'EN': 'Managing health/tech or economic and legal impact', 'FR': 'Gérer santé/tech ou impact économique/juridique'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'تشغيل المعدات والري والتمديدات والأدوات بأمان', 'EN': 'Operating equipment, irrigation, wiring, and tools safely', 'FR': 'Utiliser équipements, irrigation et outils en sécurité'},
      ],
    },
    {
      'q_AR': '12. كيف تفضّل التخطيط لمستقبلك الدراسي والمهني؟',
      'q_EN': '12. How do you prefer planning your study and career path?',
      'q_FR': '12. Comment préférez-vous planifier votre parcours ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'مقارنة التخصصات الجامعية وفرصها وأهدافها', 'EN': 'Comparing university majors, goals, and pathways', 'FR': 'Comparer filières universitaires et objectifs'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'تحديد المهارات العلمية أو التقنية أو الهندسية المطلوبة', 'EN': 'Identifying scientific, tech, or engineering skills', 'FR': 'Identifier compétences scientifiques ou techniques'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'الجمع بين التدريب العملي والمهارة الحرفية أو الزراعية', 'EN': 'Combining training with craft or agricultural skill', 'FR': 'Allier formation et compétence artisanale ou agricole'},
      ],
    },
    {
      'q_AR': '13. ما أكثر ما يزعجك أثناء العمل أو الدراسة؟',
      'q_EN': '13. What frustrates you most while studying or working?',
      'q_FR': '13. Qu’est-ce qui vous freine le plus en étudiant ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'الفوضى والتخبط وعدم وضوح الأهداف أو الأدوار', 'EN': 'Disorganization and unclear goals or roles', 'FR': 'Le désordre et le manque d’objectifs clairs'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'السطحية وعدم تعليل الأسباب أو تجاهل الدقة', 'EN': 'Superficiality or ignoring logical rigor', 'FR': 'La superficialité ou le manque de rigueur'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'الكلام النظري المجرد دون تطبيق عملي ملموس', 'EN': 'Pure theory without hands-on practice', 'FR': 'La théorie pure sans pratique concrète'},
      ],
    },
    {
      'q_AR': '14. إذا طُلب منك شرح فكرة للآخرين، كيف تفعل ذلك؟',
      'q_EN': '14. If asked to explain an idea, how do you do it?',
      'q_FR': '14. Si l’on vous demande d’expliquer une idée, comment faites-vous ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'أعرضها بنقاط منظمة وأمثلة واقعية من السوق أو الأنظمة', 'EN': 'Structured points with real market or legal examples', 'FR': 'Points structurés et exemples concrets'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'أرسم مخططاً أو أوضح الخطوات المنطقية والعلمية', 'EN': 'Draw a diagram or explain logical and scientific steps', 'FR': 'Faire un schéma ou expliquer la logique'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أريهم عملياً كيف تُنفّذ خطوة بخطوة أمامهم', 'EN': 'Show practically how it is done step by step', 'FR': 'Montrer concrètement étape par étape'},
      ],
    },
    {
      'q_AR': '15. ما الهدف الأهم بالنسبة لك عند اختيار مسارك؟',
      'q_EN': '15. What matters most when choosing your pathway?',
      'q_FR': '15. Qu’est-ce qui compte le plus pour choisir votre voie ?',
      'opts': [
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'بناء مسار أكاديمي وإداري أو قانوني أو مالي واسع', 'EN': 'Broad academic, business, legal, or finance path', 'FR': 'Parcours universitaire en gestion, droit ou finance'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'التخصص في مجال تقني أو هندسي أو علمي أو صحي', 'EN': 'Specializing in tech, engineering, science, or health', 'FR': 'Spécialisation tech, ingénierie, sciences ou santé'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'إتقان مهارة عملية أو حرفية أو زراعية مطلوبة واقعياً', 'EN': 'Mastering a practical, craft, or farming skill', 'FR': 'Maîtriser un savoir-faire pratique ou agricole'},
      ],
    },
  ];

  static const List quiz1Questions = [
    {
      'q_AR': '1. أي عمل حرفي أو تطبيقي يشدّ انتباهك أكثر مع السلامة؟',
      'q_EN': '1. Which hands-on craft or practical work draws you safely?',
      'q_FR': '1. Quel travail pratique ou manuel attire votre attention en sécurité ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'النجارة أو التمديدات الكهربائية أو السباكة والقياسات', 'EN': 'Carpentry, electrical wiring, plumbing, and measurements', 'FR': 'Menuiserie, électricité, plomberie et mesures'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'الخياطة والتفصيل أو الفنون التشكيلية والحرف اليدوية', 'EN': 'Tailoring, visual arts, and handcrafts', 'FR': 'Couture, arts visuels et travaux manuels'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'الزراعة العملية وتجهيز التربة والري ومتابعة المحاصيل', 'EN': 'Practical agriculture, soil prep, irrigation, and crops', 'FR': 'Agriculture pratique, sols, irrigation et cultures'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'أفضّل الجانب الهندسي أو التقني النظري والتحليلي أكثر', 'EN': 'Prefer theoretical and analytical engineering or tech', 'FR': 'Préférer approche théorique ingénierie ou tech'},
      ],
    },
    {
      'q_AR': '2. عند استخدام الأدوات والمعدات، ما الذي تهتم به أولاً؟',
      'q_EN': '2. When using tools and equipment, what do you prioritize first?',
      'q_FR': '2. Lors de l’usage d’outils, que priorisez-vous d’abord ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'قواعد السلامة والوقاية وفحص الأداة قبل البدء', 'EN': 'Safety rules, protection, and checking tools first', 'FR': 'Règles de sécurité, protections et vérification'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'دقة القياس والمحاذاة واللمسة النهائية المتقنة', 'EN': 'Measurement accuracy, alignment, and clean finish', 'FR': 'Précision des mesures et finition soignée'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'فهم المواصفات الفنية والهندسية للتشغيل والكفاءة', 'EN': 'Understanding technical and engineering specs', 'FR': 'Comprendre spécifications techniques et rendement'},
      ],
    },
    {
      'q_AR': '3. أي مجال من الفنون والحرف يناسب موهبتك؟',
      'q_EN': '3. Which arts and craft area fits your talent best?',
      'q_FR': '3. Quel domaine d’arts et métiers correspond à votre talent ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'التشكيل الفني والزخرفة والأشغال اليدوية والابتكار البصري', 'EN': 'Sculpting, ornament, handcrafts, and visual design', 'FR': 'Création plastique, décoration et artisanat'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'التفصيل والخياطة وإصلاح المنسوجات وتنسيق الخامات', 'EN': 'Tailoring, sewing, textile repair, and fabric matching', 'FR': 'Couture, retouche textile et harmonisation'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'إدارة المشاريع والمعارض وتسويق المنتجات الإبداعية', 'EN': 'Managing projects/exhibitions and marketing crafts', 'FR': 'Gérer projets/expositions et commercialiser'},
      ],
    },
    {
      'q_AR': '4. ما مدى ميلك للعمل في التمديدات والسباكة والنجارة؟',
      'q_EN': '4. How drawn are you to wiring, plumbing, and carpentry?',
      'q_FR': '4. Quel intérêt pour électricité, plomberie et menuiserie ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أحب تركيب القطع وتوصيل المسارات وتجهيز العناصر بدقة', 'EN': 'Enjoy fitting parts, routing lines, and preparing items', 'FR': 'Aimer assembler pièces et poser réseaux'},
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أفضّل الصيانة العملية وإصلاح الأعطال اليومية البسيطة', 'EN': 'Prefer practical maintenance and fixing everyday issues', 'FR': 'Préférer entretien pratique et réparation'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'أفضّل تصميم المخططات الكهربائية أو المعمارية أو الميكانيكية', 'EN': 'Prefer designing electrical or architectural plans', 'FR': 'Préférer concevoir plans électriques ou techniques'},
      ],
    },
    {
      'q_AR': '5. كيف تنظر إلى العمل في الزراعة العملية والبيئة؟',
      'q_EN': '5. How do you view practical agriculture and environment?',
      'q_FR': '5. Comment percevez-vous l’agriculture pratique et l’environnement ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أستمتع بمتابعة التربة والري والشتلات والعمل الميداني', 'EN': 'Enjoy caring for soil, irrigation, plants, and outdoors', 'FR': 'Apprécier sols, irrigation, plants et plein air'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'أفضّل دراسة الهندسة الزراعية والعلوم البيئية والري الحديث', 'EN': 'Prefer agricultural engineering and environmental science', 'FR': 'Préférer génie agricole et écologie'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'أفضّل دراسة اقتصاديات الإنتاج الزراعي وسلاسل الإمداد', 'EN': 'Prefer agricultural economics and supply chains', 'FR': 'Préférer économie agricole et logistique'},
      ],
    },
    {
      'q_AR': '6. إذا أخطأت في قياس أو قص قطعة أثناء العمل، كيف تتصرف؟',
      'q_EN': '6. If you mismeasure or cut wrong, what do you do?',
      'q_FR': '6. En cas d’erreur de mesure ou de coupe, que faites-vous ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أعيد القياس بهدوء وأستفيد من القطعة في جزء أصغر إن أمكن', 'EN': 'Remeasure calmly and reuse for a smaller part if possible', 'FR': 'Remesurer calmement et réutiliser si possible'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'أراجع خطوات الحساب والهندسة لتفادي تكرار الخطأ', 'EN': 'Review calculation and geometry steps', 'FR': 'Vérifier calculs et géométrie'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'أحسب أثر الهدر على التكلفة والوقت وأعدّل الجدول', 'EN': 'Calculate waste impact on cost and schedule', 'FR': 'Évaluer impact sur coût et planning'},
      ],
    },
    {
      'q_AR': '7. أي نمط من العمل اليومي يوافق طاقتك أكثر؟',
      'q_EN': '7. Which daily routine matches your energy better?',
      'q_FR': '7. Quel rythme quotidien correspond à votre énergie ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'حركة متوازنة بين اليد والعين وتنفيذ مهام واضحة ومتنوعة', 'EN': 'Balanced hand-eye work executing clear practical tasks', 'FR': 'Travail manuel et visuel équilibré et concret'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'متابعة تقارير وجداول واجتماعات وتنظيم خطط العمل', 'EN': 'Following reports, spreadsheets, meetings, and plans', 'FR': 'Suivre tableaux, rapports, réunions et plans'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'البحث والتحليل وبناء الأنظمة أو التجارب العلمية والهندسية', 'EN': 'Research, analysis, and building systems or tests', 'FR': 'Recherche, analyse et conception de systèmes'},
      ],
    },
    {
      'q_AR': '8. ما أهمية السلامة المهنية في نظرك عند العمل العملي؟',
      'q_EN': '8. How important is workplace safety in hands-on work?',
      'q_FR': '8. Quelle importance accordez-vous à la sécurité pratique ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أساسية دائماً لحماية نفسي ومن معي قبل تشغيل أي أداة', 'EN': 'Essential always to protect myself and others', 'FR': 'Essentielle pour me protéger et protéger autrui'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'جزء من معايير الجودة والهندسة والوقاية المعتمدة', 'EN': 'Part of recognized engineering and quality standards', 'FR': 'Intégrée aux normes d’ingénierie et qualité'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'عنصر أساسي في إدارة المخاطر والالتزام النظامي', 'EN': 'Core element of risk management and compliance', 'FR': 'Élément clé de gestion des risques et conformité'},
      ],
    },
    {
      'q_AR': '9. أي مهارة تود تطويرها خلال الأشهر القادمة؟',
      'q_EN': '9. Which skill would you like to develop next?',
      'q_FR': '9. Quelle compétence souhaitez-vous développer ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'إتقان حرفة أو عمل تطبيقي أو زراعي وصناعة منتج بيدي', 'EN': 'Mastering a craft, practical skill, or agriculture', 'FR': 'Maîtriser un métier, geste pratique ou agriculture'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'البرمجة أو التحليل التقني أو الهندسة أو العلوم التطبيقية', 'EN': 'Programming, tech analysis, engineering, or sciences', 'FR': 'Programmation, analyse tech, ingénierie ou sciences'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'الإدارة والمالية والمحاسبة والتسويق أو الفهم القانوني', 'EN': 'Management, finance, accounting, marketing, or law', 'FR': 'Gestion, finance, comptabilité, marketing ou droit'},
      ],
    },
    {
      'q_AR': '10. كيف تفضّل التعلّم عندما ترى شخصاً خبيراً يعمل؟',
      'q_EN': '10. How do you prefer learning from an experienced practitioner?',
      'q_FR': '10. Comment préférez-vous apprendre en observant un pro ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'ألاحظ حركة اليد والأداة والقياس ثم أجرّب بإشراف مناسب', 'EN': 'Observe tool handling and measurement, then practice safely', 'FR': 'Observer geste et mesure, puis essayer encadré'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'أسأل عن المبدأ الفني أو الهندسي وراء كل خطوة', 'EN': 'Ask about the technical or engineering principle', 'FR': 'Demander le principe technique de chaque étape'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'أسأل عن كيفية تنظيم العمل وإدارة الوقت والتكلفة', 'EN': 'Ask how work, time, cost, and clients are organized', 'FR': 'Demander comment s’organisent temps et coûts'},
      ],
    },
    {
      'q_AR': '11. ما رأيك في الجمع بين الدراسة النظرية والتدريب العملي؟',
      'q_EN': '11. What do you think about combining study and practice?',
      'q_FR': '11. Que pensez-vous de l’alliance théorie et pratique ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أفضّل أن يكون الجانب التطبيقي والمهني هو الأساس والأكثر حضوراً', 'EN': 'Prefer hands-on and practical work to be central', 'FR': 'Préférer que la pratique soit centrale'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'ممتاز بشرط أن يبنى على أساس علمي وهندسي وتقني متين', 'EN': 'Great when built on strong science, engineering, or tech', 'FR': 'Très utile sur base scientifique ou technique solide'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'ممتاز بشرط أن يرتبط بالتحليل الإداري والاقتصادي والقانوني', 'EN': 'Great when tied to business, economic, or legal analysis', 'FR': 'Très utile lié à analyse gestion, éco ou droit'},
      ],
    },
    {
      'q_AR': '12. أي مهمة تفضّل إنجازها في المنزل أو الحي أو المزرعة؟',
      'q_EN': '12. Which task would you rather do at home or on a farm?',
      'q_FR': '12. Quelle tâche préférez-vous à la maison ou à la ferme ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'إصلاح أو تركيب أو خياطة أو عناية بالنباتات والتربة والري', 'EN': 'Repairing, fitting, sewing, or caring for plants and soil', 'FR': 'Réparer, poser, coudre ou entretenir plantes et sols'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'إعداد جهاز أو شبكة أو حل مشكلة تقنية أو قياس فني', 'EN': 'Setting up a device/network or solving a technical issue', 'FR': 'Configurer appareil/réseau ou résoudre souci tech'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'تنظيم الميزانية أو جدول المصروفات أو خطة الفعالية', 'EN': 'Organizing budget, expense log, or event plan', 'FR': 'Organiser budget, dépenses ou plan d’action'},
      ],
    },
    {
      'q_AR': '13. كيف تقيّم صبرك عند تنفيذ عمل يحتاج وقتاً ودقة؟',
      'q_EN': '13. How do you rate your patience on precise tasks?',
      'q_FR': '13. Comment évaluez-vous votre patience sur un travail précis ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'أصبر حتى يكتمل العمل بإتقان ودون استعجال يضر بالجودة', 'EN': 'Stay patient until finished cleanly without rushing quality', 'FR': 'Rester patient jusqu’à une finition propre'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'أصبر إذا كنت أتحقق من صحة منطق أو تجربة أو كود أو قياس', 'EN': 'Stay patient when verifying logic, test, code, or measure', 'FR': 'Patient lors de la vérification logique ou technique'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'أصبر عندما أرى تقدماً واضحاً نحو هدف منظم ومحدد', 'EN': 'Stay patient when seeing clear progress toward a goal', 'FR': 'Patient face à une avancée claire vers l’objectif'},
      ],
    },
    {
      'q_AR': '14. ما الذي يجعل المسار الحرفي أو العملي مناسباً لبعض الطلاب؟',
      'q_EN': '14. What makes a craft or practical path fit some students?',
      'q_FR': '14. Qu’est-ce qui rend une voie pratique adaptée à certains ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'لأنها تبرز المواهب العملية والمهارات اليدوية وتلبي احتياجات واقعية', 'EN': 'It highlights practical talents and hand skills for real needs', 'FR': 'Elle valorise talents pratiques et manuels concrets'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'ولكل طالب مسار يلائم قدراته سواء كان جامعياً أو مهنياً أو عملياً', 'EN': 'Each student fits a path matching their strengths', 'FR': 'Chaque élève a une voie adaptée à ses forces'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'كما يمكن الجمع بين الفهم العلمي والتقني والتطبيق العملي حسب الهدف', 'EN': 'Science/tech and practice can complement each other', 'FR': 'Sciences, technique et pratique peuvent se compléter'},
      ],
    },
    {
      'q_AR': '15. ما الخطوة العملية الأولى التي تفضل تجربتها؟',
      'q_EN': '15. Which first practical step would you prefer trying?',
      'q_FR': '15. Quelle première étape concrète préféreriez-vous tester ?',
      'opts': [
        {'group': 'CRAFT', 'cap': 'CRAFT', 'AR': 'تنفيذ نموذج بسيط في حرفة أو نجارة أو كهرباء أو سباكة أو خياطة أو زراعة', 'EN': 'Build a simple model in craft, carpentry, wiring, plumbing, sewing, or farming', 'FR': 'Modèle simple en métier, menuiserie, électricité, couture ou agriculture'},
        {'group': 'UNI', 'cap': 'TECHNICAL', 'AR': 'تجربة تمرين برمجي أو علمي أو هندسي أو صحي تمهيدي', 'EN': 'Try an intro coding, science, engineering, or health exercise', 'FR': 'Essayer exercice d’initiation code, sciences ou santé'},
        {'group': 'UNI', 'cap': 'ANALYTICAL', 'AR': 'إعداد دراسة مبسطة أو ميزانية أو تحليل لموضوع إداري أو قانوني', 'EN': 'Prepare a simple budget or business/legal analysis', 'FR': 'Préparer budget simple ou analyse gestion/droit'},
      ],
    },
  ];

  static const List quiz2Questions = [
    {
      'q_AR': '1. هولاند (R/I/A): أي نشاط يشدّك أكثر في أوقات استكشافك؟',
      'q_EN': '1. Holland (R/I/A): Which activity draws you most?',
      'q_FR': '1. Holland (R/I/A) : Quelle activité vous attire le plus ?',
      'opts': [
        {'group': 'CRAFT', 'riasec': 'R', 'AR': 'الأدوات والنجارة والكهرباء والسباكة أو الزراعة العملية (الواقعي R)', 'EN': 'Tools, carpentry, wiring, plumbing, or farming (Realistic R)', 'FR': 'Outils, menuiserie, électricité, plomberie ou agriculture (Réaliste R)'},
        {'group': 'UNI', 'riasec': 'I', 'AR': 'البحث والتحليل وفهم الظواهر العلمية والتقنية والبرمجة (الاستقصائي I)', 'EN': 'Research, analysis, science, tech, or coding (Investigative I)', 'FR': 'Recherche, analyse, sciences, tech ou code (Investigateur I)'},
        {'group': 'CRAFT', 'riasec': 'A', 'AR': 'التصميم والفنون والحرف والخياطة والتعبير الإبداعي الملموس (الفني A)', 'EN': 'Design, arts, crafts, tailoring, and creative expression (Artistic A)', 'FR': 'Design, arts, artisanat, couture et créativité (Artistique A)'},
      ],
    },
    {
      'q_AR': '2. هولاند (S/E/C): أي دور تفضّله عند العمل مع الآخرين؟',
      'q_EN': '2. Holland (S/E/C): Which role do you prefer with others?',
      'q_FR': '2. Holland (S/E/C) : Quel rôle préférez-vous avec autrui ?',
      'opts': [
        {'group': 'UNI', 'riasec': 'S', 'AR': 'مساعدة الآخرين والتواصل والإرشاد أو العمل الصحي (الاجتماعي S)', 'EN': 'Helping others, communicating, guiding, or health (Social S)', 'FR': 'Aider, communiquer, orienter ou santé (Social S)'},
        {'group': 'UNI', 'riasec': 'E', 'AR': 'المبادرة والإدارة والتسويق والأعمال والإقناع وقيادة فريق (المغامر E)', 'EN': 'Initiative, management, marketing, business, and leading (Enterprising E)', 'FR': 'Initier, gérer, marketer, affaires et diriger (Entreprenant E)'},
        {'group': 'UNI', 'riasec': 'C', 'AR': 'ترتيب السجلات والمحاسبة والبيانات والالتزام بالإجراءات (التقليدي C)', 'EN': 'Organizing records, accounting, data, and procedures (Conventional C)', 'FR': 'Organiser dossiers, comptabilité, données et règles (Conventionnel C)'},
      ],
    },
    {
      'q_AR': '3. ما نوع المشكلات التي تستمتع بحلها أكثر؟',
      'q_EN': '3. Which kind of problem do you enjoy solving most?',
      'q_FR': '3. Quel type de problème aimez-vous résoudre le plus ?',
      'opts': [
        {'group': 'CRAFT', 'riasec': 'R', 'AR': 'إصلاح أو تركيب أو ضبط قياس أو معالجة حالة عملية وميدانية', 'EN': 'Repairing, assembling, adjusting measures, or field tasks', 'FR': 'Réparer, assembler, ajuster ou agir sur le terrain'},
        {'group': 'UNI', 'riasec': 'I', 'AR': 'اكتشاف سبب مشكلة تقنية أو علمية أو هندسية أو تحليلية', 'EN': 'Finding root cause of a technical or scientific issue', 'FR': 'Trouver la cause d’un problème technique ou scientifique'},
        {'group': 'UNI', 'riasec': 'E', 'AR': 'تنظيم مشروع أو سوق أو خطة عمل لتحقيق هدف واضح', 'EN': 'Structuring a project, market plan, or initiative', 'FR': 'Structurer un projet ou une démarche commerciale'},
      ],
    },
    {
      'q_AR': '4. أي وصف يعبّر عن ميلك الواقعي (R) أو الاستقصائي (I)؟',
      'q_EN': '4. Which description fits your Realistic (R) or Investigative (I) side?',
      'q_FR': '4. Quelle description correspond à Réaliste (R) ou Investigateur (I) ?',
      'opts': [
        {'group': 'CRAFT', 'riasec': 'R', 'AR': 'أحب العمل المباشر باليد والأدوات والآلات والتربة والري والبناء', 'EN': 'Direct work with hands, tools, machines, soil, and irrigation', 'FR': 'Travail direct avec mains, outils, sols et irrigation'},
        {'group': 'UNI', 'riasec': 'I', 'AR': 'أحب القراءة العميقة والتحليل والبرمجة والتجارب والعلوم والهندسة', 'EN': 'Deep study, analysis, coding, experiments, science, and engineering', 'FR': 'Étude approfondie, analyse, code, tests et sciences'},
        {'group': 'UNI', 'riasec': 'C', 'AR': 'أحب الجداول والأنظمة والمحاسبة والقواعد الواضحة والمراجعة', 'EN': 'Spreadsheets, systems, accounting, clear rules, and review', 'FR': 'Tableaux, systèmes, comptabilité, règles et vérification'},
      ],
    },
    {
      'q_AR': '5. كيف تتفاعل مع الجوانب الإبداعية والاجتماعية؟',
      'q_EN': '5. How do you relate to creative and social activities?',
      'q_FR': '5. Quel rapport aux activités créatives et sociales ?',
      'opts': [
        {'group': 'CRAFT', 'riasec': 'A', 'AR': 'أحب الابتكار الفني والحرفي والتصميم والخياطة وصناعة أشكال جديدة', 'EN': 'Artistic/craft creation, design, tailoring, and new forms', 'FR': 'Création artistique/artisanale, design et couture'},
        {'group': 'UNI', 'riasec': 'S', 'AR': 'أحب الشرح والتعاون وفهم الناس وخدمة المجتمع أو المجال الصحي', 'EN': 'Explaining, collaborating, understanding people, and health', 'FR': 'Expliquer, coopérer, comprendre et santé/service'},
        {'group': 'UNI', 'riasec': 'E', 'AR': 'أحب العرض والتفاوض وإدارة المبادرات والأعمال والتسويق', 'EN': 'Pitching, negotiating, managing initiatives, and marketing', 'FR': 'Présenter, négocier, gérer initiatives et marketing'},
      ],
    },
    {
      'q_AR': '6. في المدرسة أو الجامعة، ما أكثر نشاط يشدّك؟',
      'q_EN': '6. At school or university, which activity engages you most?',
      'q_FR': '6. À l’école ou à l’université, quelle activité vous mobilise ?',
      'opts': [
        {'group': 'UNI', 'riasec': 'I', 'AR': 'حل مسائل معقدة أو مشاريع علمية وتقنية وهندسية', 'EN': 'Solving complex problems or science, tech, and engineering', 'FR': 'Problèmes complexes ou projets scientifiques et techniques'},
        {'group': 'UNI', 'riasec': 'C', 'AR': 'تنظيم الملفات والميزانيات والمواد القانونية أو الإدارية بدقة', 'EN': 'Organizing files, budgets, and legal or business coursework', 'FR': 'Organiser dossiers, budgets et cours de gestion ou droit'},
        {'group': 'CRAFT', 'riasec': 'R', 'AR': 'التطبيق العملي في الورش والمختبرات والزراعة والأعمال الميدانية', 'EN': 'Hands-on practice in workshops, labs, farming, and field', 'FR': 'Pratique concrète en ateliers, laboratoires et agriculture'},
      ],
    },
    {
      'q_AR': '7. أي مهنة أو نشاط يبدو الأقرب لميلك في نموذج هولاند؟',
      'q_EN': '7. Which activity feels closest in Holland’s model?',
      'q_FR': '7. Quelle activité semble la plus proche selon Holland ?',
      'opts': [
        {'group': 'UNI', 'riasec': 'E', 'AR': 'إدارة الأعمال والتسويق وقيادة المشاريع والتفاوض', 'EN': 'Business management, marketing, leading projects, and negotiation', 'FR': 'Gestion d’entreprise, marketing, projets et négociation'},
        {'group': 'CRAFT', 'riasec': 'A', 'AR': 'الفنون والحرف والتصميم والخياطة والابتكار اليدوي', 'EN': 'Arts, crafts, design, tailoring, and hands-on creativity', 'FR': 'Arts, artisanat, design, couture et créativité'},
        {'group': 'UNI', 'riasec': 'S', 'AR': 'التواصل والإرشاد والعمل الصحي والخدمي التعاوني', 'EN': 'Communication, guidance, and health or collaborative service', 'FR': 'Communication, accompagnement et santé ou service'},
      ],
    },
    {
      'q_AR': '8. ما مدى حبك للعمل المنظّم القائم على قواعد واضحة؟',
      'q_EN': '8. How much do you like structured work with clear rules?',
      'q_FR': '8. Aimez-vous le travail structuré sur des règles claires ?',
      'opts': [
        {'group': 'UNI', 'riasec': 'C', 'AR': 'أرتاح جداً للوضوح والنظام والمحاسبة والأنظمة والقوانين المحددة', 'EN': 'Very comfortable with clarity, order, accounting, and legal rules', 'FR': 'Très à l’aise avec clarté, ordre, comptabilité et règles'},
        {'group': 'CRAFT', 'riasec': 'R', 'AR': 'أفضّل القواعد العملية المتعلقة بالسلامة والقياس والتنفيذ السليم', 'EN': 'Prefer practical rules tied to safety and measurement', 'FR': 'Préférer règles pratiques de sécurité et mesure'},
        {'group': 'CRAFT', 'riasec': 'A', 'AR': 'أفضّل مساحة حرية أكبر للإبداع والتجديد وتشكيل الأفكار', 'EN': 'Prefer more room for creativity, renewal, and shaping ideas', 'FR': 'Préférer plus d’espace pour créer et innover'},
      ],
    },
    {
      'q_AR': '9. عند العمل في فريق، كيف تضيف قيمة؟',
      'q_EN': '9. When working in a team, how do you add value?',
      'q_FR': '9. En équipe, comment apportez-vous de la valeur ?',
      'opts': [
        {'group': 'UNI', 'riasec': 'S', 'AR': 'أقرّب وجهات النظر وأدعم الزملاء وأوضح الرسالة للآخرين', 'EN': 'Bridge viewpoints, support teammates, and clarify messages', 'FR': 'Rapprocher points de vue, soutenir et clarifier'},
        {'group': 'UNI', 'riasec': 'I', 'AR': 'أتحقق من الحقائق والبيانات والمنطق التقني أو العلمي', 'EN': 'Verify facts, data, and technical or scientific logic', 'FR': 'Vérifier faits, données et logique technique'},
        {'group': 'CRAFT', 'riasec': 'R', 'AR': 'أتولى التنفيذ العملي واليدوي أو الميداني بدقة وأمان', 'EN': 'Handle hands-on, manual, or field execution safely', 'FR': 'Assurer exécution pratique ou terrain en sécurité'},
      ],
    },
    {
      'q_AR': '10. أي مجال يثير فضولك أكثر حول المستقبل؟',
      'q_EN': '10. Which future topic sparks your curiosity most?',
      'q_FR': '10. Quel sujet d’avenir pique le plus votre curiosité ?',
      'opts': [
        {'group': 'UNI', 'riasec': 'I', 'AR': 'التقنية والبرمجة والهندسة والعلوم والطب والصيدلة', 'EN': 'Tech, coding, engineering, sciences, medicine, and pharmacy', 'FR': 'Tech, code, ingénierie, sciences, médecine et pharmacie'},
        {'group': 'UNI', 'riasec': 'E', 'AR': 'ريادة الأعمال والتمويل والأسواق والإدارة والقانون', 'EN': 'Entrepreneurship, finance, markets, management, and law', 'FR': 'Entrepreneuriat, finance, marchés, gestion et droit'},
        {'group': 'CRAFT', 'riasec': 'R', 'AR': 'الزراعة العملية والبيئة والحرف والصناعات التطبيقية', 'EN': 'Practical agriculture, environment, crafts, and applied trades', 'FR': 'Agriculture pratique, environnement, métiers et pratique'},
      ],
    },
    {
      'q_AR': '11. كيف تفضّل التعامل مع الأشياء الملموسة؟',
      'q_EN': '11. How do you prefer dealing with tangible objects?',
      'q_FR': '11. Comment préférez-vous traiter des objets concrets ?',
      'opts': [
        {'group': 'CRAFT', 'riasec': 'R', 'AR': 'أحب فحصها وتركيبها وتعديلها والعمل بها مباشرة', 'EN': 'Inspecting, assembling, adjusting, and working with them directly', 'FR': 'Examiner, assembler, ajuster et utiliser directement'},
        {'group': 'CRAFT', 'riasec': 'A', 'AR': 'أحب تنسيق ألوانها وشكلها وخياطتها أو إخراجها بصورة جمالية أو حرفية', 'EN': 'Styling, tailoring, or shaping them artistically or craft-wise', 'FR': 'Harmoniser formes, couleurs, couture ou artisanat'},
        {'group': 'UNI', 'riasec': 'C', 'AR': 'أحب جردها وتصنيفها وتوثيق بياناتها وتنظيم مخزونها', 'EN': 'Cataloging, classifying, documenting data, and organizing stock', 'FR': 'Inventorier, classer, documenter et organiser le stock'},
      ],
    },
    {
      'q_AR': '12. ما مدى ارتياحك للحديث والعرض أمام الآخرين؟',
      'q_EN': '12. How comfortable are you speaking and presenting?',
      'q_FR': '12. Êtes-vous à l’aise pour parler et présenter ?',
      'opts': [
        {'group': 'UNI', 'riasec': 'E', 'AR': 'أستمتع بعرض الأفكار وإقناع الآخرين وقيادة النقاش', 'EN': 'Enjoy pitching ideas, persuading others, and leading discussions', 'FR': 'Aimer présenter idées, convaincre et animer'},
        {'group': 'UNI', 'riasec': 'S', 'AR': 'أفضّل الحوار الداعم والشرح الودي ومساعدة من يسأل', 'EN': 'Prefer supportive dialogue, friendly explanation, and helping', 'FR': 'Préférer échange bienveillant, explication et entraide'},
        {'group': 'UNI', 'riasec': 'I', 'AR': 'أفضّل أن يكون حديثي مبنياً على تحليل وأدلة واضحة ومحددة', 'EN': 'Prefer remarks focused on clear analysis and evidence', 'FR': 'Préférer s’appuyer sur analyse et preuves précises'},
      ],
    },
    {
      'q_AR': '13. أي نمط من النجاح تراه أقرب لطموحك؟',
      'q_EN': '13. Which style of success feels closest to your ambition?',
      'q_FR': '13. Quel type de réussite correspond à votre ambition ?',
      'opts': [
        {'group': 'UNI', 'riasec': 'E', 'AR': 'بناء مشروع أو إدارة فريق أو تحقيق أثر إداري أو اقتصادي أو قانوني', 'EN': 'Building a venture, leading a team, or business/legal impact', 'FR': 'Créer projet, diriger équipe ou impact gestion/droit'},
        {'group': 'UNI', 'riasec': 'I', 'AR': 'إتقان مجال علمي أو تقني أو هندسي أو صحي متقدم', 'EN': 'Mastering an advanced science, tech, engineering, or health field', 'FR': 'Maîtriser domaine scientifique, technique, ingénierie ou santé'},
        {'group': 'CRAFT', 'riasec': 'R', 'AR': 'إتقان حرفة أو مهنة تطبيقية أو زراعية والاعتماد على مهارتي العملية', 'EN': 'Mastering a craft, practical trade, or farming by skill', 'FR': 'Maîtriser métier, pratique ou agriculture par savoir-faire'},
      ],
    },
    {
      'q_AR': '14. كيف تتعامل مع التفاصيل الإجرائية والنظامية؟',
      'q_EN': '14. How do you handle procedural and regulatory details?',
      'q_FR': '14. Comment gérez-vous les détails procéduraux ?',
      'opts': [
        {'group': 'UNI', 'riasec': 'C', 'AR': 'ألتزم بها بدقة لأنها تحفظ النظام وتمنع الأخطاء والمخالفات', 'EN': 'Follow carefully because they preserve order and prevent errors', 'FR': 'Suivre rigoureusement pour préserver l’ordre et éviter erreurs'},
        {'group': 'UNI', 'riasec': 'S', 'AR': 'أحرص أن تكون واضحة ومفهومة ومفيدة للناس في تعاملاتهم', 'EN': 'Ensure they are clear, understandable, and helpful to people', 'FR': 'Veiller à ce qu’elles soient claires et utiles pour chacun'},
        {'group': 'CRAFT', 'riasec': 'A', 'AR': 'أفضّل المرونة والابتكار مع الالتزام بالحد الأدنى الضروري للسلامة', 'EN': 'Prefer flexibility and creativity while keeping safety limits', 'FR': 'Préférer souplesse et créativité en gardant la sécurité'},
      ],
    },
    {
      'q_AR': '15. ما الخلاصة الأقرب لميولك في اختبار هولاند؟',
      'q_EN': '15. Which summary fits your Holland profile best?',
      'q_FR': '15. Quelle synthèse reflète le mieux votre profil Holland ?',
      'opts': [
        {'group': 'UNI', 'riasec': 'I', 'AR': 'يميل نحو الاستكشاف والتحليل والعلوم والتقنية والهندسة والصحة', 'EN': 'Leans toward inquiry, analysis, science, tech, engineering, and health', 'FR': 'Plutôt orienté recherche, analyse, sciences, tech et santé'},
        {'group': 'UNI', 'riasec': 'E', 'AR': 'يميل نحو الإدارة والأعمال والتسويق والقانون والتنظيم والتواصل', 'EN': 'Leans toward business, management, marketing, law, order, and people', 'FR': 'Plutôt orienté gestion, commerce, marketing, droit et relationnel'},
        {'group': 'CRAFT', 'riasec': 'R', 'AR': 'يميل نحو التطبيق العملي والحرف والنجارة والكهرباء والسباكة والخياطة والزراعة', 'EN': 'Leans toward hands-on practice, crafts, carpentry, wiring, plumbing, and farming', 'FR': 'Plutôt orienté pratique, métiers, menuiserie, électricité et agriculture'},
      ],
    },
  ];

  static const List quiz3Questions = [
    {
      'q_AR': '1. بعد يوم دراسي أو عملي حافل، كيف تستعيد طاقتك؟',
      'q_EN': '1. After a busy study or work day, how do you recharge?',
      'q_FR': '1. Après une journée chargée, comment rechargez-vous ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'E / T', 'AR': 'أحب التفاعل ومراجعة إنجازاتي والتخطيط للخطوة التالية', 'EN': 'Interacting, reviewing accomplishments, and planning next steps', 'FR': 'Échanger, revoir mes progrès et planifier la suite'},
        {'group': 'UNI', 'val': 'AUTONOMY', 'mbti': 'I / N', 'AR': 'أفضّل هدوءاً خاصاً لتأمل أفكاري واستكشاف اهتماماتي بحرية', 'EN': 'Quiet time alone to reflect on ideas and explore freely', 'FR': 'Un temps calme pour réfléchir à mes idées en liberté'},
        {'group': 'CRAFT', 'val': 'STABILITY', 'mbti': 'S / J', 'AR': 'أرتاح لروتين هادئ ومرتب أو عمل عملي بسيط يجدد نشاطي', 'EN': 'Calm, orderly routine or simple practical activity refreshes me', 'FR': 'Routine calme et ordonnée ou geste pratique simple'},
      ],
    },
    {
      'q_AR': '2. عند تكوين رأي أو قرار، ما الذي يغلب عليك غالباً؟',
      'q_EN': '2. When forming a decision, what usually guides you more?',
      'q_FR': '2. Lors d’une décision, qu’est-ce qui vous guide le plus ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'T / J', 'AR': 'المنطق والمعايير والنتائج العملية والوضوح في الوصول للهدف', 'EN': 'Logic, criteria, practical results, and clarity toward the goal', 'FR': 'La logique, les critères, les résultats concrets et la clarté'},
        {'group': 'UNI', 'val': 'AUTONOMY', 'mbti': 'N / P', 'AR': 'الرؤية المستقبلية والاحتمالات الجديدة والمرونة في اكتشاف الحلول', 'EN': 'Future vision, new possibilities, and flexibility exploring solutions', 'FR': 'Vision d’avenir, nouvelles pistes et souplesse d’exploration'},
        {'group': 'CRAFT', 'val': 'STABILITY', 'mbti': 'S / F', 'AR': 'الواقع المباشر والالتزام بالمسؤولية ومراعاة أثر القرار على الناس والعمل', 'EN': 'Direct reality, responsibility, and care for people and work', 'FR': 'Le concret, responsabilité et impact humain et pratique'},
      ],
    },
    {
      'q_AR': '3. أي قيمة مهنية تعتبرها الأهم بالنسبة لك في العمل المستقبلي؟',
      'q_EN': '3. Which work value matters most for your future career?',
      'q_FR': '3. Quelle valeur professionnelle jugez-vous prioritaire ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'E / T', 'AR': 'قيمة الإنجاز والتقدم والنمو والتميز وتحقيق نتائج واضحة', 'EN': 'Value of achievement, advancement, growth, and measurable results', 'FR': 'Valeur d’accomplissement, progression et résultats tangibles'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'N / P', 'AR': 'قيمة الاستقلالية والإبداع والعمل الحر أو الحرفي والتطبيقي المرن', 'EN': 'Value of autonomy, creativity, and flexible craft or practical work', 'FR': 'Valeur d’autonomie, créativité et pratique souple ou artisanale'},
        {'group': 'UNI', 'val': 'STABILITY', 'mbti': 'S / J', 'AR': 'قيمة الاستقرار والأمان الوظيفي والنظام والخدمة الموثوقة', 'EN': 'Value of stability, security, clear structure, and reliable service', 'FR': 'Valeur de stabilité, sécurité, cadre clair et service fiable'},
      ],
    },
    {
      'q_AR': '4. كيف تتعامل مع الجداول والمواعيد النهائية؟',
      'q_EN': '4. How do you handle schedules and deadlines?',
      'q_FR': '4. Comment gérez-vous plannings et échéances ?',
      'opts': [
        {'group': 'UNI', 'val': 'STABILITY', 'mbti': 'J', 'AR': 'أفضّل تحديد خطة ومواعيد مبكرة وإنهاء المهام بانتظام قبل الموعد', 'EN': 'Prefer early plans and deadlines and finishing ahead of time', 'FR': 'Préférer plan et échéances claires et avancer régulièrement'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'P', 'AR': 'أفضّل مرونة أكبر وتكيّفاً مع سير العمل والتجربة دون قيود صارمة زائدة', 'EN': 'Prefer more flexibility adapting with the work and testing', 'FR': 'Préférer souplesse et adaptation selon l’avancement'},
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'T / J', 'AR': 'أركّز على إنجاز الأهم أولاً بكفاءة عالية وجودة واضحة', 'EN': 'Focus on completing top priorities first with high efficiency', 'FR': 'Prioriser l’essentiel avec efficacité et qualité'},
      ],
    },
    {
      'q_AR': '5. عند تعلم مهارة جديدة، ماذا تفضل أن تركز عليه؟',
      'q_EN': '5. When learning a new skill, what do you focus on?',
      'q_FR': '5. En apprenant une compétence, sur quoi vous concentrez-vous ?',
      'opts': [
        {'group': 'CRAFT', 'val': 'STABILITY', 'mbti': 'S', 'AR': 'الحقائق والخطوات المباشرة والتطبيق العملي خطوة بعد خطوة', 'EN': 'Concrete facts, direct steps, and step-by-step practice', 'FR': 'Faits concrets, étapes directes et mise en pratique'},
        {'group': 'UNI', 'val': 'AUTONOMY', 'mbti': 'N', 'AR': 'المفاهيم والروابط العامة والأفكار الجديدة وكيف تتطور مستقبلاً', 'EN': 'Concepts, big-picture connections, new ideas, and future potential', 'FR': 'Concepts, liens globaux, idées nouvelles et potentiel'},
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'T', 'AR': 'كيف أتقنها بسرعة وكفاءة وأستخدمها في حل مشكلات واقعية', 'EN': 'How to master it efficiently and solve real problems', 'FR': 'Comment la maîtriser pour résoudre des problèmes concrets'},
      ],
    },
    {
      'q_AR': '6. في المواقف التي تحتاج حسماً، كيف تتصرف؟',
      'q_EN': '6. In situations requiring a firm call, how do you act?',
      'q_FR': '6. Face à une situation exigeant une décision nette, comment agissez-vous ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'T', 'AR': 'أزن المعطيات بموضوعية وأتخذ القرار الأنسب للنتيجة والنظام', 'EN': 'Weigh facts objectively and make the best decision for outcome', 'FR': 'Peser objectivement les faits et choisir la meilleure issue'},
        {'group': 'UNI', 'val': 'STABILITY', 'mbti': 'F', 'AR': 'أوازن بين المنطق ومراعاة الناس والاحترام والانسجام في الفريق', 'EN': 'Balance logic with care for people, respect, and harmony', 'FR': 'Équilibrer logique, attention aux personnes et cohésion'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'P', 'AR': 'أجرّب الحل العملي الأنسب وأبقي الباب مفتوحاً للتطوير إذا لزم', 'EN': 'Test the practical option and stay open to refining it', 'FR': 'Tester l’option pratique et rester ouvert à l’ajustement'},
      ],
    },
    {
      'q_AR': '7. ما الذي يجعلك تشعر أن وقتك في الدراسة أو العمل له معنى؟',
      'q_EN': '7. What makes your study or work time feel meaningful?',
      'q_FR': '7. Qu’est-ce qui donne du sens à votre temps d’étude ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'ACHIEVEMENT', 'AR': 'التقدم الواضح وإتقان مهارة أو تخصص يفتح لي آفاقاً جيدة', 'EN': 'Clear progress and mastering a field that opens real doors', 'FR': 'Progression nette et maîtrise d’un domaine porteur'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'AUTONOMY', 'AR': 'الابتكار والعمل بروح مستقلة أو في حرفة وصنعة أحبها', 'EN': 'Creating and working with independence or in a craft I like', 'FR': 'Créer et travailler avec autonomie ou dans un métier aimé'},
        {'group': 'UNI', 'val': 'STABILITY', 'mbti': 'STABILITY', 'AR': 'المساهمة المفيدة والموثوقة في بيئة مستقرة ومنظمة تخدم الناس', 'EN': 'Making reliable, useful contributions in a stable setting', 'FR': 'Contribuer de façon fiable dans un cadre stable'},
      ],
    },
    {
      'q_AR': '8. كيف تفضّل أن يراك الآخرون في عملك أو دراستك؟',
      'q_EN': '8. How do you prefer others to see you in study or work?',
      'q_FR': '8. Comment souhaitez-vous que l’on vous perçoive ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'E / T', 'AR': 'شخصاً منجزاً ومبادراً وقادراً على التحليل وإدارة المسؤوليات', 'EN': 'Accomplished, proactive, and capable of analysis and responsibility', 'FR': 'Réalisateur, proactif et capable d’analyse et responsabilité'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'I / N', 'AR': 'شخصاً مبتكراً ومستقلاً وصاحب فكرة أو مهارة خاصة متميزة', 'EN': 'Innovative, independent, and someone with a distinct idea or skill', 'FR': 'Créatif, autonome et porteur d’une idée ou savoir-faire propre'},
        {'group': 'CRAFT', 'val': 'STABILITY', 'mbti': 'S / J', 'AR': 'شخصاً يعتمد عليه في الإتقان والالتزام والعمل العملي المنضبط', 'EN': 'Dependable in thoroughness, commitment, and disciplined execution', 'FR': 'Fiable dans la rigueur, l’engagement et l’exécution concrète'},
      ],
    },
    {
      'q_AR': '9. عندما تواجه ضغطاً أو كثافة في المهام، كيف تتصرف؟',
      'q_EN': '9. When facing pressure or heavy workload, how do you cope?',
      'q_FR': '9. Face à la pression ou une charge importante, que faites-vous ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'T / J', 'AR': 'أرتّب الأولويات وأركّز على إنهاء المطلوب خطوة بعد خطوة', 'EN': 'Prioritize tasks and focus on finishing step by step', 'FR': 'Hiérarchiser les priorités et avancer méthodiquement'},
        {'group': 'UNI', 'val': 'STABILITY', 'mbti': 'S / F', 'AR': 'أحافظ على هدوئي وأتمسك بالخطوات المعتادة والواضحة وأطلب العون', 'EN': 'Stay calm, stick to clear steps, and ask for help if needed', 'FR': 'Garder mon calme, suivre des repères clairs et demander aide'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'N / P', 'AR': 'أبحث عن طريقة أسرع وأبسط لأداء المهمة دون تعقيد زائد', 'EN': 'Look for a faster, simpler way without extra friction', 'FR': 'Chercher une façon plus simple et fluide'},
      ],
    },
    {
      'q_AR': '10. ما مدى أهمية التوازن بين الدخل والراحة النفسية والرضا المهني؟',
      'q_EN': '10. How important is balance among income, peace, and satisfaction?',
      'q_FR': '10. Quelle place pour l’équilibre revenu, sérénité et satisfaction ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'ACHIEVEMENT', 'AR': 'مهم جداً وأربطه بالتطور المهني والفرص والنجاح المستمر', 'EN': 'Very important, tied to career growth and steady progress', 'FR': 'Très important, lié à l’évolution professionnelle'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'AUTONOMY', 'AR': 'مهم جداً وأفضّل مساراً يمنحني حرية أكبر وانسجاماً مع ميولي', 'EN': 'Very important, favoring greater freedom and personal fit', 'FR': 'Très important, en privilégiant liberté et accord personnel'},
        {'group': 'UNI', 'val': 'STABILITY', 'mbti': 'STABILITY', 'AR': 'مهم جداً وأقدّر الاستقرار والوضوح والبيئة العملية المريحة والآمنة', 'EN': 'Very important, valuing stability, clarity, and a safe setting', 'FR': 'Très important, avec goût pour stabilité et clarté'},
      ],
    },
    {
      'q_AR': '11. في اختيار التخصص أو المسار، ما الذي يقلقك أكثر؟',
      'q_EN': '11. When choosing a major or pathway, what worries you most?',
      'q_FR': '11. Lors du choix d’une filière ou voie, qu’est-ce qui inquiète ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'ACHIEVEMENT', 'AR': 'أن أختار مساراً لا يناسب قدراتي أو يحدّ من فرص تطوري', 'EN': 'Choosing a path that does not fit abilities or limits growth', 'FR': 'Choisir une voie peu adaptée ou limitant l’évolution'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'AUTONOMY', 'AR': 'أن أُجبر على مسار جامد لا يوافق شخصيتي أو موهبتي الفعلية', 'EN': 'Being pushed into a rigid path not matching personality or talent', 'FR': 'Être enfermé dans un cadre rigide éloigné de mon profil'},
        {'group': 'UNI', 'val': 'STABILITY', 'mbti': 'STABILITY', 'AR': 'عدم وضوح الخطوات أو التسرع دون دراسة واقعية للخيارات', 'EN': 'Unclear steps or rushing without realistic exploration', 'FR': 'Manque de repères ou précipitation sans réflexion'},
      ],
    },
    {
      'q_AR': '12. كيف تفضّل تلقي التعليمات أو التوجيه؟',
      'q_EN': '12. How do you prefer receiving instructions or guidance?',
      'q_FR': '12. Comment préférez-vous recevoir consignes ou conseils ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'T / J', 'AR': 'أهداف واضحة ومعايير نجاح محددة لأتمكن من قياس تقدمي', 'EN': 'Clear goals and success criteria to measure progress', 'FR': 'Objectifs clairs et critères pour mesurer les progrès'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'N / P', 'AR': 'إطار عام يترك لي مساحة للفهم والتجربة والابتكار بطريقتي', 'EN': 'General frame leaving room to understand, test, and innovate', 'FR': 'Cadre général laissant place à l’essai et l’initiative'},
        {'group': 'CRAFT', 'val': 'STABILITY', 'mbti': 'S / F', 'AR': 'شرح واضح ومباشر ومثال عملي يجنّبني اللبس والخطأ', 'EN': 'Clear, direct explanation and practical example to avoid confusion', 'FR': 'Explication claire et exemple concret pour éviter l’erreur'},
      ],
    },
    {
      'q_AR': '13. أي جملة تعبّر عن أسلوبك في التفكير؟',
      'q_EN': '13. Which statement best describes your thinking style?',
      'q_FR': '13. Quelle phrase décrit le mieux votre façon de penser ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'T', 'AR': 'أبحث عن السبب والمنطق والمقارنة الموضوعية قبل الحكم', 'EN': 'Look for cause, logic, and objective comparison before judging', 'FR': 'Chercher logique, causes et comparer objectivement'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'N', 'AR': 'أربط الأفكار ببعضها وأتخيل كيف يمكن تطويرها أو تطبيقها بشكل جديد', 'EN': 'Connect ideas and imagine developing or applying them freshly', 'FR': 'Relier les idées et imaginer de nouvelles applications'},
        {'group': 'CRAFT', 'val': 'STABILITY', 'mbti': 'S', 'AR': 'أعتمد على الملاحظة الواقعية والخبرة المباشرة والخطوات الملموسة', 'EN': 'Rely on realistic observation, direct experience, and concrete steps', 'FR': 'S’appuyer sur observation concrète, expérience et faits'},
      ],
    },
    {
      'q_AR': '14. ما دور القيم المهنية في اختيار المسار الجامعي أو الحرفي؟',
      'q_EN': '14. What role do work values play in choosing a path?',
      'q_FR': '14. Quel rôle jouent les valeurs dans le choix d’une voie ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'ACHIEVEMENT', 'AR': 'تساعدني على اختيار مسار يتوافق مع طموحي وقدرتي على الاستمرار', 'EN': 'Helps pick a path matching ambition and sustained effort', 'FR': 'Aide à choisir une voie en phase avec ambition et persévérance'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'AUTONOMY', 'AR': 'تساعدني على الجمع بين ما أحب وما أتقن في الدراسة أو الحرفة والعمل', 'EN': 'Helps align what I enjoy and do well in study, craft, or work', 'FR': 'Aide à relier ce que j’aime et sais faire en études ou pratique'},
        {'group': 'UNI', 'val': 'STABILITY', 'mbti': 'STABILITY', 'AR': 'تساعدني على بناء قرار متوازن يحترم الواقع والظروف', 'EN': 'Helps build a balanced choice grounded in reality', 'FR': 'Aide à bâtir un choix équilibré et réaliste'},
      ],
    },
    {
      'q_AR': '15. ما الخطوة الأنسب بعد قراءة ملخص شخصيتك وقيمك؟',
      'q_EN': '15. What is the best next step after reading your summary?',
      'q_FR': '15. Quelle est la meilleure étape après le bilan ?',
      'opts': [
        {'group': 'UNI', 'val': 'ACHIEVEMENT', 'mbti': 'ACHIEVEMENT', 'AR': 'استعراض التخصصات الجامعية المرتبطة وقراءة المهارات والخطوات', 'EN': 'Review matching university majors and skills/steps', 'FR': 'Consulter filières universitaires associées et étapes'},
        {'group': 'CRAFT', 'val': 'AUTONOMY', 'mbti': 'AUTONOMY', 'AR': 'استعراض المسارات الحرفية والعملية والزراعية وتجربة خطوة آمنة', 'EN': 'Review craft, practical, and farming paths and try a safe step', 'FR': 'Consulter parcours pratiques ou agricoles et tester en sécurité'},
        {'group': 'UNI', 'val': 'STABILITY', 'mbti': 'STABILITY', 'AR': 'مناقشة النتيجة الاسترشادية مع الأسرة أو المرشد والاطلاع على الكتب', 'EN': 'Discuss guidance result with family or advisor and explore library', 'FR': 'Échanger sur ce résultat avec famille ou conseiller et lire'},
      ],
    },
  ];

  List _questionsForQuiz(int qIndex) {
    if (qIndex == 1) return quiz1Questions;
    if (qIndex == 2) return quiz2Questions;
    if (qIndex == 3) return quiz3Questions;
    return quiz0Questions;
  }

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

  String _capabilityLabel(String cap) {
    if (cap == 'TECHNICAL') return _t('capTechnical');
    if (cap == 'CRAFT') return _t('capCraft');
    return _t('capAnalytical');
  }

  String _riasecLabel(String code) {
    if (code == 'I') return _t('riasecI');
    if (code == 'A') return _t('riasecA');
    if (code == 'S') return _t('riasecS');
    if (code == 'E') return _t('riasecE');
    if (code == 'C') return _t('riasecC');
    return _t('riasecR');
  }

  String _valueLabel(String code) {
    if (code == 'AUTONOMY') return _t('valAutonomy');
    if (code == 'STABILITY') return _t('valStability');
    return _t('valAchievement');
  }

  String _optionHint(Map m, String kind) {
    if (kind == 'RIASEC') {
      return _riasecLabel((m['riasec'] ?? 'R').toString());
    }
    if (kind == 'VALUES') {
      final v = _valueLabel((m['val'] ?? 'ACHIEVEMENT').toString());
      final mbti = (m['mbti'] ?? '').toString();
      return mbti.isEmpty ? v : '$v • MBTI: $mbti';
    }
    return _capabilityLabel((m['cap'] ?? 'ANALYTICAL').toString());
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
                            activeQuiz = null;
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
                              activeQuiz = null;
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
    if (activeQuiz != null) {
      final qIdx = activeQuiz!;
      final quizMeta = quizzes[qIdx];
      final kind = (quizMeta['kind'] ?? 'CAP').toString();
      final qList = _questionsForQuiz(qIdx);
      final count = qList.length;

      if (step < count) {
        final currentQ = qList[step];
        final qText = _field(currentQ, 'q');
        final opts = (currentQ['opts'] as List?) ?? [];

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
                      _field(quizMeta, 'title'),
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _t('quizGuide'),
                      style: const TextStyle(fontSize: 13),
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(value: (step + 1) / count),
                    const SizedBox(height: 14),
                    Text(
                      qText,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...opts.map((o) {
                      final m = o is Map ? o : {};
                      final optLabel = _field(m, '');
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                answers.add({
                                  'group': (m['group'] ?? 'UNI').toString(),
                                  'cap': (m['cap'] ?? 'ANALYTICAL').toString(),
                                  'riasec': (m['riasec'] ?? 'R').toString(),
                                  'val': (m['val'] ?? 'ACHIEVEMENT').toString(),
                                  'mbti': (m['mbti'] ?? '').toString(),
                                });
                                step++;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    optLabel,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _optionHint(m, kind),
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children: [
                        if (step > 0)
                          OutlinedButton(
                            onPressed: () {
                              setState(() {
                                answers.removeLast();
                                step--;
                              });
                            },
                            child: Text(_t('undoStep')),
                          ),
                        TextButton(
                          onPressed: () => setState(() => activeQuiz = null),
                          child: Text(_t('backQuizzes')),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      } else {
        int uniCount = 0;
        int craftCount = 0;
        int analyticalCount = 0;
        int technicalCount = 0;
        int craftCapCount = 0;

        final Map<String, int> riasecCounts = {
          'R': 0,
          'I': 0,
          'A': 0,
          'S': 0,
          'E': 0,
          'C': 0,
        };
        final Map<String, int> valCounts = {
          'ACHIEVEMENT': 0,
          'AUTONOMY': 0,
          'STABILITY': 0,
        };

        for (final a in answers) {
          final m = a is Map ? a : {};
          final g = (m['group'] ?? '').toString();
          final c = (m['cap'] ?? '').toString();
          final rCode = (m['riasec'] ?? 'R').toString();
          final vCode = (m['val'] ?? 'ACHIEVEMENT').toString();

          if (g == 'UNI') {
            uniCount++;
          } else if (g == 'CRAFT') {
            craftCount++;
          }
          if (c == 'TECHNICAL') {
            technicalCount++;
          } else if (c == 'CRAFT') {
            craftCapCount++;
          } else {
            analyticalCount++;
          }
          if (riasecCounts.containsKey(rCode)) {
            riasecCounts[rCode] = (riasecCounts[rCode] ?? 0) + 1;
          }
          if (valCounts.containsKey(vCode)) {
            valCounts[vCode] = (valCounts[vCode] ?? 0) + 1;
          }
        }

        final suggestedGroup = uniCount >= craftCount ? 'UNI' : 'CRAFT';
        final summaryLine = lang == 'EN'
            ? 'Suggested pathway: ${_groupLabel(suggestedGroup)} (${_t('grpUni')}: $uniCount | ${_t('grpCraft')}: $craftCount)'
            : lang == 'FR'
                ? 'Parcours suggéré : ${_groupLabel(suggestedGroup)} (${_t('grpUni')} : $uniCount | ${_t('grpCraft')} : $craftCount)'
                : 'المسار المقترح بحسب إجاباتك: ${_groupLabel(suggestedGroup)} (${_t('grpUni')}: $uniCount | ${_t('grpCraft')}: $craftCount)';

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
                      _field(quizMeta, 'title'),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _t('resultTitle'),
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      summaryLine,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (kind == 'RIASEC') ...[
                      for (final code in ['R', 'I', 'A', 'S', 'E', 'C'])
                        Text('• ${_riasecLabel(code)}: ${riasecCounts[code]} / $count'),
                    ] else if (kind == 'VALUES') ...[
                      for (final vCode in ['ACHIEVEMENT', 'AUTONOMY', 'STABILITY'])
                        Text('• ${_valueLabel(vCode)}: ${valCounts[vCode]} / $count'),
                    ] else ...[
                      Text('• ${_t('capAnalytical')}: $analyticalCount / $count'),
                      Text('• ${_t('capTechnical')}: $technicalCount / $count'),
                      Text('• ${_t('capCraft')}: $craftCapCount / $count'),
                    ],
                    const SizedBox(height: 10),
                    Text(
                      _t('resultNote'),
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF78350F),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              selectedGroup = suggestedGroup;
                              currentTab = 0;
                              activeQuiz = null;
                            });
                          },
                          child: Text(_t('showTracks')),
                        ),
                        OutlinedButton(
                          onPressed: () {
                            setState(() {
                              step = 0;
                              answers.clear();
                            });
                          },
                          child: Text(_t('retake')),
                        ),
                        TextButton(
                          onPressed: () => setState(() => activeQuiz = null),
                          child: Text(_t('backQuizzes')),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }
    }

    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: quizzes.length,
      itemBuilder: (context, index) {
        final q = quizzes[index];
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
              child: Text(_field(q, 'desc')),
            ),
            trailing: ElevatedButton(
              onPressed: () {
                setState(() {
                  activeQuiz = index;
                  step = 0;
                  answers.clear();
                });
              },
              child: Text(_t('start')),
            ),
          ),
        );
      },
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
