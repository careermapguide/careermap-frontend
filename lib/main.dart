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

  // 4 اختبارات مستقلة؛ كل اختبار يُفتح في نافذة/عرض خاص به داخل "اختبر نفسك"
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

  // أسئلة الاختبار 0 (المجال الدراسي والشخصية الأكاديمية — 15 سؤالاً)
  static const List> quiz0Questions = [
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
