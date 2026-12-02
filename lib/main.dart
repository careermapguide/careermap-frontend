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
          'الربط بين التخصصات والاختبارات والكتب والمصادر يخدم الطلبة في بداية القرار.',
      'text_EN':
          'Connecting tracks, quizzes, books, and sources supports early exploration.',
      'text_FR':
          'Relier les parcours, les tests, les livres et les sources aide à l’orientation.',
    },
  ];

  static const Map ui = {
    'AR': {
      'title': 'CareerMap | مساري واضح',
      'disclaimer':
          'تنويه: النتائج استرشادية لمساعدة الطالب وليست مضمونة أو صحيحة بنسبة 100% بسبب احتمال سوء فهم الأسئلة أو عدم دقة الإجابات.',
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
      'quizGuide':
          'اختر الخيار الأقرب لشخصيتك وميولك وقيمك وقدرتك على الاستمرار فيه.',
      'capAnalytical': 'شخصية تحليلية وتنظيمية (إدارة، محاسبة، تمويل، تسويق، قانون)',
      'capTechnical': 'موهبة تقنية وهندسية وصحية وعلمية',
      'capCraft': 'موهبة حرفية وتطبيقية وزراعية ومهارة يدوية',
      'riasecR': 'الواقعي (R) — عمل عملي، أدوات، نجارة، كهرباء، سباكة، زراعة',
      'riasecI': 'الاستقصائي (I) — بحث، تحليل، علوم، برمجة، هندسة',
      'riasecA': 'الفني (A) — إبداع، تصميم، فنون، حرف، خياطة، ابتكار بصري',
      'riasecS': 'الاجتماعي (S) — تواصل، إرشاد، صحة، خدمة الآخرين، فريق',
      'riasecE': 'المغامر (E) — قيادة، مبادرة، إدارة، تسويق، أعمال، إقناع',
      'riasecC': 'التقليدي (C) — تنظيم، دقة، محاسبة، أنظمة، جداول، إجراءات',
      'valAchievement': 'قيمة الإنجاز والتأثير والنتائج الملموسة',
      'valAutonomy': 'قيمة الاستقلالية والإبداع والمرونة',
      'valStability': 'قيمة الاستقرار والانضباط والخدمة والعمل المنظّم',
      'resultTitle': 'ملخص شخصيتك وميولك وقيمك (استرشادي وليس مضموناً بنسبة 100%)',
      'resultNote':
          'تنويه: قد تتأثر النتيجة بنسبة خطأ بسبب سوء فهم الأسئلة أو عدم دقة الإجابات، وهي أداة مساعدة لاستكشاف نفسك وليست ضماناً قطعياً.',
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
          'المصادر: يستند التنظيم الاسترشادي للتخصصات والاختبارات إلى أطر إرشاد مهني عامة منها نموذج هولاند (RIASEC)، ومفاهيم استكشاف المهن (O*NET)، ومعايير الإرشاد المهني (NCDA)، وأبعاد الشخصية (مثل MBTI) والقيم المهنية، مع التمييز بين الدراسة الجامعية والمسارات الحرفية والعملية.',
    },
    'EN': {
      'title': 'CareerMap | Clear Pathway',
      'disclaimer':
          'Disclaimer: Results are for student guidance only and are not 100% guaranteed or accurate due to potential misunderstanding of questions or imprecise answers.',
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
      'quizGuide':
          'Choose the option closest to your personality, interests, values, and sustained capability.',
      'capAnalytical': 'Analytical & Organizational Personality (Business, Accounting, Finance, Marketing, Law)',
      'capTechnical': 'Technical, Engineering, Science & Health Talent',
      'capCraft': 'Craft, Hands-On & Agricultural Talent',
      'riasecR': 'Realistic (R) — Hands-on work, tools, carpentry, wiring, plumbing, agriculture',
      'riasecI': 'Investigative (I) — Research, analysis, science, coding, engineering',
      'riasecA': 'Artistic (A) — Creativity, design, arts, crafts, tailoring, visual expression',
      'riasecS': 'Social (S) — Communication, guidance, health, helping others, teamwork',
      'riasecE': 'Enterprising (E) — Leadership, initiative, management, marketing, business, persuasion',
      'riasecC': 'Conventional (C) — Organization, accuracy, accounting, systems, records, procedures',
      'valAchievement': 'Value of Achievement, Impact & Tangible Results',
      'valAutonomy': 'Value of Autonomy, Creativity & Flexibility',
      'valStability': 'Value of Stability, Discipline, Service & Structure',
      'resultTitle': 'Personality, Interests & Values Summary (Guidance Only — Not 100% Guaranteed)',
      'resultNote':
          'Disclaimer: Results may include error due to misunderstanding questions or imprecise answers, and serve as an exploratory aid rather than a guarantee.',
      'showTracks': 'View Matching Majors & Pathways',
      'retake': 'Retake Test',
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
          'Sources: Guidance structure draws on general career frameworks including Holland (RIASEC), O*NET occupational exploration concepts, NCDA career counseling standards, personality dimensions (such as MBTI), and work values, distinguishing university study from craft and practical pathways.',
    },
    'FR': {
      'title': 'CareerMap | Parcours Clair',
      'disclaimer':
          'Avertissement : Les résultats sont purement indicatifs pour aider l’étudiant et ne sont pas garantis ni exacts à 100 % en raison d’une mauvaise compréhension des questions ou de réponses imprécises.',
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
      'quizGuide':
          'Choisissez l’option la plus proche de votre personnalité, de vos intérêts, de vos valeurs et de votre motivation durable.',
      'capAnalytical': 'Personnalité analytique et organisationnelle (Gestion, Comptabilité, Finance, Marketing, Droit)',
      'capTechnical': 'Talent technique, ingénierie, sciences et santé',
      'capCraft': 'Talent artisanal, pratique et agricole',
      'riasecR': 'Réaliste (R) — Travail manuel, outils, menuiserie, électricité, plomberie, agriculture',
      'riasecI': 'Investigateur (I) — Recherche, analyse, sciences, programmation, ingénierie',
      'riasecA': 'Artistique (A) — Créativité, design, arts, artisanat, couture, création visuelle',
      'riasecS': 'Social (S) — Communication, accompagnement, santé, aide aux autres, équipe',
      'riasecE': 'Entreprenant (E) — Leadership, initiative, gestion, marketing, affaires, persuasion',
      'riasecC': 'Conventionnel (C) — Organisation, rigueur, comptabilité, systèmes, procédures',
      'valAchievement': 'Valeur d’accomplissement, d’impact et de résultats concrets',
      'valAutonomy': 'Valeur d’autonomie, de créativité et de souplesse',
      'valStability': 'Valeur de stabilité, de discipline, de service et de structure',
      'resultTitle': 'Bilan personnalité, intérêts et valeurs (Indicatif — Non garanti à 100 %)',
      'resultNote':
          'Avertissement : Le résultat peut comporter une marge d’erreur due à l’interprétation des questions ou à des réponses imprécises ; il aide à explorer votre profil sans garantie absolue.',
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
          'Sources : L’organisation indicative s’appuie sur des cadres généraux d’orientation incluant le modèle de Holland (RIASEC), les concepts d’exploration d’O*NET, les standards de la NCDA, les dimensions de personnalité (type MBTI) et les valeurs professionnelles, en distinguant études universitaires et voies pratiques/métiers.',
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
      'kind': 'CAP',
      'title_AR': '1. اختبار المجال الدراسي والشخصية الأكاديمية (15 سؤالاً)',
      'title_EN': '1. Academic Field & Study Personality Test (15 Questions)',
      'title_FR': '1. Test des filières et personnalité d’étude (15 questions)',
      'desc_AR':
          'يستكشف شخصيتك وميولك عبر 15 سؤالاً في التحليل والتنظيم والأعمال والقانون والتقنية والهندسة والعلوم الصحية والعمل التطبيقي.',
      'desc_EN':
          'Explores your personality and interests across 15 questions on analysis, business, law, tech, engineering, health, and hands-on work.',
      'desc_FR':
          'Explore votre personnalité et vos intérêts sur 15 questions : analyse, gestion, droit, tech, ingénierie, santé et pratique.',
    },
    {
      'kind': 'CAP',
      'title_AR': '2. اختبار المواهب الحرفية والعملية والزراعية (15 سؤالاً)',
      'title_EN': '2. Craft, Practical & Agricultural Talents Test (15 Questions)',
      'title_FR': '2. Test des talents manuels, pratiques et agricoles (15 questions)',
      'desc_AR':
          'يختبر مواهبك في الفنون والحرف، والنجارة، والتمديدات الكهربائية، والسباكة، والخياطة، والزراعة العملية مع السلامة عبر 15 سؤالاً.',
      'desc_EN':
          'Explores your talents in arts & crafts, carpentry, wiring, plumbing, tailoring, and practical agriculture with safety across 15 questions.',
      'desc_FR':
          'Explore vos talents en arts, menuiserie, électricité, plomberie, couture et agriculture pratique avec sécurité sur 15 questions.',
    },
    {
      'kind': 'RIASEC',
      'title_AR': '3. اختبار هولاند للميول المهنية (RIASEC — 15 سؤالاً)',
      'title_EN': '3. Holland Occupational Themes Test (RIASEC — 15 Questions)',
      'title_FR': '3. Test des intérêts professionnels de Holland (RIASEC — 15 questions)',
      'desc_AR':
          'نافذة خاصة لاختبار هولاند للميول الستة (R الواقعي، I الاستقصائي، A الفني، S الاجتماعي، E المغامر، C التقليدي) وتوجيهك الاسترشادي.',
      'desc_EN':
          'Dedicated test window for Holland’s 6 themes (Realistic, Investigative, Artistic, Social, Enterprising, Conventional) with pathway guidance.',
      'desc_FR':
          'Fenêtre dédiée au modèle RIASEC de Holland (Réaliste, Investigateur, Artistique, Social, Entreprenant, Conventionnel).',
    },
    {
      'kind': 'VALUES',
      'title_AR': '4. اختبار تحليل الشخصية والقيم (MBTI والقيم المهنية — 15 سؤالاً)',
      'title_EN': '4. Personality & Work Values Analysis Test (MBTI & Values — 15 Questions)',
      'title_FR': '4. Test d’analyse de personnalité et valeurs (MBTI & Valeurs — 15 questions)',
      'desc_AR':
          'نافذة خاصة لتحليل أبعاد الشخصية (مثل MBTI) والقيم المهنية (الإنجاز، الاستقلالية والإبداع، الاستقرار والخدمة) عبر 15 سؤالاً.',
      'desc_EN':
          'Dedicated test window analyzing personality dimensions (such as MBTI) and work values (achievement, autonomy/creativity, stability/service).',
      'desc_FR':
          'Fenêtre dédiée à l’analyse des dimensions de personnalité (type MBTI) et valeurs professionnelles sur 15 questions.',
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

  static const List quiz0Questions = [
    {
      'q_AR': '1. أي نشاط يشدّ فضولك أكثر عند قراءة موضوع جديد؟',
      'q_EN': '1. Which activity sparks your curiosity most when reading a new topic?',
      'q_FR': '1. Quelle activité éveille le plus votre curiosité sur un nouveau sujet ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'فهم الأرقام والخطط والأنظمة والقواعد المنظمة',
          'EN': 'Understanding numbers, plans, systems, and structured rules',
          'FR': 'Comprendre les chiffres, plans, systèmes et règles structurées',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'معرفة كيف تعمل الأنظمة التقنية أو الهندسية أو الحيوية',
          'EN': 'Figuring out how tech, engineering, or life systems work',
          'FR': 'Comprendre le fonctionnement des systèmes tech, ingénierie ou santé',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'تجربة الفكرة عملياً باليد أو في ورشة أو حقل زراعي',
          'EN': 'Testing the idea hands-on in a workshop or agricultural field',
          'FR': 'Tester l’idée en pratique dans un atelier ou un champ agricole',
        },
      ],
    },
    {
      'q_AR': '2. في المشاريع الجماعية، أي دور يناسب شخصيتك وموهبتك أكثر؟',
      'q_EN': '2. In group projects, which role fits your personality and talent best?',
      'q_FR': '2. Dans un projet de groupe, quel rôle correspond le mieux à votre profil ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'التنظيم والتخطيط وتنسيق المهام والعرض والحسابات',
          'EN': 'Organizing, planning, coordinating tasks, pitching, and numbers',
          'FR': 'Organiser, planifier, coordonner, présenter et gérer les chiffres',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'بناء النموذج التقني أو التحليل العلمي أو حل المشكلات المعقدة',
          'EN': 'Building the technical model, scientific analysis, or solving complex issues',
          'FR': 'Concevoir le modèle technique, l’analyse ou résoudre des problèmes complexes',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'التنفيذ الميداني واليدوي وإخراج القطعة أو العمل بشكل ملموس',
          'EN': 'Hands-on field execution and crafting a tangible physical result',
          'FR': 'Exécution pratique sur le terrain et réalisation concrète',
        },
      ],
    },
    {
      'q_AR': '3. أي مادة أو مجال تجد فيه سهولة واستمتاعاً أطول؟',
      'q_EN': '3. Which subject area feels easier and more enjoyable over time?',
      'q_FR': '3. Quel domaine vous semble le plus accessible et motivant sur la durée ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'الاقتصاد والأعمال والمحاسبة والتسويق أو قراءة الأنظمة والقانون',
          'EN': 'Economics, business, accounting, marketing, or legal texts',
          'FR': 'Économie, gestion, comptabilité, marketing ou textes juridiques',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'الرياضيات والبرمجة والفيزياء أو الأحياء والكيمياء والعلوم الصحية',
          'EN': 'Math, programming, physics, or biology, chemistry, and health sciences',
          'FR': 'Maths, programmation, physique, ou biologie, chimie et santé',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'الرسومات التطبيقية والقياسات والنجارة والكهرباء والسباكة والخياطة والزراعة',
          'EN': 'Applied drawings, measurements, carpentry, wiring, plumbing, tailoring, agriculture',
          'FR': 'Plans pratiques, mesures, menuiserie, électricité, plomberie, couture, agriculture',
        },
      ],
    },
    {
      'q_AR': '4. كيف تتعامل مع قاعدة أو نظام جديد؟',
      'q_EN': '4. How do you approach a new rule or system?',
      'q_FR': '4. Comment abordez-vous une nouvelle règle ou un nouveau système ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'أقرأ بنوده بدقة وأحلل أثره على الحقوق والالتزامات والقرارات',
          'EN': 'Read terms carefully and analyze impacts on rights, duties, and decisions',
          'FR': 'Lire attentivement et analyser l’impact sur les droits et décisions',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'أختبر منطق عمله وأبحث عن طريقة تحسينه أو أتمتته',
          'EN': 'Test its logic and look for ways to optimize or automate it',
          'FR': 'Tester sa logique et chercher comment l’optimiser ou l’automatiser',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أطبّقه خطوة بخطوة مع الالتزام بإجراءات السلامة والجاهزية',
          'EN': 'Follow it step by step while keeping safety and readiness procedures',
          'FR': 'L’appliquer étape par étape en respectant la sécurité et la préparation',
        },
      ],
    },
    {
      'q_AR': '5. أي نوع من الإنجازات يمنحك رضا أكبر؟',
      'q_EN': '5. Which kind of achievement gives you the strongest satisfaction?',
      'q_FR': '5. Quel type de réussite vous apporte le plus de satisfaction ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'ترتيب خطة ناجحة أو تحليل بيانات أو إقناع الآخرين بفكرة واضحة',
          'EN': 'Structuring a solid plan, analyzing data, or persuading with clear logic',
          'FR': 'Bâtir un plan clair, analyser des données ou convaincre avec rigueur',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'تشغيل برنامج أو دائرة أو نظام أو فهم حالة علمية بدقة',
          'EN': 'Getting code, a circuit, or a system working or understanding science deeply',
          'FR': 'Faire fonctionner un code, un circuit ou comprendre un sujet scientifique',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'إتقان صنعة أو إصلاح أو تصميم أو زراعة محصول يظهر أثره أمام عيني',
          'EN': 'Mastering a craft, repair, design, or crop whose result I see directly',
          'FR': 'Maîtriser un métier, une réparation, une création ou une culture visible',
        },
      ],
    },
    {
      'q_AR': '6. ما مدى ارتياحك للتعامل مع الأرقام والميزانيات؟',
      'q_EN': '6. How comfortable are you working with numbers and budgets?',
      'q_FR': '6. À quel point êtes-vous à l’aise avec les chiffres et les budgets ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'أستمتع بمتابعة التكاليف والعوائد والميزانيات وتحليل الأرقام',
          'EN': 'I enjoy tracking costs, returns, budgets, and numerical patterns',
          'FR': 'J’aime suivre coûts, rendements, budgets et tendances chiffrées',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'أستخدم الحسابات والقياسات العلمية والهندسية لحل مسائل دقيقة',
          'EN': 'I use scientific and engineering calculations to solve precise problems',
          'FR': 'J’utilise calculs scientifiques et mesures pour résoudre des problèmes précis',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أفضّل الحسابات العملية المباشرة مثل الأطوال والكميات والري والخامات',
          'EN': 'I prefer practical counts like lengths, quantities, irrigation, and materials',
          'FR': 'Je préfère les mesures concrètes : longueurs, quantités, irrigation, matières',
        },
      ],
    },
    {
      'q_AR': '7. في قراءة النصوص الطويلة، كيف تتصرف؟',
      'q_EN': '7. How do you handle long texts or detailed documentation?',
      'q_FR': '7. Comment réagissez-vous face à des textes longs ou détaillés ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'ألخّص النقاط الرئيسية وأستخرج الحجج أو البنود المهمة',
          'EN': 'Summarize key points and extract arguments or critical clauses',
          'FR': 'Résumer l’essentiel et repérer les arguments ou clauses clés',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'أركّز على المواصفات والتعليمات الفنية أو العلمية لفهم الآلية',
          'EN': 'Focus on technical or scientific specs to understand the mechanism',
          'FR': 'Lire les spécifications techniques ou scientifiques pour comprendre le mécanisme',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أختصرها إلى خطوات عملية قصيرة أطبّقها مباشرة أثناء العمل',
          'EN': 'Condense them into short practical steps I apply right away',
          'FR': 'Les réduire en étapes pratiques courtes à appliquer sur le terrain',
        },
      ],
    },
    {
      'q_AR': '8. أي بيئة تعليمية تناسب أسلوب تعلمك أكثر؟',
      'q_EN': '8. Which learning environment suits how you learn best?',
      'q_FR': '8. Quel environnement d’apprentissage vous convient le mieux ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'دراسات حالة ونقاشات تحليلية وإدارية وقانونية وتنظيمية',
          'EN': 'Case studies and analytical discussions in business, law, or strategy',
          'FR': 'Études de cas et analyses en gestion, droit ou stratégie',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'مختبرات وتجارب ومشاريع تقنية أو هندسية أو حيوية',
          'EN': 'Labs, experiments, and tech, engineering, or life-science projects',
          'FR': 'Laboratoires, expérimentations et projets tech, ingénierie ou sciences',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'ورش تدريبية عملية ومزارع وتطبيقات فنية وحرفية مباشرة',
          'EN': 'Hands-on workshops, farms, and direct artistic or craft practice',
          'FR': 'Ateliers pratiques, terrains agricoles et pratique artistique ou artisanale',
        },
      ],
    },
    {
      'q_AR': '9. عند مواجهة سؤال صعب، ما أول خطوة تقوم بها؟',
      'q_EN': '9. When facing a hard question, what is your first step?',
      'q_FR': '9. Face à une question difficile, quel est votre premier réflexe ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'أقسّم السؤال إلى عناصر واضحة وأقارن بين البدائل المتاحة',
          'EN': 'Break the question into clear parts and compare available options',
          'FR': 'Découper la question en parties claires et comparer les options',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'أبحث عن السبب الجذري والقاعدة العلمية أو التقنية وراءه',
          'EN': 'Look for the root cause and the scientific or technical rule behind it',
          'FR': 'Chercher la cause profonde et la règle scientifique ou technique',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أجرّب محاولة عملية صغيرة أو أفحص الأداة أو الموقف واقعياً',
          'EN': 'Try a small practical test or inspect the tool or situation directly',
          'FR': 'Faire un petit essai pratique ou observer l’outil ou la situation',
        },
      ],
    },
    {
      'q_AR': '10. ما الصفة الشخصية التي يلاحظها الآخرون فيك غالباً؟',
      'q_EN': '10. Which trait do others often notice in you?',
      'q_FR': '10. Quel trait remarque-t-on le plus souvent chez vous ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'القدرة على التنظيم والترتيب والحوار وفهم الصورة العامة',
          'EN': 'Organization, structuring, discussion, and seeing the big picture',
          'FR': 'Sens de l’organisation, clarté d’expression et vision globale',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'الدقة والفضول العلمي والبحث عن حلول تقنية أو تحليلية',
          'EN': 'Precision, scientific curiosity, and seeking technical or analytical solutions',
          'FR': 'Précision, curiosité scientifique et recherche de solutions techniques',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'الصبر والعمل الجاد والمهارة اليدوية والاعتماد على النفس عملياً',
          'EN': 'Patience, steady effort, manual skill, and practical self-reliance',
          'FR': 'Patience, effort régulier, habileté manuelle et autonomie pratique',
        },
      ],
    },
    {
      'q_AR': '11. أي جانب في العلوم والصحة والتقنية يجذبك أكثر؟',
      'q_EN': '11. Which side of science, health, and technology attracts you most?',
      'q_FR': '11. Quel aspect des sciences, de la santé et de la tech vous attire le plus ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'فهم جسم الإنسان والدواء أو البرمجة والأنظمة الذكية والهندسة',
          'EN': 'Understanding human health/medicine or software, smart systems, and engineering',
          'FR': 'Comprendre le corps/la santé ou la programmation, systèmes et ingénierie',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'إدارة المؤسسات الصحية أو التقنية أو دراسة أثرها الاقتصادي والقانوني',
          'EN': 'Managing health/tech organizations or studying their economic and legal impact',
          'FR': 'Gérer des organisations santé/tech ou analyser leur impact économique/juridique',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'تشغيل المعدات والري والتمديدات والأدوات العملية بأمان',
          'EN': 'Operating equipment, irrigation, wiring, and practical tools safely',
          'FR': 'Utiliser équipements, irrigation, câblage et outils en toute sécurité',
        },
      ],
    },
    {
      'q_AR': '12. كيف تفضّل التخطيط لمستقبلك الدراسي والمهني؟',
      'q_EN': '12. How do you prefer planning your study and career path?',
      'q_FR': '12. Comment préférez-vous planifier votre avenir scolaire et professionnel ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'مقارنة التخصصات الجامعية وفرصها وأهدافها على المدى الطويل',
          'EN': 'Comparing university majors, long-term goals, and career pathways',
          'FR': 'Comparer les filières universitaires, objectifs et débouchés',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'تحديد المهارات العلمية أو التقنية أو الهندسية التي أريد إتقانها',
          'EN': 'Identifying scientific, technical, or engineering skills to master',
          'FR': 'Identifier les compétences scientifiques, techniques ou d’ingénierie à maîtriser',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'الجمع بين التدريب العملي والمهارة المهنية أو الحرفية أو الزراعية',
          'EN': 'Combining hands-on training with a craft, practical, or agricultural skill',
          'FR': 'Allier formation pratique et compétence artisanale, technique ou agricole',
        },
      ],
    },
    {
      'q_AR': '13. ما أكثر ما يزعجك أثناء العمل أو الدراسة؟',
      'q_EN': '13. What frustrates you most while studying or working?',
      'q_FR': '13. Qu’est-ce qui vous freine le plus pendant vos études ou votre travail ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'الفوضى والتخبط وعدم وضوح الأهداف أو الأدوار',
          'EN': 'Disorganization, confusion, and unclear goals or roles',
          'FR': 'Le désordre, l’improvisation et le manque d’objectifs clairs',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'السطحية وعدم تعليل الأسباب أو تجاهل الدقة العلمية والمنطقية',
          'EN': 'Superficiality, ignoring root causes, or skipping logical rigor',
          'FR': 'La superficialité, l’absence d’explication ou le manque de rigueur',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'الكلام النظري المجرد دون تطبيق عملي ملموس أو تجريب فعلي',
          'EN': 'Pure theory without hands-on practice or real-world testing',
          'FR': 'La théorie pure sans mise en pratique ni expérimentation concrète',
        },
      ],
    },
    {
      'q_AR': '14. إذا طُلب منك شرح فكرة للآخرين، كيف تفعل ذلك؟',
      'q_EN': '14. If asked to explain an idea to others, how do you do it?',
      'q_FR': '14. Si l’on vous demande d’expliquer une idée, comment procédez-vous ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'أعرضها بنقاط منظمة وأمثلة واقعية من السوق أو الإدارة أو الأنظمة',
          'EN': 'Present structured points with real market, management, or legal examples',
          'FR': 'Présenter des points structurés avec des exemples concrets',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'أرسم مخططاً أو أوضح الخطوات المنطقية والعلمية والآلية',
          'EN': 'Draw a diagram or explain the logical, scientific, and system steps',
          'FR': 'Faire un schéma ou expliquer la logique et le mécanisme',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أريهم عملياً كيف تُنفّذ خطوة بخطوة أمامهم',
          'EN': 'Show them practically how it is done step by step in front of them',
          'FR': 'Montrer concrètement comment le réaliser étape par étape',
        },
      ],
    },
    {
      'q_AR': '15. ما الهدف الأهم بالنسبة لك عند اختيار مسارك؟',
      'q_EN': '15. What matters most to you when choosing your pathway?',
      'q_FR': '15. Qu’est-ce qui compte le plus pour choisir votre voie ?',
      'opts': [
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'بناء مسار أكاديمي وإداري أو قانوني أو مالي واسع الآفاق',
          'EN': 'Building a broad academic, business, legal, or finance pathway',
          'FR': 'Construire un parcours universitaire en gestion, droit, finance ou commerce',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'التخصص في مجال تقني أو هندسي أو علمي أو صحي متجدد',
          'EN': 'Specializing in a dynamic tech, engineering, science, or health field',
          'FR': 'Me spécialiser dans un domaine tech, ingénierie, scientifique ou santé',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'إتقان مهارة عملية أو حرفية أو زراعية مفيدة ومطلوبة واقعياً',
          'EN': 'Mastering a practical, craft, or agricultural skill with real demand',
          'FR': 'Maîtriser un savoir-faire pratique, artisanal ou agricole utile',
        },
      ],
    },
  ];

  static const List quiz1Questions = [
    {
      'q_AR': '1. أي عمل حرفي أو تطبيقي يشدّ انتباهك أكثر مع مراعاة السلامة؟',
      'q_EN': '1. Which hands-on craft or practical work draws your attention safely?',
      'q_FR': '1. Quel travail manuel ou pratique attire le plus votre attention en sécurité ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'النجارة وتشكيل الأخشاب أو التمديدات الكهربائية أو السباكة والقياسات',
          'EN': 'Carpentry & woodcraft, electrical wiring, plumbing, and measurements',
          'FR': 'Menuiserie et bois, électricité, plomberie et mesures',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'الخياطة والتفصيل أو الفنون التشكيلية والحرف اليدوية',
          'EN': 'Tailoring & pattern making, visual arts, and handcrafts',
          'FR': 'Couture et patronage, arts visuels et travaux manuels',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'الزراعة العملية وتجهيز التربة والري ومتابعة نمو المحاصيل',
          'EN': 'Practical agriculture, soil prep, irrigation, and crop care',
          'FR': 'Agriculture pratique, préparation des sols, irrigation et cultures',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'أفضّل الجانب الهندسي أو التقني النظري والتحليلي أكثر',
          'EN': 'I prefer theoretical and analytical engineering or tech study',
          'FR': 'Je préfère l’approche théorique et analytique en ingénierie ou tech',
        },
      ],
    },
    {
      'q_AR': '2. عند استخدام الأدوات والمعدات، ما الذي تهتم به أولاً؟',
      'q_EN': '2. When using tools and equipment, what do you prioritize first?',
      'q_FR': '2. Lors de l’utilisation d’outils ou d’équipements, que priorisez-vous ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'قواعد السلامة والوقاية وفحص الأداة قبل البدء',
          'EN': 'Safety rules, protective gear, and checking the tool before starting',
          'FR': 'Les règles de sécurité, protections et vérification de l’outil',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'دقة القياس والمحاذاة واللمسة النهائية المتقنة',
          'EN': 'Measurement accuracy, alignment, and a clean finished result',
          'FR': 'La précision des mesures, l’alignement et la finition soignée',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'فهم المواصفات الفنية والهندسية للتشغيل والكفاءة',
          'EN': 'Understanding technical and engineering specs for efficiency',
          'FR': 'Comprendre les spécifications techniques et le rendement',
        },
      ],
    },
    {
      'q_AR': '3. أي مجال من الفنون والحرف يناسب موهبتك؟',
      'q_EN': '3. Which arts and craft area fits your talent best?',
      'q_FR': '3. Quel domaine d’arts et métiers correspond le mieux à votre talent ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'التشكيل الفني والزخرفة والأشغال اليدوية والابتكار البصري',
          'EN': 'Sculpting, ornament, handcrafts, and visual design',
          'FR': 'Création plastique, décoration, artisanat et design visuel',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'التفصيل والخياطة وإصلاح المنسوجات وتنسيق الخامات',
          'EN': 'Tailoring, sewing, textile repair, and fabric matching',
          'FR': 'Couture, retouche textile et harmonisation des matières',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'إدارة المشاريع والمعارض وتسويق المنتجات الإبداعية',
          'EN': 'Managing exhibitions/projects and marketing creative products',
          'FR': 'Gérer des projets/expositions et commercialiser des créations',
        },
      ],
    },
    {
      'q_AR': '4. ما مدى ميلك للعمل في التمديدات والسباكة والنجارة؟',
      'q_EN': '4. How drawn are you to electrical wiring, plumbing, and carpentry?',
      'q_FR': '4. Quel est votre intérêt pour l’électricité, la plomberie et la menuiserie ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أحب تركيب القطع وتوصيل المسارات وتجهيز العناصر بدقة',
          'EN': 'I enjoy fitting parts, routing lines, and preparing components accurately',
          'FR': 'J’aime assembler des pièces, poser des réseaux et ajuster avec précision',
        },
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أفضّل الصيانة العملية وإصلاح الأعطال اليومية البسيطة',
          'EN': 'I prefer practical maintenance and fixing everyday issues',
          'FR': 'Je préfère l’entretien pratique et la réparation courante',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'أفضّل تصميم المخططات الكهربائية أو المعمارية أو الميكانيكية',
          'EN': 'I prefer designing electrical, architectural, or mechanical plans',
          'FR': 'Je préfère concevoir des plans électriques, architecturaux ou techniques',
        },
      ],
    },
    {
      'q_AR': '5. كيف تنظر إلى العمل في الزراعة العملية والبيئة؟',
      'q_EN': '5. How do you view working in practical agriculture and the environment?',
      'q_FR': '5. Comment percevez-vous le travail en agriculture pratique et environnement ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أستمتع بمتابعة التربة والري والشتلات والعمل في الهواء الطلق',
          'EN': 'I enjoy caring for soil, irrigation, seedlings, and working outdoors',
          'FR': 'J’apprécie le soin des sols, l’irrigation, les plants et le plein air',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'أفضّل دراسة الهندسة الزراعية والعلوم البيئية وتقنيات الري الحديثة',
          'EN': 'I prefer agricultural engineering, environmental science, and smart irrigation',
          'FR': 'Je préfère le génie agricole, l’écologie et l’irrigation moderne',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'أفضّل دراسة اقتصاديات الإنتاج الزراعي وسلاسل الإمداد والتسويق',
          'EN': 'I prefer agricultural economics, supply chains, and market analysis',
          'FR': 'Je préfère l’économie agricole, la logistique et l’analyse de marché',
        },
      ],
    },
    {
      'q_AR': '6. إذا أخطأت في قياس أو قص قطعة أثناء العمل، كيف تتصرف؟',
      'q_EN': '6. If you mismeasure or cut a piece wrong during work, what do you do?',
      'q_FR': '6. Si vous faites une erreur de mesure ou de coupe, comment réagissez-vous ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أعيد القياس بهدوء وأستفيد من القطعة في جزء أصغر إن أمكن',
          'EN': 'Remeasure calmly and reuse the piece for a smaller part if possible',
          'FR': 'Remesurer calmement et réutiliser la chute sur une petite pièce si possible',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'أراجع خطوات الحساب والهندسة لتفادي تكرار الخطأ منهجياً',
          'EN': 'Review calculation and geometry steps to prevent systematic error',
          'FR': 'Vérifier les calculs et la géométrie pour éviter de répéter l’erreur',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'أحسب أثر الهدر على التكلفة والوقت وأعدّل جدول العمل',
          'EN': 'Calculate waste impact on cost and time and adjust the schedule',
          'FR': 'Évaluer l’impact sur le coût et le planning et ajuster l’organisation',
        },
      ],
    },
    {
      'q_AR': '7. أي نمط من العمل اليومي يوافق طاقتك أكثر؟',
      'q_EN': '7. Which daily routine matches your energy better?',
      'q_FR': '7. Quel rythme quotidien correspond le mieux à votre énergie ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'حركة متوازنة بين اليد والعين وتنفيذ مهام واضحة ومتنوعة',
          'EN': 'Balanced hand-eye work executing clear, varied practical tasks',
          'FR': 'Travail manuel et visuel équilibré avec des tâches concrètes variées',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'متابعة تقارير وجداول واجتماعات وتنظيم خطط العمل',
          'EN': 'Following reports, spreadsheets, meetings, and action plans',
          'FR': 'Suivre tableaux, rapports, réunions et plans d’action',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'البحث والتحليل وبناء الأنظمة أو التجارب العلمية والهندسية',
          'EN': 'Research, analysis, and building systems or scientific/engineering tests',
          'FR': 'Recherche, analyse et conception de systèmes ou tests scientifiques',
        },
      ],
    },
    {
      'q_AR': '8. ما أهمية السلامة المهنية في نظرك عند العمل العملي؟',
      'q_EN': '8. How important is workplace safety to you during hands-on work?',
      'q_FR': '8. Quelle importance accordez-vous à la sécurité lors d’un travail pratique ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أساسية دائماً لحماية نفسي ومن معي قبل تشغيل أي أداة أو معدة',
          'EN': 'Essential always to protect myself and others before using any tool',
          'FR': 'Essentielle en permanence pour me protéger et protéger les autres',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'جزء من معايير الجودة والهندسة والوقاية المعتمدة',
          'EN': 'Part of recognized engineering, quality, and prevention standards',
          'FR': 'Intégrée aux normes d’ingénierie, de qualité et de prévention',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'عنصر أساسي في إدارة المخاطر والالتزام النظامي في أي منشأة',
          'EN': 'A core element of risk management and regulatory compliance',
          'FR': 'Un élément clé de la gestion des risques et de la conformité',
        },
      ],
    },
    {
      'q_AR': '9. أي مهارة تود تطويرها خلال الأشهر القادمة؟',
      'q_EN': '9. Which skill would you like to develop over the coming months?',
      'q_FR': '9. Quelle compétence souhaitez-vous développer dans les prochains mois ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'إتقان حرفة أو عمل تطبيقي أو زراعي وصناعة منتج بيدي',
          'EN': 'Mastering a craft, practical skill, or agriculture and making items by hand',
          'FR': 'Maîtriser un métier, un geste pratique ou l’agriculture et créer soi-même',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'البرمجة أو التحليل التقني أو الهندسة أو العلوم التطبيقية',
          'EN': 'Programming, technical analysis, engineering, or applied sciences',
          'FR': 'Programmation, analyse technique, ingénierie ou sciences appliquées',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'الإدارة والمالية والمحاسبة والتسويق أو الفهم القانوني',
          'EN': 'Management, finance, accounting, marketing, or legal understanding',
          'FR': 'Gestion, finance, comptabilité, marketing ou compréhension juridique',
        },
      ],
    },
    {
      'q_AR': '10. كيف تفضّل التعلّم عندما ترى شخصاً خبيراً يعمل؟',
      'q_EN': '10. How do you prefer learning when watching an experienced practitioner?',
      'q_FR': '10. Comment préférez-vous apprendre en observant un professionnel expérimenté ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'ألاحظ حركة اليد والأداة والقياس ثم أجرّب بإشراف مناسب',
          'EN': 'Observe tool handling, grip, and measurement, then practice under guidance',
          'FR': 'Observer le geste, la mesure et l’outil, puis essayer avec encadrement',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'أسأل عن المبدأ الفني أو الهندسي وراء كل خطوة',
          'EN': 'Ask about the technical or engineering principle behind each step',
          'FR': 'Demander le principe technique ou d’ingénierie derrière chaque étape',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'أسأل عن كيفية تنظيم العمل وإدارة الوقت والتكلفة والعملاء',
          'EN': 'Ask how work, time, cost, and clients are organized',
          'FR': 'Demander comment s’organisent le temps, les coûts et les clients',
        },
      ],
    },
    {
      'q_AR': '11. ما رأيك في الجمع بين الدراسة النظرية والتدريب العملي؟',
      'q_EN': '11. What do you think about combining study with hands-on training?',
      'q_FR': '11. Que pensez-vous de l’alliance entre théorie et pratique ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أفضّل أن يكون الجانب التطبيقي والمهني هو الأساس والأكثر حضوراً',
          'EN': 'I prefer hands-on and practical work to be central and frequent',
          'FR': 'Je préfère que la pratique et le geste professionnel soient centraux',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'ممتاز بشرط أن يبنى على أساس علمي وهندسي وتقني متين',
          'EN': 'Great when built on a strong scientific, engineering, or tech foundation',
          'FR': 'Très utile sur une base scientifique, technique ou d’ingénierie solide',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'ممتاز بشرط أن يرتبط بالتحليل الإداري والاقتصادي والقانوني والعملي',
          'EN': 'Great when tied to business, economic, legal, and practical analysis',
          'FR': 'Très utile lié à l’analyse de gestion, économique ou juridique',
        },
      ],
    },
    {
      'q_AR': '12. أي مهمة تفضّل إنجازها في المنزل أو الحي أو المزرعة؟',
      'q_EN': '12. Which task would you rather do at home, in the neighborhood, or on a farm?',
      'q_FR': '12. Quelle tâche préférez-vous réaliser à la maison, au quartier ou à la ferme ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'إصلاح أو تركيب أو خياطة أو عناية بالنباتات والتربة والري',
          'EN': 'Repairing, fitting, sewing, or caring for plants, soil, and irrigation',
          'FR': 'Réparer, poser, coudre ou entretenir plantes, sols et arrosage',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'إعداد جهاز أو شبكة أو حل مشكلة تقنية أو قياس فني',
          'EN': 'Setting up a device or network or solving a technical issue',
          'FR': 'Configurer un appareil ou réseau ou résoudre un souci technique',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'تنظيم الميزانية أو جدول المصروفات أو خطة الفعالية والمنشورات',
          'EN': 'Organizing the budget, expense log, or event and outreach plan',
          'FR': 'Organiser le budget, le suivi des dépenses ou le plan d’action',
        },
      ],
    },
    {
      'q_AR': '13. كيف تقيّم صبرك عند تنفيذ عمل يحتاج وقتاً ودقة؟',
      'q_EN': '13. How do you rate your patience on tasks needing time and precision?',
      'q_FR': '13. Comment évaluez-vous votre patience sur un travail précis et long ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'أصبر حتى يكتمل العمل بإتقان ودون استعجال يضر بالجودة',
          'EN': 'I stay patient until the work is finished cleanly without rushing quality',
          'FR': 'Je reste patient jusqu’à une finition propre sans sacrifier la qualité',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'أصبر إذا كنت أتحقق من صحة منطق أو تجربة أو كود أو قياس',
          'EN': 'I stay patient when verifying logic, an experiment, code, or measurement',
          'FR': 'Je suis patient lorsque je vérifie une logique, un test ou un code',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'أصبر عندما أرى تقدماً واضحاً نحو هدف منظم ومحدد',
          'EN': 'I stay patient when seeing clear progress toward a defined goal',
          'FR': 'Je suis patient quand je vois une avancée claire vers un objectif',
        },
      ],
    },
    {
      'q_AR': '14. ما الذي يجعل المسار الحرفي أو العملي مناسباً لبعض الطلاب؟',
      'q_EN': '14. What makes a craft or practical pathway a good fit for some students?',
      'q_FR': '14. Qu’est-ce qui rend une voie pratique ou artisanale adaptée à certains élèves ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'لأنها تبرز المواهب العملية والمهارات اليدوية وتلبي احتياجات واقعية',
          'EN': 'It highlights practical talents and hand skills and meets real needs',
          'FR': 'Elle valorise les talents pratiques et manuels et répond à des besoins réels',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'ولكل طالب مسار يلائم قدراته سواء كان جامعياً أو مهنياً أو عملياً',
          'EN': 'Each student fits a path matching their strengths—academic or practical',
          'FR': 'Chaque élève a une voie adaptée à ses forces, académique ou pratique',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'كما يمكن الجمع بين الفهم العلمي والتقني والتطبيق العملي حسب الهدف',
          'EN': 'Scientific/technical understanding and practice can also complement each other',
          'FR': 'Sciences, technique et pratique peuvent aussi se compléter selon l’objectif',
        },
      ],
    },
    {
      'q_AR': '15. ما الخطوة العملية الأولى التي تفضل تجربتها؟',
      'q_EN': '15. Which first practical step would you prefer trying?',
      'q_FR': '15. Quelle première étape concrète préféreriez-vous tester ?',
      'opts': [
        {
          'group': 'CRAFT',
          'cap': 'CRAFT',
          'AR': 'تنفيذ نموذج بسيط في حرفة أو نجارة أو كهرباء أو سباكة أو خياطة أو زراعة',
          'EN': 'Build a simple model in a craft, carpentry, wiring, plumbing, sewing, or farming',
          'FR': 'Réaliser un modèle simple en métier, menuiserie, électricité, couture ou agriculture',
        },
        {
          'group': 'UNI',
          'cap': 'TECHNICAL',
          'AR': 'تجربة تمرين برمجي أو علمي أو هندسي أو صحي تمهيدي',
          'EN': 'Try an introductory coding, science, engineering, or health exercise',
          'FR': 'Essayer un exercice d’initiation en code, sciences, ingénierie ou santé',
        },
        {
          'group': 'UNI',
          'cap': 'ANALYTICAL',
          'AR': 'إعداد دراسة مبسطة أو ميزانية أو تحليل لموضوع إداري أو قانوني',
          'EN': 'Prepare a simple budget, case summary, or business/legal analysis',
          'FR': 'Préparer un budget simple ou une analyse de gestion ou juridique',
        },
      ],
    },
  ];

  static const List quiz2Questions = [
    {
      'q_AR': '1. هولاند (R/I/A): أي نشاط يشدّك أكثر في أوقات استكشافك؟',
      'q_EN': '1. Holland (R/I/A): Which activity draws you most during exploration?',
      'q_FR': '1. Holland (R/I/A) : Quelle activité vous attire le plus en exploration ?',
      'opts': [
        {
          'group': 'CRAFT',
          'riasec': 'R',
          'AR': 'العمل بالأدوات والنجارة والكهرباء والسباكة أو الزراعة العملية (الواقعي R)',
          'EN': 'Working with tools, carpentry, wiring, plumbing, or farming (Realistic R)',
          'FR': 'Outils, menuiserie, électricité, plomberie ou agriculture (Réaliste R)',
        },
        {
          'group': 'UNI',
          'riasec': 'I',
          'AR': 'البحث والتحليل وفهم الظواهر العلمية والتقنية والبرمجة (الاستقصائي I)',
          'EN': 'Researching, analyzing, and understanding science, tech, or coding (Investigative I)',
          'FR': 'Recherche, analyse et compréhension scientifique, tech ou code (Investigateur I)',
        },
        {
          'group': 'CRAFT',
          'riasec': 'A',
          'AR': 'التصميم والفنون والحرف والخياطة والتعبير الإبداعي الملموس (الفني A)',
          'EN': 'Design, arts, crafts, tailoring, and tangible creative expression (Artistic A)',
          'FR': 'Design, arts, artisanat, couture et expression créative (Artistique A)',
        },
      ],
    },
    {
      'q_AR': '2. هولاند (S/E/C): أي دور تفضّله عند العمل مع الآخرين؟',
      'q_EN': '2. Holland (S/E/C): Which role do you prefer when working with others?',
      'q_FR': '2. Holland (S/E/C) : Quel rôle préférez-vous avec les autres ?',
      'opts': [
        {
          'group': 'UNI',
          'riasec': 'S',
          'AR': 'مساعدة الآخرين والتواصل والإرشاد أو العمل الصحي والإنساني (الاجتماعي S)',
          'EN': 'Helping others, communicating, guiding, or health/service work (Social S)',
          'FR': 'Aider, communiquer, orienter ou travailler en santé/service (Social S)',
        },
        {
          'group': 'UNI',
          'riasec': 'E',
          'AR': 'المبادرة والإدارة والتسويق والأعمال والإقناع وقيادة فريق (المغامر E)',
          'EN': 'Taking initiative, managing, marketing, business, and leading (Enterprising E)',
          'FR': 'Initier, gérer, marketer, entreprendre et convaincre (Entreprenant E)',
        },
        {
          'group': 'UNI',
          'riasec': 'C',
          'AR': 'ترتيب السجلات والمحاسبة والبيانات والالتزام بالإجراءات بدقة (التقليدي C)',
          'EN': 'Organizing records, accounting, data, and following clear procedures (Conventional C)',
          'FR': 'Organiser dossiers, comptabilité, données et procédures (Conventionnel C)',
        },
      ],
    },
    {
      'q_AR': '3. ما نوع المشكلات التي تستمتع بحلها أكثر؟',
      'q_EN': '3. Which kind of problem do you enjoy solving most?',
      'q_FR': '3. Quel type de problème aimez-vous résoudre le plus ?',
      'opts': [
        {
          'group': 'CRAFT',
          'riasec': 'R',
          'AR': 'إصلاح أو تركيب أو ضبط قياس أو معالجة حالة عملية وميدانية',
          'EN': 'Repairing, assembling, adjusting measurements, or handling field tasks',
          'FR': 'Réparer, assembler, ajuster des mesures ou agir sur le terrain',
        },
        {
          'group': 'UNI',
          'riasec': 'I',
          'AR': 'اكتشاف سبب مشكلة تقنية أو علمية أو هندسية أو تحليلية',
          'EN': 'Finding the root cause of a technical, scientific, or engineering issue',
          'FR': 'Trouver la cause d’un problème technique, scientifique ou d’ingénierie',
        },
        {
          'group': 'UNI',
          'riasec': 'E',
          'AR': 'تنظيم مشروع أو سوق أو خطة عمل لتحقيق هدف واضح',
          'EN': 'Structuring a project, market plan, or initiative to reach a goal',
          'FR': 'Structurer un projet, un plan d’action ou une démarche commerciale',
        },
      ],
    },
    {
      'q_AR': '4. أي وصف يعبّر عن ميلك الواقعي (R) أو الاستقصائي (I)؟',
      'q_EN': '4. Which description fits your Realistic (R) or Investigative (I) side?',
      'q_FR': '4. Quelle description correspond à votre côté Réaliste (R) ou Investigateur (I) ?',
      'opts': [
        {
          'group': 'CRAFT',
          'riasec': 'R',
          'AR': 'أحب العمل المباشر باليد والأدوات والآلات والتربة والري والبناء',
          'EN': 'I like direct work with hands, tools, machines, soil, irrigation, and building',
          'FR': 'J’aime le travail direct avec mains, outils, sols, irrigation et montage',
        },
        {
          'group': 'UNI',
          'riasec': 'I',
          'AR': 'أحب القراءة العميقة والتحليل والبرمجة والتجارب والعلوم والهندسة',
          'EN': 'I like deep study, analysis, coding, experiments, science, and engineering',
          'FR': 'J’aime l’étude approfondie, l’analyse, le code, les tests et les sciences',
        },
        {
          'group': 'UNI',
          'riasec': 'C',
          'AR': 'أحب الجداول والأنظمة والمحاسبة والقواعد الواضحة والمراجعة الدقيقة',
          'EN': 'I like spreadsheets, systems, accounting, clear rules, and careful review',
          'FR': 'J’aime les tableaux, systèmes, comptabilité, règles et vérification',
        },
      ],
    },
    {
      'q_AR': '5. كيف تتفاعل مع الجوانب الإبداعية والاجتماعية؟',
      'q_EN': '5. How do you relate to creative and social activities?',
      'q_FR': '5. Quel est votre rapport aux activités créatives et sociales ?',
      'opts': [
        {
          'group': 'CRAFT',
          'riasec': 'A',
          'AR': 'أحب الابتكار الفني والحرفي والتصميم والخياطة وصناعة أشكال جديدة',
          'EN': 'I enjoy artistic/craft creation, design, tailoring, and making new forms',
          'FR': 'J’aime la création artistique/artisanale, le design, la couture et l’innovation',
        },
        {
          'group': 'UNI',
          'riasec': 'S',
          'AR': 'أحب الشرح والتعاون وفهم الناس وخدمة المجتمع أو المجال الصحي',
          'EN': 'I enjoy explaining, collaborating, understanding people, and health/community work',
          'FR': 'J’aime expliquer, coopérer, comprendre les autres et le domaine santé/social',
        },
        {
          'group': 'UNI',
          'riasec': 'E',
          'AR': 'أحب العرض والتفاوض وإدارة المبادرات والأعمال والتسويق',
          'EN': 'I enjoy pitching, negotiating, managing initiatives, business, and marketing',
          'FR': 'J’aime présenter, négocier, gérer des initiatives, affaires et marketing',
        },
      ],
    },
    {
      'q_AR': '6. في المدرسة أو الجامعة، ما أكثر نشاط يشدّك؟',
      'q_EN': '6. At school or university, which activity engages you most?',
      'q_FR': '6. À l’école ou à l’université, quelle activité vous mobilise le plus ?',
      'opts': [
        {
          'group': 'UNI',
          'riasec': 'I',
          'AR': 'حل مسائل معقدة أو مشاريع علمية وتقنية وهندسية',
          'EN': 'Solving complex problems or science, tech, and engineering projects',
          'FR': 'Résoudre des problèmes complexes ou des projets scientifiques et techniques',
        },
        {
          'group': 'UNI',
          'riasec': 'C',
          'AR': 'تنظيم الملفات والميزانيات والمواد القانونية أو الإدارية بدقة',
          'EN': 'Organizing files, budgets, and legal or business coursework accurately',
          'FR': 'Organiser dossiers, budgets et cours de gestion ou droit avec rigueur',
        },
        {
          'group': 'CRAFT',
          'riasec': 'R',
          'AR': 'التطبيق العملي في الورش والمختبرات والزراعة والأعمال الميدانية',
          'EN': 'Hands-on practice in workshops, labs, farming, and fieldwork',
          'FR': 'Pratique concrète en ateliers, laboratoires, agriculture et terrain',
        },
      ],
    },
    {
      'q_AR': '7. أي مهنة أو نشاط يبدو الأقرب لميلك في نموذج هولاند؟',
      'q_EN': '7. Which activity feels closest to your interest in Holland’s model?',
      'q_FR': '7. Quelle activité semble la plus proche de votre intérêt selon Holland ?',
      'opts': [
        {
          'group': 'UNI',
          'riasec': 'E',
          'AR': 'إدارة الأعمال والتسويق وقيادة المشاريع والتفاوض',
          'EN': 'Business management, marketing, leading projects, and negotiation',
          'FR': 'Gestion d’entreprise, marketing, pilotage de projets et négociation',
        },
        {
          'group': 'CRAFT',
          'riasec': 'A',
          'AR': 'الفنون والحرف والتصميم والخياطة والابتكار اليدوي',
          'EN': 'Arts, crafts, design, tailoring, and hands-on creativity',
          'FR': 'Arts, artisanat, design, couture et créativité manuelle',
        },
        {
          'group': 'UNI',
          'riasec': 'S',
          'AR': 'التواصل والإرشاد والعمل الصحي والخدمي التعاوني',
          'EN': 'Communication, guidance, and health or collaborative service work',
          'FR': 'Communication, accompagnement et travail de santé ou de service',
        },
      ],
    },
    {
      'q_AR': '8. ما مدى حبك للعمل المنظّم القائم على قواعد واضحة؟',
      'q_EN': '8. How much do you like structured work based on clear rules?',
      'q_FR': '8. Aimez-vous le travail structuré reposant sur des règles claires ?',
      'opts': [
        {
          'group': 'UNI',
          'riasec': 'C',
          'AR': 'أرتاح جداً للوضوح والنظام والمحاسبة والأنظمة والقوانين المحددة',
          'EN': 'Very comfortable with clarity, order, accounting, systems, and legal rules',
          'FR': 'Très à l’aise avec la clarté, l’ordre, la comptabilité et les règles',
        },
        {
          'group': 'CRAFT',
          'riasec': 'R',
          'AR': 'أفضّل القواعد العملية المتعلقة بالسلامة والقياس والتنفيذ السليم',
          'EN': 'Prefer practical rules tied to safety, measurement, and proper execution',
          'FR': 'Je préfère les règles pratiques de sécurité, mesure et exécution',
        },
        {
          'group': 'CRAFT',
          'riasec': 'A',
          'AR': 'أفضّل مساحة حرية أكبر للإبداع والتجديد وتشكيل الأفكار',
          'EN': 'Prefer more room for creativity, renewal, and shaping ideas',
          'FR': 'Je préfère davantage d’espace pour créer, innover et façonner',
        },
      ],
    },
    {
      'q_AR': '9. عند العمل في فريق، كيف تضيف قيمة؟',
      'q_EN': '9. When working in a team, how do you add value?',
      'q_FR': '9. En équipe, comment apportez-vous de la valeur ?',
      'opts': [
        {
          'group': 'UNI',
          'riasec': 'S',
          'AR': 'أقرّب وجهات النظر وأدعم الزملاء وأوضح الرسالة للآخرين',
          'EN': 'Bridge viewpoints, support teammates, and clarify messages for others',
          'FR': 'Rapprocher les points de vue, soutenir l’équipe et clarifier le message',
        },
        {
          'group': 'UNI',
          'riasec': 'I',
          'AR': 'أتحقق من الحقائق والبيانات والمنطق التقني أو العلمي',
          'EN': 'Verify facts, data, and technical or scientific logic',
          'FR': 'Vérifier les faits, données et la logique technique ou scientifique',
        },
        {
          'group': 'CRAFT',
          'riasec': 'R',
          'AR': 'أتولى التنفيذ العملي واليدوي أو الميداني بدقة وأمان',
          'EN': 'Handle hands-on, manual, or field execution accurately and safely',
          'FR': 'Assurer l’exécution pratique, manuelle ou sur le terrain en sécurité',
        },
      ],
    },
    {
      'q_AR': '10. أي مجال يثير فضولك أكثر حول المستقبل؟',
      'q_EN': '10. Which future topic sparks your curiosity most?',
      'q_FR': '10. Quel sujet d’avenir pique le plus votre curiosité ?',
      'opts': [
        {
          'group': 'UNI',
          'riasec': 'I',
          'AR': 'التقنية والبرمجة والهندسة والعلوم والطب والصيدلة',
          'EN': 'Tech, coding, engineering, sciences, medicine, and pharmacy',
          'FR': 'Tech, code, ingénierie, sciences, médecine et pharmacie',
        },
        {
          'group': 'UNI',
          'riasec': 'E',
          'AR': 'ريادة الأعمال والتمويل والأسواق والإدارة والقانون',
          'EN': 'Entrepreneurship, finance, markets, management, and law',
          'FR': 'Entrepreneuriat, finance, marchés, gestion et droit',
        },
        {
          'group': 'CRAFT',
          'riasec': 'R',
          'AR': 'الزراعة العملية والبيئة والحرف والصناعات التطبيقية',
          'EN': 'Practical agriculture, environment, crafts, and applied trades',
          'FR': 'Agriculture pratique, environnement, métiers et savoir-faire appliqués',
        },
      ],
    },
    {
      'q_AR': '11. كيف تفضّل التعامل مع الأشياء الملموسة؟',
      'q_EN': '11. How do you prefer dealing with tangible objects and materials?',
      'q_FR': '11. Comment préférez-vous interagir avec des objets et matières concrètes ?',
      'opts': [
        {
          'group': 'CRAFT',
          'riasec': 'R',
          'AR': 'أحب فحصها وتركيبها وتعديلها والعمل بها مباشرة',
          'EN': 'I like inspecting, assembling, adjusting, and working with them directly',
          'FR': 'J’aime les examiner, assembler, ajuster et les utiliser directement',
        },
        {
          'group': 'CRAFT',
          'riasec': 'A',
          'AR': 'أحب تنسيق ألوانها وشكلها وخياطتها أو إخراجها بصورة جمالية أو حرفية',
          'EN': 'I like styling, tailoring, or shaping them artistically or craft-wise',
          'FR': 'J’aime harmoniser formes, couleurs, couture ou réalisation artisanale',
        },
        {
          'group': 'UNI',
          'riasec': 'C',
          'AR': 'أحب جردها وتصنيفها وتوثيق بياناتها وتنظيم مخزونها',
          'EN': 'I like cataloging, classifying, documenting data, and organizing inventory',
          'FR': 'J’aime inventorier, classer, documenter et organiser le stock',
        },
      ],
    },
    {
      'q_AR': '12. ما مدى ارتياحك للحديث والعرض أمام الآخرين؟',
      'q_EN': '12. How comfortable are you speaking and presenting to others?',
      'q_FR': '12. Êtes-vous à l’aise pour parler et présenter devant d’autres personnes ?',
      'opts': [
        {
          'group': 'UNI',
          'riasec': 'E',
          'AR': 'أستمتع بعرض الأفكار وإقناع الآخرين وقيادة النقاش',
          'EN': 'I enjoy pitching ideas, persuading others, and leading discussions',
          'FR': 'J’aime présenter des idées, convaincre et animer la discussion',
        },
        {
          'group': 'UNI',
          'riasec': 'S',
          'AR': 'أفضّل الحوار الداعم والشرح الودي ومساعدة من يسأل',
          'EN': 'I prefer supportive dialogue, friendly explanation, and helping learners',
          'FR': 'Je préfère l’échange bienveillant, l’explication claire et l’entraide',
        },
        {
          'group': 'UNI',
          'riasec': 'I',
          'AR': 'أفضّل أن يكون حديثي مبنياً على تحليل وأدلة واضحة ومحددة',
          'EN': 'I prefer keeping my remarks focused on clear analysis and evidence',
          'FR': 'Je préfère m’appuyer sur une analyse et des preuves précises',
        },
      ],
    },
    {
      'q_AR': '13. أي نمط من النجاح تراه أقرب لطموحك؟',
      'q_EN': '13. Which style of success feels closest to your ambition?',
      'q_FR': '13. Quel type de réussite correspond le mieux à votre ambition ?',
      'opts': [
        {
          'group': 'UNI',
          'riasec': 'E',
          'AR': 'بناء مشروع أو إدارة فريق أو تحقيق أثر إداري أو اقتصادي أو قانوني',
          'EN': 'Building a venture, leading a team, or making business/legal impact',
          'FR': 'Créer un projet, diriger une équipe ou avoir un impact gestion/droit',
        },
        {
          'group': 'UNI',
          'riasec': 'I',
          'AR': 'إتقان مجال علمي أو تقني أو هندسي أو صحي متقدم',
          'EN': 'Mastering an advanced science, tech, engineering, or health field',
          'FR': 'Maîtriser un domaine scientifique, technique, ingénierie ou santé',
        },
        {
          'group': 'CRAFT',
          'riasec': 'R',
          'AR': 'إتقان حرفة أو مهنة تطبيقية أو زراعية والاعتماد على مهارتي العملية',
          'EN': 'Mastering a craft, practical trade, or farming and relying on my skill',
          'FR': 'Maîtriser un métier, une pratique ou l’agriculture par mon savoir-faire',
        },
      ],
    },
    {
      'q_AR': '14. كيف تتعامل مع التفاصيل الإجرائية والنظامية؟',
      'q_EN': '14. How do you handle procedural and regulatory details?',
      'q_FR': '14. Comment gérez-vous les détails procéduraux et réglementaires ?',
      'opts': [
        {
          'group': 'UNI',
          'riasec': 'C',
          'AR': 'ألتزم بها بدقة لأنها تحفظ النظام وتمنع الأخطاء والمخالفات',
          'EN': 'Follow them carefully because they preserve order and prevent errors',
          'FR': 'Les suivre rigoureusement pour préserver l’ordre et éviter les erreurs',
        },
        {
          'group': 'UNI',
          'riasec': 'S',
          'AR': 'أحرص أن تكون واضحة ومفهومة ومفيدة للناس في تعاملاتهم',
          'EN': 'Ensure they are clear, understandable, and helpful to people',
          'FR': 'Veiller à ce qu’elles soient claires et utiles pour chacun',
        },
        {
          'group': 'CRAFT',
          'riasec': 'A',
          'AR': 'أفضّل المرونة والابتكار مع الالتزام بالحد الأدنى الضروري للسلامة',
          'EN': 'Prefer flexibility and creativity while keeping essential safety limits',
          'FR': 'Préférer la souplesse et la créativité tout en respectant la sécurité',
        },
      ],
    },
    {
      'q_AR': '15. ما الخلاصة الأقرب لميولك في اختبار هولاند؟',
      'q_EN': '15. Which summary fits your Holland interest profile best?',
      'q_FR': '15. Quelle synthèse reflète le mieux votre profil selon Holland ?',
      'opts': [
        {
          'group': 'UNI',
          'riasec': 'I',
          'AR': 'يميل نحو الاستكشاف والتحليل والعلوم والتقنية والهندسة والصحة',
          'EN': 'Leans toward inquiry, analysis, science, tech, engineering, and health',
          'FR': 'Plutôt orienté recherche, analyse, sciences, tech, ingénierie et santé',
        },
        {
          'group': 'UNI',
          'riasec': 'E',
          'AR': 'يميل نحو الإدارة والأعمال والتسويق والقانون والتنظيم والتواصل',
          'EN': 'Leans toward business, management, marketing, law, order, and people',
          'FR': 'Plutôt orienté gestion, commerce, marketing, droit, cadre et relationnel',
        },
        {
          'group': 'CRAFT',
          'riasec': 'R',
          'AR': 'يميل نحو التطبيق العملي والحرف والنجارة والكهرباء والسباكة والخياطة والزراعة',
          'EN': 'Leans toward hands-on practice, crafts, carpentry, wiring, plumbing, tailoring, farming',
          'FR': 'Plutôt orienté pratique, métiers, menuiserie, électricité, couture et agriculture',
        },
      ],
    },
  ];

  static const List quiz3Questions = [
    {
      'q_AR': '1. بعد يوم دراسي أو عملي حافل، كيف تستعيد طاقتك؟',
      'q_EN': '1. After a busy study or work day, how do you recharge your energy?',
      'q_FR': '1. Après une journée chargée, comment rechargez-vous votre énergie ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'E / T',
          'AR': 'أحب التفاعل ومراجعة إنجازاتي والتخطيط للخطوة التالية (انفتاح وإنجاز)',
          'EN': 'Interacting, reviewing accomplishments, and planning next steps (Extraverted / Achievement)',
          'FR': 'Échanger, revoir mes progrès et planifier la suite (Extraverti / Accomplissement)',
        },
        {
          'group': 'UNI',
          'val': 'AUTONOMY',
          'mbti': 'I / N',
          'AR': 'أفضّل هدوءاً خاصاً لتأمل أفكاري واستكشاف اهتماماتي بحرية (تركيز داخلي واستقلالية)',
          'EN': 'Quiet time alone to reflect on ideas and explore freely (Introverted / Autonomy)',
          'FR': 'Un temps calme pour réfléchir à mes idées en liberté (Introverti / Autonomie)',
        },
        {
          'group': 'CRAFT',
          'val': 'STABILITY',
          'mbti': 'S / J',
          'AR': 'أرتاح لروتين هادئ ومرتب أو عمل عملي بسيط يجدد نشاطي (حسية وتنظيم واستقرار)',
          'EN': 'A calm, orderly routine or simple practical activity refreshes me (Sensing & Judging / Stability)',
          'FR': 'Une routine calme et ordonnée ou un geste pratique simple (Sensoriel & Jugement / Stabilité)',
        },
      ],
    },
    {
      'q_AR': '2. عند تكوين رأي أو قرار، ما الذي يغلب عليك غالباً؟',
      'q_EN': '2. When forming a judgment or decision, what usually guides you more?',
      'q_FR': '2. Lors d’une décision, qu’est-ce qui vous guide le plus souvent ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'T / J',
          'AR': 'المنطق والمعايير والنتائج العملية والوضوح في الوصول للهدف',
          'EN': 'Logic, criteria, practical results, and clarity toward the goal',
          'FR': 'La logique, les critères, les résultats concrets et la clarté',
        },
        {
          'group': 'UNI',
          'val': 'AUTONOMY',
          'mbti': 'N / P',
          'AR': 'الرؤية المستقبلية والاحتمالات الجديدة والمرونة في اكتشاف الحلول',
          'EN': 'Future vision, new possibilities, and flexibility exploring solutions',
          'FR': 'La vision d’avenir, les nouvelles pistes et la souplesse d’exploration',
        },
        {
          'group': 'CRAFT',
          'val': 'STABILITY',
          'mbti': 'S / F',
          'AR': 'الواقع المباشر والالتزام بالمسؤولية ومراعاة أثر القرار على الناس والعمل',
          'EN': 'Direct reality, responsibility, and care for how decisions affect people and work',
          'FR': 'Le concret, le sens des responsabilités et l’impact humain et pratique',
        },
      ],
    },
    {
      'q_AR': '3. أي قيمة مهنية تعتبرها الأهم بالنسبة لك في العمل المستقبلي؟',
      'q_EN': '3. Which work value matters most to you for your future career?',
      'q_FR': '3. Quelle valeur professionnelle jugez-vous prioritaire pour votre avenir ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'E / T',
          'AR': 'قيمة الإنجاز والتقدم والنمو والتميز وتحقيق نتائج واضحة',
          'EN': 'Value of achievement, advancement, growth, and measurable results',
          'FR': 'Valeur d’accomplissement, de progression et de résultats tangibles',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'N / P',
          'AR': 'قيمة الاستقلالية والإبداع والعمل الحر أو الحرفي والتطبيقي المرن',
          'EN': 'Value of autonomy, creativity, and flexible craft or practical work',
          'FR': 'Valeur d’autonomie, de créativité et de pratique souple ou artisanale',
        },
        {
          'group': 'UNI',
          'val': 'STABILITY',
          'mbti': 'S / J',
          'AR': 'قيمة الاستقرار والأمان الوظيفي والنظام والخدمة الموثوقة',
          'EN': 'Value of stability, security, clear structure, and reliable service',
          'FR': 'Valeur de stabilité, de sécurité, de cadre clair et de service fiable',
        },
      ],
    },
    {
      'q_AR': '4. كيف تتعامل مع الجداول والمواعيد النهائية؟',
      'q_EN': '4. How do you handle schedules and deadlines?',
      'q_FR': '4. Comment gérez-vous les plannings et les échéances ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'STABILITY',
          'mbti': 'J',
          'AR': 'أفضّل تحديد خطة ومواعيد مبكرة وإنهاء المهام بانتظام قبل الموعد',
          'EN': 'Prefer early plans and deadlines and finishing steadily ahead of time',
          'FR': 'Préférer un plan et des échéances claires et avancer régulièrement',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'P',
          'AR': 'أفضّل مرونة أكبر وتكيّفاً مع سير العمل والتجربة دون قيود صارمة زائدة',
          'EN': 'Prefer more flexibility adapting with the work and testing without rigid limits',
          'FR': 'Préférer de la souplesse et l’adaptation selon l’avancement concret',
        },
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'T / J',
          'AR': 'أركّز على إنجاز الأهم أولاً بكفاءة عالية وجودة واضحة',
          'EN': 'Focus on completing top priorities first with high efficiency and quality',
          'FR': 'Prioriser l’essentiel avec efficacité et un haut niveau de qualité',
        },
      ],
    },
    {
      'q_AR': '5. عند تعلم مهارة جديدة، ماذا تفضل أن تركز عليه؟',
      'q_EN': '5. When learning a new skill, what do you prefer focusing on?',
      'q_FR': '5. En apprenant une compétence, sur quoi préférez-vous vous concentrer ?',
      'opts': [
        {
          'group': 'CRAFT',
          'val': 'STABILITY',
          'mbti': 'S',
          'AR': 'الحقائق والخطوات المباشرة والتطبيق العملي خطوة بعد خطوة',
          'EN': 'Concrete facts, direct steps, and step-by-step practical application',
          'FR': 'Les faits concrets, étapes directes et mise en pratique progressive',
        },
        {
          'group': 'UNI',
          'val': 'AUTONOMY',
          'mbti': 'N',
          'AR': 'المفاهيم والروابط العامة والأفكار الجديدة وكيف تتطور مستقبلاً',
          'EN': 'Concepts, big-picture connections, new ideas, and future potential',
          'FR': 'Les concepts, liens globaux, idées nouvelles et potentiel futur',
        },
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'T',
          'AR': 'كيف أتقنها بسرعة وكفاءة وأستخدمها في حل مشكلات واقعية',
          'EN': 'How to master it efficiently and apply it to solve real problems',
          'FR': 'Comment la maîtriser efficacement pour résoudre des problèmes concrets',
        },
      ],
    },
    {
      'q_AR': '6. في المواقف التي تحتاج حسماً، كيف تتصرف؟',
      'q_EN': '6. In situations requiring a firm call, how do you act?',
      'q_FR': '6. Face à une situation exigeant une décision nette, comment agissez-vous ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'T',
          'AR': 'أزن المعطيات بموضوعية وأتخذ القرار الأنسب للنتيجة والنظام',
          'EN': 'Weigh facts objectively and make the best decision for outcome and order',
          'FR': 'Peser objectivement les faits et choisir la meilleure issue',
        },
        {
          'group': 'UNI',
          'val': 'STABILITY',
          'mbti': 'F',
          'AR': 'أوازن بين المنطق ومراعاة الناس والاحترام والانسجام في الفريق',
          'EN': 'Balance logic with care for people, respect, and team harmony',
          'FR': 'Équilibrer logique, attention aux personnes, respect et cohésion',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'P',
          'AR': 'أجرّب الحل العملي الأنسب وأبقي الباب مفتوحاً للتطوير إذا لزم',
          'EN': 'Test the practical option and stay open to refining it if needed',
          'FR': 'Tester l’option pratique et rester ouvert à l’ajustement',
        },
      ],
    },
    {
      'q_AR': '7. ما الذي يجعلك تشعر أن وقتك في الدراسة أو العمل له معنى؟',
      'q_EN': '7. What makes your study or work time feel meaningful?',
      'q_FR': '7. Qu’est-ce qui donne du sens à votre temps d’étude ou de travail ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'ACHIEVEMENT',
          'AR': 'التقدم الواضح وإتقان مهارة أو تخصص يفتح لي آفاقاً جيدة',
          'EN': 'Clear progress and mastering a field or skill that opens real doors',
          'FR': 'Une progression nette et la maîtrise d’un domaine porteur',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'AUTONOMY',
          'AR': 'الابتكار والعمل بروح مستقلة أو في حرفة وصنعة أحبها',
          'EN': 'Creating and working with independence or in a craft I genuinely like',
          'FR': 'Créer et travailler avec autonomie ou dans un métier qui me plaît',
        },
        {
          'group': 'UNI',
          'val': 'STABILITY',
          'mbti': 'STABILITY',
          'AR': 'المساهمة المفيدة والموثوقة في بيئة مستقرة ومنظمة تخدم الناس',
          'EN': 'Making reliable, useful contributions in a stable, organized setting',
          'FR': 'Contribuer de façon fiable et utile dans un cadre stable et structuré',
        },
      ],
    },
    {
      'q_AR': '8. كيف تفضّل أن يراك الآخرون في عملك أو دراستك؟',
      'q_EN': '8. How do you prefer others to see you in your study or work?',
      'q_FR': '8. Comment souhaitez-vous que l’on vous perçoive dans vos études ou votre travail ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'E / T',
          'AR': 'شخصاً منجزاً ومبادراً وقادراً على التحليل وإدارة المسؤوليات',
          'EN': 'Accomplished, proactive, and capable of analysis and responsibility',
          'FR': 'Réalisateur, proactif et capable d’analyse et de responsabilité',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'I / N',
          'AR': 'شخصاً مبتكراً ومستقلاً وصاحب فكرة أو مهارة خاصة متميزة',
          'EN': 'Innovative, independent, and someone with a distinct idea or skill',
          'FR': 'Créatif, autonome et porteur d’une idée ou d’un savoir-faire propre',
        },
        {
          'group': 'CRAFT',
          'val': 'STABILITY',
          'mbti': 'S / J',
          'AR': 'شخصاً يعتمد عليه في الإتقان والالتزام والعمل العملي المنضبط',
          'EN': 'Dependable in thoroughness, commitment, and disciplined execution',
          'FR': 'Fiable dans la rigueur, l’engagement et l’exécution concrète',
        },
      ],
    },
    {
      'q_AR': '9. عندما تواجه ضغطاً أو كثافة في المهام، كيف تتصرف؟',
      'q_EN': '9. When facing pressure or heavy workload, how do you cope?',
      'q_FR': '9. Face à la pression ou à une charge importante, comment réagissez-vous ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'T / J',
          'AR': 'أرتّب الأولويات وأركّز على إنهاء المطلوب خطوة بعد خطوة',
          'EN': 'Prioritize tasks and focus on finishing what is needed step by step',
          'FR': 'Hiérarchiser les priorités et avancer méthodiquement',
        },
        {
          'group': 'UNI',
          'val': 'STABILITY',
          'mbti': 'S / F',
          'AR': 'أحافظ على هدوئي وأتمسك بالخطوات المعتادة والواضحة وأطلب العون عند الحاجة',
          'EN': 'Stay calm, stick to clear familiar steps, and ask for help when needed',
          'FR': 'Garder mon calme, suivre des repères clairs et demander de l’aide si besoin',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'N / P',
          'AR': 'أبحث عن طريقة أسرع وأبسط لأداء المهمة دون تعقيد زائد',
          'EN': 'Look for a faster, simpler way to complete the task without extra friction',
          'FR': 'Chercher une façon plus simple et fluide de réaliser la tâche',
        },
      ],
    },
    {
      'q_AR': '10. ما مدى أهمية التوازن بين الدخل والراحة النفسية والرضا المهني؟',
      'q_EN': '10. How important is balance among income, peace of mind, and career satisfaction?',
      'q_FR': '10. Quelle place accordez-vous à l’équilibre entre revenu, sérénité et satisfaction ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'ACHIEVEMENT',
          'AR': 'مهم جداً وأربطه بالتطور المهني والفرص والنجاح المستمر',
          'EN': 'Very important, tied to career growth, opportunities, and steady progress',
          'FR': 'Très important, lié à l’évolution professionnelle et aux opportunités',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'AUTONOMY',
          'AR': 'مهم جداً وأفضّل مساراً يمنحني حرية أكبر وانسجاماً مع ميولي',
          'EN': 'Very important, favoring a path with greater freedom and personal fit',
          'FR': 'Très important, en privilégiant la liberté et l’accord avec mes goûts',
        },
        {
          'group': 'UNI',
          'val': 'STABILITY',
          'mbti': 'STABILITY',
          'AR': 'مهم جداً وأقدّر الاستقرار والوضوح والبيئة العملية المريحة والآمنة',
          'EN': 'Very important, valuing stability, clarity, and a safe, comfortable setting',
          'FR': 'Très important, avec un goût marqué pour la stabilité et la clarté',
        },
      ],
    },
    {
      'q_AR': '11. في اختيار التخصص أو المسار، ما الذي يقلقك أكثر؟',
      'q_EN': '11. When choosing a major or pathway, what worries you most?',
      'q_FR': '11. Lors du choix d’une filière ou d’une voie, qu’est-ce qui vous inquiète le plus ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'ACHIEVEMENT',
          'AR': 'أن أختار مساراً لا يناسب قدراتي أو يحدّ من فرص تطوري',
          'EN': 'Choosing a path that does not fit my abilities or limits my growth',
          'FR': 'Choisir une voie peu adaptée à mes capacités ou limitant mon évolution',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'AUTONOMY',
          'AR': 'أن أُجبر على مسار جامد لا يوافق شخصيتي أو موهبتي الفعلية',
          'EN': 'Being pushed into a rigid path that does not match my personality or talent',
          'FR': 'Être enfermé dans un cadre rigide éloigné de ma personnalité ou mon talent',
        },
        {
          'group': 'UNI',
          'val': 'STABILITY',
          'mbti': 'STABILITY',
          'AR': 'عدم وضوح الخطوات أو التسرع دون دراسة واقعية للخيارات',
          'EN': 'Unclear steps or rushing ahead without realistic exploration of options',
          'FR': 'Le manque de repères ou la précipitation sans réflexion réaliste',
        },
      ],
    },
    {
      'q_AR': '12. كيف تفضّل تلقي التعليمات أو التوجيه؟',
      'q_EN': '12. How do you prefer receiving instructions or guidance?',
      'q_FR': '12. Comment préférez-vous recevoir des consignes ou des conseils ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'T / J',
          'AR': 'أهداف واضحة ومعايير نجاح محددة لأتمكن من قياس تقدمي',
          'EN': 'Clear goals and success criteria so I can measure my progress',
          'FR': 'Des objectifs clairs et des critères pour mesurer mes progrès',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'N / P',
          'AR': 'إطار عام يترك لي مساحة للفهم والتجربة والابتكار بطريقتي',
          'EN': 'A general frame that gives me room to understand, test, and innovate',
          'FR': 'Un cadre général laissant place à la compréhension, l’essai et l’initiative',
        },
        {
          'group': 'CRAFT',
          'val': 'STABILITY',
          'mbti': 'S / F',
          'AR': 'شرح واضح ومباشر ومثال عملي يجنّبني اللبس والخطأ',
          'EN': 'Clear, direct explanation and a practical example to avoid confusion',
          'FR': 'Une explication claire et un exemple concret pour éviter toute erreur',
        },
      ],
    },
    {
      'q_AR': '13. أي جملة تعبّر عن أسلوبك في التفكير؟',
      'q_EN': '13. Which statement best describes your thinking style?',
      'q_FR': '13. Quelle phrase décrit le mieux votre façon de penser ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'T',
          'AR': 'أبحث عن السبب والمنطق والمقارنة الموضوعية قبل الحكم',
          'EN': 'Look for cause, logic, and objective comparison before judging',
          'FR': 'Chercher la logique, les causes et comparer objectivement',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'N',
          'AR': 'أربط الأفكار ببعضها وأتخيل كيف يمكن تطويرها أو تطبيقها بشكل جديد',
          'EN': 'Connect ideas together and imagine how to develop or apply them freshly',
          'FR': 'Relier les idées et imaginer de nouvelles façons de les appliquer',
        },
        {
          'group': 'CRAFT',
          'val': 'STABILITY',
          'mbti': 'S',
          'AR': 'أعتمد على الملاحظة الواقعية والخبرة المباشرة والخطوات الملموسة',
          'EN': 'Rely on realistic observation, direct experience, and concrete steps',
          'FR': 'M’appuyer sur l’observation concrète, l’expérience et les faits',
        },
      ],
    },
    {
      'q_AR': '14. ما دور القيم المهنية في اختيار المسار الجامعي أو الحرفي؟',
      'q_EN': '14. What role do work values play in choosing a university or craft path?',
      'q_FR': '14. Quel rôle jouent les valeurs dans le choix d’une voie universitaire ou pratique ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'ACHIEVEMENT',
          'AR': 'تساعدني على اختيار مسار يتوافق مع طموحي وقدرتي على الاستمرار والتفوق',
          'EN': 'Helps pick a path matching my ambition and ability to sustain effort',
          'FR': 'Aide à choisir une voie en phase avec mon ambition et ma persévérance',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'AUTONOMY',
          'AR': 'تساعدني على الجمع بين ما أحب وما أتقن سواء في الدراسة أو الحرفة والعمل العملي',
          'EN': 'Helps align what I enjoy and do well—whether in study, craft, or field work',
          'FR': 'Aide à relier ce que j’aime et ce que je sais faire, en études ou en pratique',
        },
        {
          'group': 'UNI',
          'val': 'STABILITY',
          'mbti': 'STABILITY',
          'AR': 'تساعدني على بناء قرار متوازن يحترم الواقع والظروف ولا يعتمد على التخمين',
          'EN': 'Helps build a balanced choice grounded in reality rather than guesswork',
          'FR': 'Aide à bâtir un choix équilibré et réaliste sans improvisation',
        },
      ],
    },
    {
      'q_AR': '15. ما الخطوة الأنسب بعد قراءة ملخص شخصيتك وقيمك؟',
      'q_EN': '15. What is the best next step after reading your personality & values summary?',
      'q_FR': '15. Quelle est la meilleure étape après le bilan de personnalité et valeurs ?',
      'opts': [
        {
          'group': 'UNI',
          'val': 'ACHIEVEMENT',
          'mbti': 'ACHIEVEMENT',
          'AR': 'استعراض التخصصات الجامعية المرتبطة وقراءة تفاصيل المهارات والخطوات العملية',
          'EN': 'Review matching university majors and read required skills and next steps',
          'FR': 'Consulter les filières universitaires associées, compétences et étapes',
        },
        {
          'group': 'CRAFT',
          'val': 'AUTONOMY',
          'mbti': 'AUTONOMY',
          'AR': 'استعراض المسارات الحرفية والعملية والزراعية وتجربة خطوة تطبيقية آمنة',
          'EN': 'Review craft, practical, and agricultural pathways and try a safe first step',
          'FR': 'Consulter les parcours pratiques, métiers ou agricoles et tester en sécurité',
        },
        {
          'group': 'UNI',
          'val': 'STABILITY',
          'mbti': 'STABILITY',
          'AR': 'مناقشة النتيجة الاسترشادية مع الأسرة أو المرشد الأكاديمي والاطلاع على الكتب',
          'EN': 'Discuss the guidance result with family or an advisor and explore the library',
          'FR': 'Échanger sur ce résultat indicatif avec la famille ou un conseiller et lire',
        },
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
   
