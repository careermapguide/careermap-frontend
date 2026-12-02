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
      'text_AR':
          'يساعد الدليل على مقارنة التخصصات الجامعية والمسارات الحرفية والعملية بوضوح.',
      'text_EN':
          'Helps compare university majors and practical/craft pathways clearly.',
      'text_FR':
          'Aide à comparer clairement les filières universitaires et les parcours pratiques.',
    },
    {
      'role': 'PARENT',
      'author_AR': 'ولي أمر',
      'author_EN': 'Parent',
      'author_FR': 'Parent',
      'text_AR':
          'تنويه أن النتائج استرشادية وليست مضمونة بنسبة 100% خطوة واقعية ومهمة للأسرة.',
      'text_EN':
          'Clarifying that results are guidance only and not 100% guaranteed is practical for families.',
      'text_FR':
          'Préciser que les résultats sont indicatifs et non garantis à 100 % est utile pour les familles.',
    },
    {
      'role': 'UNIVERSITY',
      'author_AR': 'إرشاد أكاديمي',
      'author_EN': 'Academic Guidance',
      'author_FR': 'Orientation académique',
      'text_AR':
          'الربط بين التخصصات والاختبارات الثلاثة والكتب والمصادر يخدم الطلبة في بداية القرار.',
      'text_EN':
          'Connecting tracks, the three 20-question quizzes, books, and sources supports early exploration.',
      'text_FR':
          'Relier les parcours, les trois tests de 20 questions, les livres et les sources aide à l’orientation.',
    },
  ];

  static const Map ui = {
    'AR': {
      'title': 'CareerMap | مساري واضح',
      'disclaimer':
          'تنويه: النتائج استرشادية لمساعدة الطالب وليست مضمونة أو صحيحة بنسبة 100% بسبب احتمال سوء فهم الأسئلة أو عدم دقة الإجابات.',
      'tab0': 'التخصصات والمسارات',
      'tab1': 'الاختبارات (3 × 20)',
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
      'toQuiz': 'انتقل إلى الاختبارات',
      'start': 'بدء',
      'backQuizzes': 'العودة إلى قائمة الاختبارات',
      'resultTitle': 'نتيجة الاختبار (استرشادية وليست مضمونة بنسبة 100%)',
      'resultNote':
          'تنويه: قد تتأثر النتيجة بنسبة خطأ بسبب سوء فهم الأسئلة أو اختيار إجابات غير دقيقة، وهي أداة مساعدة للاستكشاف وليست ضماناً قطعياً.',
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
      'refs':
          'المصادر: يستند التنظيم الاسترشادي للتخصصات والاختبارات إلى أطر إرشاد مهني عامة منها نموذج هولاند (RIASEC)، ومفاهيم استكشاف المهن (O*NET)، ومعايير الإرشاد المهني (NCDA)، مع التمييز بين الدراسة الجامعية والمسارات الحرفية والعملية.',
    },
    'EN': {
      'title': 'CareerMap | Clear Pathway',
      'disclaimer':
          'Disclaimer: Results are for student guidance only and are not 100% guaranteed or accurate due to potential misunderstanding of questions or imprecise answers.',
      'tab0': 'Majors & Pathways',
      'tab1': 'Quizzes (3 × 20)',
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
      'toQuiz': 'Go to Quizzes',
      'start': 'Start',
      'backQuizzes': 'Back to Quizzes',
      'resultTitle': 'Quiz Result (Guidance Only — Not 100% Guaranteed)',
      'resultNote':
          'Disclaimer: Results may include error due to misunderstanding questions or imprecise choices, and serve as an exploratory aid rather than a guarantee.',
      'showTracks': 'View Matching Majors & Pathways',
      'retake': 'Retake Quiz',
      'shelfAll': 'All',
      'shelfDev': 'Personal Growth',
      'shelfFin': 'Financial Literacy',
      'shelfCom': 'Communication',
      'commTitle':
          'Students, Parents & Universities Comments (Moderated & Filtered)',
      'roleStudent': 'Student',
      'roleParent': 'Parent',
      'roleUni': 'University',
      'authorHint': 'Name or University Name (Optional)',
      'commentHint':
          'Write your comment (profanity, links, and phone numbers blocked)',
      'send': 'Post Comment',
      'errShort': 'Please write a clear comment of at least 8 characters.',
      'errLink': 'Comment blocked because it contains links or phone numbers.',
      'errBad': 'Comment blocked due to inappropriate language.',
      'posted': 'Comment published after passing safety checks.',
      'refs':
          'Sources: Guidance structure draws on general career frameworks including Holland (RIASEC), O*NET occupational exploration concepts, and NCDA career counseling standards, distinguishing university study from craft and practical pathways.',
    },
    'FR': {
      'title': 'CareerMap | Parcours Clair',
      'disclaimer':
          'Avertissement : Les résultats sont purement indicatifs pour aider l’étudiant et ne sont pas garantis ni exacts à 100 % en raison d’une mauvaise compréhension des questions ou de réponses imprécises.',
      'tab0': 'Filières & Parcours',
      'tab1': 'Tests (3 × 20)',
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
      'toQuiz': 'Aller aux tests',
      'start': 'Commencer',
      'backQuizzes': 'Retour aux tests',
      'resultTitle': 'Résultat du test (Indicatif — Non garanti à 100 %)',
      'resultNote':
          'Avertissement : Le résultat peut comporter une marge d’erreur due à l’interprétation des questions ou à des réponses imprécises ; il sert d’aide à l’orientation.',
      'showTracks': 'Voir les filières ou parcours associés',
      'retake': 'Refaire le test',
      'shelfAll': 'Tous',
      'shelfDev': 'Développement personnel',
      'shelfFin': 'Éducation financière',
      'shelfCom': 'Communication',
      'commTitle':
          'Commentaires Étudiants, Parents & Universités (Modérés et filtrés)',
      'roleStudent': 'Étudiant',
      'roleParent': 'Parent',
      'roleUni': 'Université',
      'authorHint': 'Nom ou Université (Optionnel)',
      'commentHint':
          'Écrivez votre commentaire (insultes, liens et numéros bloqués)',
      'send': 'Publier le commentaire',
      'errShort':
          'Veuillez écrire un commentaire clair d’au moins 8 caractères.',
      'errLink':
          'Commentaire bloqué car il contient des liens ou des numéros de téléphone.',
      'errBad': 'Commentaire bloqué en raison d’un langage inapproprié.',
      'posted': 'Commentaire publié après contrôle de sécurité.',
      'refs':
          'Sources : L’organisation indicative s’appuie sur des cadres généraux d’orientation incluant le modèle de Holland (RIASEC), les concepts d’exploration d’O*NET et les standards de la NCDA, en distinguant études universitaires et voies pratiques/métiers.',
    },
  };

  static const List tracks = [
    {
      'group': 'UNI',
      'title_AR': 'إدارة الأعمال، المحاسبة، التمويل، والتسويق',
      'title_EN': 'Business Administration, Accounting, Finance & Marketing',
      'title_FR': 'Administration des affaires, Comptabilité, Finance & Marketing',
      'desc_AR':
          'تنظيم المؤسسات واتخاذ القرار الإداري، القوائم المالية والتدقيق، الاستثمار وإدارة المخاطر، وفهم الأسواق وسلوك المستهلك.',
      'desc_EN':
          'Organizing institutions and managerial decisions, financial statements and auditing, investing and risk management, and understanding markets and consumer behavior.',
      'desc_FR':
          'Organisation des institutions et décisions de gestion, états financiers et audit, investissement et gestion des risques, marchés et comportement client.',
      'skills_AR':
          'التحليل الرقمي، التنظيم والتخطيط، التواصل المهني، والعمل الجماعي.',
      'skills_EN':
          'Numerical analysis, organization and planning, professional communication, and teamwork.',
      'skills_FR':
          'Analyse chiffrée, organisation et planification, communication professionnelle et travail d’équipe.',
      'steps_AR':
          'مراجعة أساسيات المحاسبة والاقتصاد، متابعة تقارير الأعمال، وتجربة إعداد ميزانية بسيطة.',
      'steps_EN':
          'Review accounting and economics basics, follow business reports, and practice building a simple budget.',
      'steps_FR':
          'Réviser les bases de comptabilité et d’économie, suivre l’actualité économique et créer un budget simple.',
    },
    {
      'group': 'UNI',
      'title_AR': 'القانون والدراسات القانونية',
      'title_EN': 'Law & Legal Studies',
      'title_FR': 'Droit & Études juridiques',
      'desc_AR':
          'قراءة النصوص والأنظمة والعقود وبناء الحجج القانونية المنضبطة وحل المنازعات.',
      'desc_EN':
          'Reading statutes, regulations, and contracts, constructing structured legal arguments, and resolving disputes.',
      'desc_FR':
          'Lecture des textes, règlements et contrats, construction d’argumentations juridiques rigoureuses et résolution des litiges.',
      'skills_AR':
          'القراءة التحليلية الدقيقة، الصياغة الواضحة، التفكير المنطقي، والإنصات.',
      'skills_EN':
          'Careful analytical reading, clear drafting, logical reasoning, and attentive listening.',
      'skills_FR':
          'Lecture analytique rigoureuse, rédaction claire, raisonnement logique et écoute active.',
      'steps_AR':
          'الاطلاع على مبادئ الأنظمة العامة، التدرب على تلخيص النصوص، وحضور جلسات نقاش أو محاكاة قانونية.',
      'steps_EN':
          'Explore general legal principles, practice summarizing texts, and attend legal debates or mock sessions.',
      'steps_FR':
          'Découvrir les principes généraux du droit, s’exercer à synthétiser des textes et assister à des débats juridiques.',
    },
    {
      'group': 'UNI',
      'title_AR': 'علوم الحاسب والأنظمة التقنية',
      'title_EN': 'Computer Science & Technical Systems',
      'title_FR': 'Informatique & Systèmes techniques',
      'desc_AR':
          'البرمجة والخوارزميات وهياكل البيانات وقواعد البيانات والشبكات وأمن المعلومات.',
      'desc_EN':
          'Programming, algorithms, data structures, databases, networks, and information security.',
      'desc_FR':
          'Programmation, algorithmes, structures de données, bases de données, réseaux et sécurité informatique.',
      'skills_AR':
          'حل المشكلات خطوة بخطوة، التفكير المنطقي، الصبر في تتبع الأخطاء، والتعلم المستمر.',
      'skills_EN':
          'Step-by-step problem solving, logical thinking, patience in debugging, and continuous learning.',
      'skills_FR':
          'Résolution méthodique de problèmes, logique, patience lors du débogage et apprentissage continu.',
      'steps_AR':
          'تعلم أساسيات لغة برمجة واحدة، بناء مشروع صغير، وفهم كيفية عمل الشبكات وقواعد البيانات.',
      'steps_EN':
          'Learn the basics of one programming language, build a small project, and understand networks and databases.',
      'steps_FR':
          'Apprendre les bases d’un langage de programmation, réaliser un petit projet et comprendre réseaux et bases de données.',
    },
    {
      'group': 'UNI',
      'title_AR': 'الهندسة الكهربائية، الهندسة المعمارية، والهندسة الزراعية',
      'title_EN': 'Electrical, Architectural & Agricultural Engineering',
      'title_FR': 'Génie électrique, Architecture & Génie agricole',
      'desc_AR':
          'تطبيق الرياضيات والفيزياء والتصميم والعلوم البيئية في الطاقة والمباني والري والتربة والمحاصيل.',
      'desc_EN':
          'Applying mathematics, physics, design, and environmental science to energy, buildings, irrigation, soil, and crops.',
      'desc_FR':
          'Application des mathématiques, de la physique, du design et des sciences environnementales à l’énergie, au bâti, à l’irrigation, aux sols et aux cultures.',
      'skills_AR':
          'التفكير الهندسي، الدقة في الحسابات والقياسات، التخيل المكاني، والربط بين النظرية والتطبيق.',
      'skills_EN':
          'Engineering mindset, precision in calculations and measurements, spatial imagination, and linking theory to practice.',
      'skills_FR':
          'Esprit d’ingénierie, précision des calculs et mesures, vision spatiale et lien entre théorie et pratique.',
      'steps_AR':
          'تقوية الأساس في الرياضيات والفيزياء أو الأحياء، والاطلاع على مشاريع الطاقة أو التصميم أو أنظمة الري الحديثة.',
      'steps_EN':
          'Strengthen math, physics, or biology fundamentals and explore energy, design, or modern irrigation projects.',
      'steps_FR':
          'Renforcer les bases en maths, physique ou biologie et observer des projets d’énergie, d’architecture ou d’irrigation.',
    },
    {
      'group': 'UNI',
      'title_AR': 'الطب، الصيدلة، والعلوم الحيوية',
      'title_EN': 'Medicine, Pharmacy & Life Sciences',
      'title_FR': 'Médecine, Pharmacie & Sciences du vivant',
      'desc_AR':
          'وظائف الجسم والأمراض والأدوية والتحاليل الحيوية والتفكير السريري والوقاية ورعاية المرضى.',
      'desc_EN':
          'Body functions, diseases, medications, biological analyses, clinical reasoning, prevention, and patient care.',
      'desc_FR':
          'Fonctions de l’organisme, maladies, médicaments, analyses biologiques, raisonnement clinique, prévention et soins.',
      'skills_AR':
          'الانضباط الدراسي العالي، دقة الملاحظة، المسؤولية الأخلاقية، والقدرة على العمل تحت الضغط.',
      'skills_EN':
          'High study discipline, keen observation, ethical responsibility, and working calmly under pressure.',
      'skills_FR':
          'Rigueur d’étude, sens de l’observation, responsabilité éthique et calme face à la pression.',
      'steps_AR':
          'الاهتمام بالأحياء والكيمياء، القراءة في الصحة العامة، والتعرف على بيئة المستشفيات والمختبرات.',
      'steps_EN':
          'Focus on biology and chemistry, read public health topics, and learn about clinical and lab environments.',
      'steps_FR':
          'Approfondir la biologie et la chimie, lire sur la santé publique et découvrir le milieu hospitalier ou de laboratoire.',
    },
    {
      'group': 'CRAFT',
      'title_AR':
          'الفنون والحرف، النجارة والتمديدات والسباكة، الخياطة، والزراعة العملية',
      'title_EN':
          'Arts & Crafts, Carpentry, Electrical Wiring, Plumbing, Tailoring & Practical Agriculture',
      'title_FR':
          'Arts & Métiers, Menuiserie, Électricité, Plomberie, Couture & Agriculture pratique',
      'desc_AR':
          'تطبيق عملي في الفنون والحرف والنجارة والتمديدات والسباكة والخياطة وتجهيز التربة والري ورعاية المحاصيل مع الالتزام بالسلامة.',
      'desc_EN':
          'Hands-on practice in arts, crafts, carpentry, wiring, plumbing, tailoring, soil preparation, irrigation, and crop care with safety compliance.',
      'desc_FR':
          'Pratique concrète en arts, artisanat, menuiserie, électricité, plomberie, couture, préparation des sols, irrigation et cultures dans le respect des règles de sécurité.',
      'skills_AR':
          'المهارة اليدوية، الدقة في القياس والتنفيذ، الالتزام بقواعد السلامة، والصبر حتى إتمام العمل.',
      'skills_EN':
          'Manual dexterity, accuracy in measuring and execution, safety compliance, and patience through completion.',
      'skills_FR':
          'Habileté manuelle, précision des mesures et de l’exécution, respect des règles de sécurité et persévérance.',
      'steps_AR':
          'البدء بورشة تدريبية آمنة، التعرف على الأدوات الأساسية، وتنفيذ نماذج عملية صغيرة متدرجة.',
      'steps_EN':
          'Start in a safe training workshop, learn basic tools, and build small progressive practical models.',
      'steps_FR':
          'Débuter dans un atelier sécurisé, découvrir les outils de base et réaliser des prototypes simples progressifs.',
    },
  ];

  static const List quizzes = [
    {
      'title_AR': '1. اختبار المجال الدراسي (20 سؤالاً)',
      'title_EN': '1. Academic Field Quiz (20 Questions)',
      'title_FR': '1. Test du domaine académique (20 questions)',
      'desc_AR':
          'يساعد على استكشاف الميول الدراسية في التخصصات الجامعية (الأعمال والمحاسبة والتمويل والتسويق، القانون، التقنية، الهندسات، والعلوم الصحية).',
      'desc_EN':
          'Helps explore study interests across university majors (Business, Accounting, Finance, Marketing, Law, Tech, Engineering, and Health Sciences).',
      'desc_FR':
          'Aide à explorer les intérêts d’études universitaires (Gestion, Comptabilité, Finance, Marketing, Droit, Tech, Ingénierie et Santé).',
    },
    {
      'title_AR': '2. اختبار المسارات الحرفية والعملية (20 سؤالاً)',
      'title_EN': '2. Craft & Practical Pathways Quiz (20 Questions)',
      'title_FR': '2. Test des métiers et parcours pratiques (20 questions)',
      'desc_AR':
          'يساعد على استكشاف الميول التطبيقية والحرفية (الفنون والحرف، النجارة والتمديدات والسباكة، الخياطة، والزراعة العملية).',
      'desc_EN':
          'Helps explore hands-on and craft interests (Arts & Crafts, Carpentry, Wiring, Plumbing, Tailoring, and Practical Agriculture).',
      'desc_FR':
          'Aide à explorer les intérêts pratiques et manuels (Arts et métiers, Menuiserie, Électricité, Plomberie, Couture et Agriculture pratique).',
    },
    {
      'title_AR': '3. اختبار أسلوب العمل والبيئة المفضلة (20 سؤالاً)',
      'title_EN': '3. Work Style & Environment Quiz (20 Questions)',
      'title_FR': '3. Test du style et de l’environnement de travail (20 questions)',
      'desc_AR':
          'يركّز على طريقة حل المشكلات وتفضيل العمل التحليلي أو التنظيمي أو المكتبي أو الميداني العملي.',
      'desc_EN':
          'Focuses on how you solve problems and prefer analytical, organizational, desk, or hands-on field work.',
      'desc_FR':
          'Porte sur la résolution de problèmes et la préférence pour un travail analytique, organisationnel, de bureau ou de terrain.',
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
      'desc_AR':
          'يساعد الطالب على المبادرة، تحديد الأولويات، وتحمّل المسؤولية في الدراسة والحياة.',
      'desc_EN':
          'Helps students take initiative, prioritize effectively, and build personal responsibility in study and life.',
      'desc_FR':
          'Aide l’étudiant à prendre l’initiative, hiérarchiser ses priorités et développer sa responsabilité.',
    },
    {
      'shelf': 'DEV',
      'title_AR': 'العادات الذرية',
      'title_EN': 'Atomic Habits',
      'title_FR': 'Un rien peut tout changer (Atomic Habits)',
      'author_AR': 'جيمس كلير',
      'author_EN': 'James Clear',
      'author_FR': 'James Clear',
      'desc_AR':
          'يوضّح أثر التحسينات الصغيرة المنتظمة في بناء عادة دراسية أو عملية مستمرة.',
      'desc_EN':
          'Shows how small consistent improvements build lasting study or practical habits.',
      'desc_FR':
          'Montre comment de petites améliorations régulières créent des habitudes durables d’étude ou de pratique.',
    },
    {
      'shelf': 'FIN',
      'title_AR': 'الأب الغني والأب الفقير',
      'title_EN': 'Rich Dad Poor Dad',
      'title_FR': 'Père riche, père pauvre',
      'author_AR': 'روبرت كيوساكي',
      'author_EN': 'Robert T. Kiyosaki',
      'author_FR': 'Robert T. Kiyosaki',
      'desc_AR':
          'يقرّب مفاهيم الثقافة المالية، الفرق بين الأصول والالتزامات، والتفكير العملي في الموارد.',
      'desc_EN':
          'Introduces financial literacy concepts, assets vs. liabilities, and practical resource thinking.',
      'desc_FR':
          'Initie à la culture financière, la différence entre actifs et passifs et la gestion pratique des ressources.',
    },
    {
      'shelf': 'FIN',
      'title_AR': 'سيكولوجية المال',
      'title_EN': 'The Psychology of Money',
      'title_FR': 'La Psychologie de l’argent',
      'author_AR': 'مورغان هاوسل',
      'author_EN': 'Morgan Housel',
      'author_FR': 'Morgan Housel',
      'desc_AR':
          'يركّز على سلوك الإنسان تجاه المال والصبر والقرارات طويلة المدى.',
      'desc_EN':
          'Focuses on human behavior around money, patience, and long-term decisions.',
      'desc_FR':
          'Met l’accent sur le comportement humain face à l’argent, la patience et les décisions à long terme.',
    },
    {
      'shelf': 'COM',
      'title_AR': 'الرجال من المريخ والنساء من الزهرة',
      'title_EN': 'Men Are from Mars, Women Are from Venus',
      'title_FR': 'Les hommes viennent de Mars, les femmes viennent de Vénus',
      'author_AR': 'جون غراي',
      'author_EN': 'John Gray',
      'author_FR': 'John Gray',
      'desc_AR':
          'يعرّف باختلاف أساليب التعبير والتواصل وفهم الآخرين في الحياة والعمل.',
      'desc_EN':
          'Explores differences in expression and communication to understand others in life and work.',
      'desc_FR':
          'Aborde les différences d’expression et de communication pour mieux comprendre les autres.',
    },
    {
      'shelf': 'COM',
      'title_AR': 'كيف تكسب الأصدقاء وتؤثر في الناس',
      'title_EN': 'How to Win Friends and Influence People',
      'title_FR': 'Comment se faire des amis et influencer les autres',
      'author_AR': 'ديل كارنيغي',
      'author_EN': 'Dale Carnegie',
      'author_FR': 'Dale Carnegie',
      'desc_AR':
          'ينمّي مهارات الإنصات والاحترام وبناء علاقات إيجابية ومهنية.',
      'desc_EN':
          'Develops listening skills, respect, and positive personal and professional relationships.',
      'desc_FR':
          'Développe l’écoute, le respect et la construction de relations positives et professionnelles.',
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

  String _questionPrompt(int qIndex, int qStep) {
    final num = qStep + 1;
    if (lang == 'EN') {
      if (qIndex == 0) {
        return 'Question $num of 20 (Academic Field): Which study activity appeals to you most?';
      } else if (qIndex == 1) {
        return 'Question $num of 20 (Craft & Practical): Which hands-on task with safety care interests you most?';
      } else {
        return 'Question $num of 20 (Work Style & Environment): How do you prefer solving tasks and problems?';
      }
    } else if (lang == 'FR') {
      if (qIndex == 0) {
        return 'Question $num sur 20 (Domaine académique) : Quelle activité d’étude préférez-vous ?';
      } else if (qIndex == 1) {
        return 'Question $num sur 20 (Métiers et pratique) : Quelle tâche pratique avec sécurité vous attire le plus ?';
      } else {
        return 'Question $num sur 20 (Style et environnement) : Comment préférez-vous résoudre les tâches et problèmes ?';
      }
    } else {
      if (qIndex == 0) {
        return 'سؤال $num من 20 (المجال الدراسي): ما النشاط الأكاديمي الذي تفضّله أكثر؟';
      } else if (qIndex == 1) {
        return 'سؤال $num من 20 (المسارات الحرفية والعملية): أي عمل تطبيقي يشدّك أكثر مع مراعاة السلامة؟';
      } else {
        return 'سؤال $num من 20 (أسلوب العمل والبيئة المفضلة): كيف تفضّل إنجاز المهام وحل المشكلات؟';
      }
    }
  }

  List _optionsForQuiz(int qIndex) {
    if (lang == 'EN') {
      if (qIndex == 1) {
        return [
          {
            'group': 'CRAFT',
            'label': 'Carpentry, electrical wiring, plumbing, or practical measurements',
          },
          {
            'group': 'CRAFT',
            'label': 'Tailoring, pattern making, visual arts, or handcrafts',
          },
          {
            'group': 'CRAFT',
            'label': 'Practical agriculture, soil care, irrigation, and crops',
          },
          {
            'group': 'UNI',
            'label': 'Engineering or technical analytical study',
          },
        ];
      }
      return [
        {
          'group': 'UNI',
          'label': 'Business, accounting, finance, marketing, or law',
        },
        {
          'group': 'UNI',
          'label': 'Programming, tech systems, engineering, or health sciences',
        },
        {
          'group': 'CRAFT',
          'label': 'Hands-on craft work or practical agriculture',
        },
      ];
    } else if (lang == 'FR') {
      if (qIndex == 1) {
        return [
          {
            'group': 'CRAFT',
            'label': 'Menuiserie, électricité, plomberie ou mesures pratiques',
          },
          {
            'group': 'CRAFT',
            'label': 'Couture, arts visuels ou travaux manuels et artisanaux',
          },
          {
            'group': 'CRAFT',
            'label': 'Agriculture pratique, sols, irrigation et cultures',
          },
          {
            'group': 'UNI',
            'label': 'Études d’ingénierie ou d’analyse technique',
          },
        ];
      }
      return [
        {
          'group': 'UNI',
          'label': 'Gestion, comptabilité, finance, marketing ou droit',
        },
        {
          'group': 'UNI',
          'label': 'Programmation, systèmes techniques, ingénierie ou santé',
        },
        {
          'group': 'CRAFT',
          'label': 'Travail manuel artisanal ou agriculture pratique',
        },
      ];
    } else {
      if (qIndex == 1) {
        return [
          {
            'group': 'CRAFT',
            'label': 'النجارة أو التمديدات الكهربائية أو السباكة والقياسات العملية',
          },
          {
            'group': 'CRAFT',
            'label': 'الخياطة والتفصيل أو الفنون التشكيلية والحرف اليدوية',
          },
          {
            'group': 'CRAFT',
            'label': 'الزراعة العملية ومتابعة التربة والري ونمو المحاصيل',
          },
          {
            'group': 'UNI',
            'label': 'الدراسة الهندسية أو التقنية النظرية والتحليلية',
          },
        ];
      }
      return [
        {
          'group': 'UNI',
          'label': 'تحليل الأرقام والأعمال والمحاسبة والتمويل والتسويق أو القانون',
        },
        {
          'group': 'UNI',
          'label': 'البرمجة والأنظمة التقنية أو الهندسة أو العلوم الصحية',
        },
        {
          'group': 'CRAFT',
          'label': 'العمل الحرفي والتطبيقي المباشر أو الزراعة العملية',
        },
      ];
    }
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
      if (step < 20) {
        final opts = _optionsForQuiz(qIdx);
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
                      _field(quizzes[qIdx], 'title'),
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(value: (step + 1) / 20),
                    const SizedBox(height: 14),
                    Text(
                      _questionPrompt(qIdx, step),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...opts.map((o) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                answers.add(o['group'] ?? '');
                                step++;
                              });
                            },
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(o['label'] ?? ''),
                            ),
                          ),
                        ),
                      );
                    }),
                    TextButton(
                      onPressed: () => setState(() => activeQuiz = null),
                      child: Text(_t('backQuizzes')),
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
        for (final a in answers) {
          if (a == 'UNI') {
            uniCount++;
          } else if (a == 'CRAFT') {
            craftCount++;
          }
        }
        final suggestedGroup = uniCount >= craftCount ? 'UNI' : 'CRAFT';
        final summaryLine = lang == 'EN'
            ? 'Highlighted pathway based on your answers: ${_groupLabel(suggestedGroup)} (${_t('grpUni')}: $uniCount | ${_t('grpCraft')}: $craftCount)'
            : lang == 'FR'
                ? 'Parcours mis en avant selon vos réponses : ${_groupLabel(suggestedGroup)} (${_t('grpUni')} : $uniCount | ${_t('grpCraft')} : $craftCount)'
                : 'المسار الأبرز بحسب إجاباتك: ${_groupLabel(suggestedGroup)} (${_t('grpUni')}: $uniCount | ${_t('grpCraft')}: $craftCount)';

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
                    const SizedBox(height: 8),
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
