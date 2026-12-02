import 'package:flutter/material.dart';

void main() {
  runApp(const CareerMapApp());
}

enum AppLang { ar, en, es, fr }

enum NavSection { majors, quizzes, library, community }

const Color kNavy = Color(0xFF0F294A);
const Color kBlue = Color(0xFF1D4ED8);
const Color kGold = Color(0xFFC59B27);
const Color kBg = Color(0xFFF8FAFC);

class CareerMapApp extends StatefulWidget {
  const CareerMapApp({super.key});

  @override
  State<CareerMapApp> createState() => _CareerMapAppState();
}

class _CareerMapAppState extends State<CareerMapApp> {
  AppLang lang = AppLang.ar;
  NavSection section = NavSection.majors;

  String selectedDomain = 'all';
  String trackKind = 'all';
  String searchText = '';
  final _searchController = TextEditingController();

  // حالة الاختبارات الثلاثة (20 سؤالاً لكل اختبار)
  int? activeQuizIndex; // 0: المجال الدراسي، 1: الحرفية والعملية، 2: أسلوب العمل
  int questionStep = 0;
  final quizAnswers = <String>[];

  // حالة المكتبة
  String selectedShelf = 'all';

  // حالة التعليقات المحمية
  String senderRole = 'طالب';
  final _authorController = TextEditingController();
  final _commentController = TextEditingController();
  String? commentFeedback;
  bool commentAccepted = false;

  final commentsList = [
    {
      'role': 'طالب',
      'author': 'مشارك تجريبي',
      'text':
          'يساعد الدليل على مقارنة التخصصات الجامعية والمسارات الحرفية والعملية بوضوح.',
    },
    {
      'role': 'ولي أمر',
      'author': 'ولي أمر',
      'text':
          'وجود تنويه أن النتائج استرشادية وليست مضمونة 100% خطوة واقعية ومهمة للأسرة.',
    },
    {
      'role': 'جامعة',
      'author': 'جهة إرشاد أكاديمي',
      'text':
          'الربط بين التخصصات والاختبارات الثلاثة والكتب والمرجعيات يخدم الطلبة في بداية القرار.',
    },
  ];

  static const uiText = {
    AppLang.ar: {
      'brandTitle': 'CareerMap',
      'tagline': 'مساري واضح — دليل التوجيه الأكاديمي والمهني',
      'tabMajors': 'التخصصات والمسارات',
      'tabQuizzes': 'الاختبارات (3 × 20)',
      'tabLibrary': 'المكتبة',
      'tabCommunity': 'التعليقات والمرجعيات',
      'disclaimer':
          'تنويه مهم: نتائج الاختبارات والتوجيه استرشادية لمساعدة الطالب في اختيار الدراسة أو المسار المناسب، وليست مضمونة أو صحيحة بنسبة 100% لوجود نسبة خطأ محتملة بسبب سوء فهم الأسئلة أو اختيار إجابات غير دقيقة.',
      'searchHint':
          'ابحث عن إدارة الأعمال، المحاسبة، التمويل، التسويق، القانون، الهندسة، الطب، أو الحرف...',
      'allKind': 'الكل',
      'uniKind': 'التخصصات الجامعية',
      'craftKind': 'المسارات الحرفية والعملية',
      'detailsBtn': 'تفاصيل المواد والإرشاد',
      'closeBtn': 'إغلاق',
      'coursesHeading': 'محاور ومواد دراسية أو عملية نموذجية:',
      'adviceHeading': 'إرشاد واستعداد عملي:',
    },
    AppLang.en: {
      'brandTitle': 'CareerMap',
      'tagline': 'Clear Path — Academic & Career Guidance Guide',
      'tabMajors': 'Majors & Tracks',
      'tabQuizzes': 'Quizzes (3 × 20)',
      'tabLibrary': 'Library',
      'tabCommunity': 'Comments & References',
      'disclaimer':
          'Important Notice: Guidance results are exploratory aids to help explore study or practical options and are not 100% guaranteed or accurate due to possible misread questions or imprecise answers.',
      'searchHint':
          'Search business, accounting, finance, marketing, law, engineering, health, or crafts...',
      'allKind': 'All',
      'uniKind': 'University Majors',
      'craftKind': 'Practical & Craft Tracks',
      'detailsBtn': 'Courses & Guidance',
      'closeBtn': 'Close',
      'coursesHeading': 'Sample Courses & Practical Modules:',
      'adviceHeading': 'Practical Guidance:',
    },
    AppLang.es: {
      'brandTitle': 'CareerMap',
      'tagline': 'Ruta Clara — Guía Académica y Profesional',
      'tabMajors': 'Grados y Rutas',
      'tabQuizzes': 'Cuestionarios (3 × 20)',
      'tabLibrary': 'Biblioteca',
      'tabCommunity': 'Comentarios y Referencias',
      'disclaimer':
          'Aviso Importante: Los resultados son orientativos para ayudar a elegir estudio o ruta práctica y no están garantizados al 100% por posibles errores de interpretación o respuesta.',
      'searchHint':
          'Buscar negocios, contabilidad, finanzas, marketing, derecho, ingeniería, salud o talleres...',
      'allKind': 'Todos',
      'uniKind': 'Grados Universitarios',
      'craftKind': 'Rutas Prácticas y Oficios',
      'detailsBtn': 'Asignaturas y Guía',
      'closeBtn': 'Cerrar',
      'coursesHeading': 'Asignaturas y Módulos Modelo:',
      'adviceHeading': 'Orientación Práctica:',
    },
    AppLang.fr: {
      'brandTitle': 'CareerMap',
      'tagline': 'Parcours Clair — Guide Académique et Professionnel',
      'tabMajors': 'Filières & Parcours',
      'tabQuizzes': 'Tests (3 × 20)',
      'tabLibrary': 'Bibliothèque',
      'tabCommunity': 'Commentaires & Références',
      'disclaimer':
          'Avertissement : Les résultats sont indicatifs pour aider au choix d’études ou de parcours pratique et ne sont pas garantis à 100% en raison d’une marge d’erreur possible.',
      'searchHint':
          'Rechercher gestion, comptabilité, finance, marketing, droit, ingénierie, santé ou métiers...',
      'allKind': 'Tout',
      'uniKind': 'Filières Universitaires',
      'craftKind': 'Parcours Pratiques & Métiers',
      'detailsBtn': 'Cours & Conseils',
      'closeBtn': 'Fermer',
      'coursesHeading': 'Cours et Modules Types :',
      'adviceHeading': 'Conseil Pratique :',
    },
  };

  static const domainLabels = {
    'all': {
      AppLang.ar: 'الكل',
      AppLang.en: 'All',
      AppLang.es: 'Todos',
      AppLang.fr: 'Tout',
    },
    'business': {
      AppLang.ar: 'الأعمال، المحاسبة، التمويل والتسويق',
      AppLang.en: 'Business, Accounting, Finance & Marketing',
      AppLang.es: 'Negocios, Contabilidad, Finanzas y Marketing',
      AppLang.fr: 'Gestion, Comptabilité, Finance & Marketing',
    },
    'law': {
      AppLang.ar: 'القانون',
      AppLang.en: 'Law',
      AppLang.es: 'Derecho',
      AppLang.fr: 'Droit',
    },
    'tech': {
      AppLang.ar: 'علوم الحاسب والأنظمة التقنية',
      AppLang.en: 'Computer Science & Tech',
      AppLang.es: 'Informática y Tecnología',
      AppLang.fr: 'Informatique & Tech',
    },
    'engineering': {
      AppLang.ar: 'الهندسة الكهربائية، المعمارية والزراعية',
      AppLang.en: 'Electrical, Architectural & Agri Engineering',
      AppLang.es: 'Ingeniería Eléctrica, Arquitectura y Agrícola',
      AppLang.fr: 'Génie Électrique, Architecture & Agricole',
    },
    'health': {
      AppLang.ar: 'الطب، الصيدلة والعلوم الحيوية',
      AppLang.en: 'Medicine, Pharmacy & Health Sciences',
      AppLang.es: 'Medicina, Farmacia y Salud',
      AppLang.fr: 'Médecine, Pharmacie & Santé',
    },
    'crafts': {
      AppLang.ar: 'الفنون، الحرف، النجارة، السباكة، الخياطة والزراعة العملية',
      AppLang.en: 'Arts, Crafts, Carpentry, Plumbing, Sewing & Farming',
      AppLang.es: 'Artes, Oficios, Carpintería, Fontanería, Costura y Cultivo',
      AppLang.fr: 'Arts, Métiers, Menuiserie, Plomberie, Couture & Culture',
    },
  };

  static const majorsData = [
    {
      'id': 'biz',
      'domain': 'business',
      'isUni': true,
      'type': {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Major',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      'title': {
        AppLang.ar: 'إدارة الأعمال، المحاسبة، التمويل، والتسويق',
        AppLang.en: 'Business Administration, Accounting, Finance & Marketing',
        AppLang.es: 'Administración, Contabilidad, Finanzas y Marketing',
        AppLang.fr: 'Gestion, Comptabilité, Finance & Marketing',
      },
      'summary': {
        AppLang.ar:
            'يدرس تنظيم المؤسسات واتخاذ القرار الإداري، وإعداد وتدقيق القوائم المالية والضرائب، وتقييم الاستثمارات وإدارة المخاطر، وفهم الأسواق وسلوك المستهلك وبناء القيمة.',
        AppLang.en:
            'Covers organizational management and decisions, financial statements and auditing, investment valuation and risk, plus markets and consumer behavior.',
        AppLang.es:
            'Abarca gestión empresarial, contabilidad y auditoría, finanzas e inversiones, y análisis de mercados y consumidores.',
        AppLang.fr:
            'Couvre gestion et stratégie, comptabilité et audit, finance et gestion des risques, ainsi que le marketing et les marchés.',
      },
      'courses': {
        AppLang.ar:
            'مبادئ الإدارة والاستراتيجية، المحاسبة المالية والتكاليف والمراجعة، التمويل المؤسسي والأسواق، التسويق وسلوك المستهلك وأبحاث السوق.',
        AppLang.en:
            'Management & Strategy, Financial & Cost Accounting and Audit, Corporate Finance, Marketing & Consumer Behavior.',
        AppLang.es:
            'Gestión y Estrategia, Contabilidad y Auditoría, Finanzas Corporativas, Marketing e Investigación de Mercados.',
        AppLang.fr:
            'Gestion & Stratégie, Comptabilité & Audit, Finance d’Entreprise, Marketing & Études de Marché.',
      },
      'advice': {
        AppLang.ar:
            'اربط الفهم النظري للإدارة والمحاسبة والتمويل والتسويق بقراءة الحالات الواقعية وفهم احتياجات الناس وحساب التكلفة والعائد.',
        AppLang.en:
            'Connect management, accounting, finance, and marketing concepts with real cases, customer needs, and cost-benefit analysis.',
        AppLang.es:
            'Conecta los conceptos de gestión, contabilidad, finanzas y marketing con casos reales y análisis de costos.',
        AppLang.fr:
            'Reliez gestion, comptabilité, finance et marketing à des cas concrets et à l’analyse coûts-bénéfices.',
      },
    },
    {
      'id': 'law',
      'domain': 'law',
      'isUni': true,
      'type': {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Major',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      'title': {
        AppLang.ar: 'القانون والدراسات القانونية',
        AppLang.en: 'Law & Legal Studies',
        AppLang.es: 'Derecho y Estudios Jurídicos',
        AppLang.fr: 'Droit & Études Juridiques',
      },
      'summary': {
        AppLang.ar:
            'يركّز على قراءة النصوص التشريعية والسوابق القانونية، وفهم الحقوق والالتزامات والعقود، وبناء الحجج القانونية المنضبطة وحل المنازعات وفق الأنظمة.',
        AppLang.en:
            'Focuses on statutes and legal precedents, rights, obligations, and contracts, plus structured legal reasoning and dispute resolution.',
        AppLang.es:
            'Se centra en normas y jurisprudencia, derechos, obligaciones y contratos, y argumentación jurídica estructurada.',
        AppLang.fr:
            'Porte sur les textes juridiques, les droits, obligations et contrats, ainsi que le raisonnement et l’argumentation.',
      },
      'courses': {
        AppLang.ar:
            'المدخل إلى القانون والمنهجية القانونية، القانون المدني والعقود، القانون الدستوري والإداري، القانون التجاري والجزائي.',
        AppLang.en:
            'Introduction to Law, Civil Law & Contracts, Constitutional & Administrative Law, Commercial & Criminal Law.',
        AppLang.es:
            'Introducción al Derecho, Derecho Civil y Contratos, Constitucional y Administrativo, Mercantil y Penal.',
        AppLang.fr:
            'Introduction au Droit, Droit Civil & Contrats, Droit Constitutionnel & Administratif, Droit Commercial & Pénal.',
      },
      'advice': {
        AppLang.ar:
            'درّب نفسك على قراءة النصوص والبنود بدقة وكتابة حجج متماسكة، مع مراعاة اختلاف الأنظمة القانونية والتراخيص المهنية.',
        AppLang.en:
            'Read clauses carefully, build clear arguments, and note that legal systems and professional licensing differ by country.',
        AppLang.es:
            'Lee las normas con precisión, redacta argumentos claros y ten en cuenta las reglas de cada jurisdicción.',
        AppLang.fr:
            'Lisez les textes avec rigueur, structurez vos arguments et notez les cadres juridiques et règles locales.',
      },
    },
    {
      'id': 'tech',
      'domain': 'tech',
      'isUni': true,
      'type': {
        AppLang.ar: 'تخصص جامعي',
        AppLang.en: 'University Major',
        AppLang.es: 'Grado Universitario',
        AppLang.fr: 'Filière Universitaire',
      },
      'title': {
        AppLang.ar: 'علوم الحاسب والأنظمة التقنية',
        AppLang.en: 'Computer Science & Computing Systems',
        AppLang.es: 'Ciencias de la Computación y Sistemas',
        AppLang.fr: 'Informatique & Systèmes Numériques',
      },
      'summary': {
        AppLang.ar:
            'يعالج أسس الحوسبة والخوارزميات وهياكل البيانات وتطوير البرمجيات وقواعد البيانات والشبكات وأمن المعلومات لبناء أنظمة تقنية موثوقة.',
        AppLang.en:
            'Covers computation fundamentals, algorithms, data structures, software engineering, databases, networks, and information security.',
        AppLang.es:
            'Abarca algoritmos, estructuras de datos, desarrollo de software, bases de datos, redes y seguridad informática.',
        AppLang.fr:
            'Couvre algorithmique, structures de données, génie logiciel, bases de données, réseaux et sécurité informatique.',
      },
      'courses': {
        AppLang.ar:
            'البرمجة وهياكل البيانات، الخوارزميات والرياضيات المتقطعة، نظم التشغيل وقواعد البيانات، الشبكات وأمن المعلومات.',
        AppLang.en:
            'Programming & Data Structures, Algorithms & Discrete Math, Operating Systems & Databases, Networks & Security.',
        AppLang.es:
            'Programación y Estructuras de Datos, Algoritmos, Sistemas Operativos y Bases de Datos, Redes y Seguridad.',
        AppLang.fr:
            'Programmation & Structures de Données, Algorithmique, Systèmes & Bases de Données, Réseaux & Sécurité.',
      },
      'advice': {
        AppLang.ar:
            'ركّز على فهم المنطق وتقسيم المشكلة واختبار الحالات المختلفة في مشاريع عملية صغيرة بدلاً من الحفظ الشكلي.',
        AppLang.en:
            'Focus on problem decomposition, testing edge cases, and building small projects rather than memorizing syntax.',
        AppLang.es:
            'Céntrate en descomponer problemas, probar casos y crear proyectos pequeños en lugar de memorizar.',
        AppLang.fr:
            'Concentrez-vous sur la décomposition des problèmes, les tests et de petits projets plutôt que le par cœur.',
      },
    },
    {
      'id': 'eng',
      'domain': 'engineering',
      'isUni': true,
      'type': {
        AppLang.ar: 'تخصص هندسي جامعي',
        AppLang.en: 'University Engineering Major',
        AppLang.es: 'Ingeniería Universitaria',
        AppLang.fr: 'Filière d’Ingénierie',
      },
      'title': {
        AppLang.ar: 'الهندسة الكهربائية، الهندسة المعمارية، والهندسة الزراعية',
        AppLang.en: 'Electrical, Architectural & Agricultural Engineering',
        AppLang.es: 'Ingeniería Eléctrica, Arquitectura y Agrícola',
        AppLang.fr: 'Génie Électrique, Architecture & Agricole',
      },
      'summary': {
        AppLang.ar:
            'يطبّق الرياضيات والفيزياء والتصميم الفراغي والعلوم البيئية في الأنظمة الكهربائية والطاقة، وتصميم المباني والفراغات، وأنظمة الري والتربة والمحاصيل.',
        AppLang.en:
            'Applies math, physics, spatial design, and environmental science to electrical power, buildings and spaces, or irrigation, soil, and crops.',
        AppLang.es:
            'Aplica matemáticas, física, diseño espacial y entorno a energía, edificios o riego, suelos y cultivos.',
        AppLang.fr:
            'Applique maths, physique, conception spatiale et environnement à l’énergie, au bâti ou à l’irrigation et aux sols.',
      },
      'courses': {
        AppLang.ar:
            'الرياضيات والفيزياء الهندسية، الدوائر الكهربائية أو استوديو العمارة، الهيدروليكا والري والتربة، مواد البناء والطاقة.',
        AppLang.en:
            'Engineering Math & Physics, Circuits or Architecture Studio, Hydraulics, Soil & Irrigation, Materials & Energy.',
        AppLang.es:
            'Matemática y Física, Circuitos o Taller de Arquitectura, Hidráulica, Suelo y Riego, Materiales y Energía.',
        AppLang.fr:
            'Maths & Physique, Circuits ou Atelier d’Architecture, Hydraulique, Sols & Irrigation, Matériaux & Énergie.',
      },
      'advice': {
        AppLang.ar:
            'قوِّ الأساس الرياضي والعلمي، وفرّق بين الدراسة الهندسية الجامعية وبين الأعمال الحرفية أو الزراعة العملية اليومية.',
        AppLang.en:
            'Build math and science foundations, and distinguish university engineering from hands-on trades or daily farming.',
        AppLang.es:
            'Refuerza bases matemáticas y científicas y distingue la ingeniería universitaria del oficio práctico.',
        AppLang.fr:
            'Consolidez maths et sciences et distinguez l’ingénierie universitaire du travail pratique de terrain.',
      },
    },
    {
      'id': 'health',
      'domain': 'health',
      'isUni': true,
      'type': {
        AppLang.ar: 'تخصص صحي جامعي',
        AppLang.en: 'University Health Degree',
        AppLang.es: 'Grado Sanitario Universitario',
        AppLang.fr: 'Cursus Santé Universitaire',
      },
      'title': {
        AppLang.ar: 'الطب، الصيدلة، والعلوم الحيوية',
        AppLang.en: 'Medicine, Pharmacy & Biomedical Sciences',
        AppLang.es: 'Medicina, Farmacia y Ciencias Biomédicas',
        AppLang.fr: 'Médecine, Pharmacie & Sciences Biomédicales',
      },
      'summary': {
        AppLang.ar:
            'يبحث في وظائف الجسم والأمراض والأدوية والتحاليل الحيوية والتفكير السريري والوقاية ورعاية المرضى بدقة وأمان.',
        AppLang.en:
            'Investigates physiology, diseases, medications, biomedical lab analysis, clinical reasoning, prevention, and patient care.',
        AppLang.es:
            'Estudia fisiología, patología, fármacos, análisis biomédico, razonamiento clínico y prevención en salud.',
        AppLang.fr:
            'Étudie physiologie, pathologie, médicaments, analyses biomédicales, raisonnement clinique et prévention.',
      },
      'courses': {
        AppLang.ar:
            'التشريح ووظائف الأعضاء والكيمياء الحيوية، الأحياء الدقيقة والمناعة وعلم الأمراض، علم الأدوية، المهارات السريرية والأخلاقيات.',
        AppLang.en:
            'Anatomy, Physiology & Biochemistry, Microbiology, Immunology & Pathology, Pharmacology, Clinical Skills & Ethics.',
        AppLang.es:
            'Anatomía, Fisiología y Bioquímica, Microbiología, Inmunología y Patología, Farmacología, Clínica y Ética.',
        AppLang.fr:
            'Anatomie, Physiologie & Biochimie, Microbiologie, Immunologie & Pathologie, Pharmacologie, Clinique & Éthique.',
      },
      'advice': {
        AppLang.ar:
            'تتطلب هذه المسارات صبراً واستمرارية في التحصيل العلمي والمخبري مع الحفاظ على التوازن الصحي والالتزام بالضوابط المهنية.',
        AppLang.en:
            'These tracks demand steady scientific and lab study over time alongside balanced wellbeing and professional standards.',
        AppLang.es:
            'Requieren constancia en el estudio científico y de laboratorio, cuidando el equilibrio y la ética.',
        AppLang.fr:
            'Exigent un travail scientifique régulier, un bon équilibre de vie et le respect des règles professionnelles.',
      },
    },
    {
      'id': 'crafts',
      'domain': 'crafts',
      'isUni': false,
      'type': {
        AppLang.ar: 'مسار حرفي وتطبيقي عملي',
        AppLang.en: 'Hands-On Craft & Practical Track',
        AppLang.es: 'Ruta Práctica y de Oficio',
        AppLang.fr: 'Parcours Pratique & Artisanal',
      },
      'title': {
        AppLang.ar:
            'الفنون والحرف، النجارة والتمديدات والسباكة، الخياطة، والزراعة العملية',
        AppLang.en:
            'Arts & Crafts, Carpentry, Wiring, Plumbing, Sewing & Practical Farming',
        AppLang.es:
            'Artes y Oficios, Carpintería, Instalaciones, Fontanería, Costura y Cultivo',
        AppLang.fr:
            'Arts & Métiers, Menuiserie, Électricité, Plomberie, Couture & Culture',
      },
      'summary': {
        AppLang.ar:
            'يركّز على التطبيق المباشر في الفنون التشكيلية والحرف اليدوية، والنجارة والتمديدات الكهربائية والسباكة، والخياطة والتفصيل، والزراعة العملية ورعاية المحاصيل.',
        AppLang.en:
            'Focuses on direct hands-on practice in fine arts and crafts, carpentry, electrical wiring, plumbing, sewing, and practical crop farming.',
        AppLang.es:
            'Se centra en la práctica directa en artes y oficios, carpintería, instalaciones, fontanería, costura y cultivo.',
        AppLang.fr:
            'Axé sur la pratique directe en arts et métiers, menuiserie, électricité, plomberie, couture et culture agricole.',
      },
      'courses': {
        AppLang.ar:
            'السلامة والقياس واستخدام العدد، النجارة والتمديدات والسباكة، البترون والخياطة والفنون والحرف، تجهيز التربة والري ورعاية المحاصيل.',
        AppLang.en:
            'Safety, Measurement & Tool Use, Carpentry, Wiring & Plumbing, Pattern/Sewing, Arts & Crafts, Soil Prep, Irrigation & Crop Care.',
        AppLang.es:
            'Seguridad y Medición, Carpintería, Electricidad y Fontanería, Costura, Artes y Oficios, Suelo, Riego y Cultivo.',
        AppLang.fr:
            'Sécurité & Mesures, Menuiserie, Électricité & Plomberie, Couture, Arts & Métiers, Sols, Arrosage & Culture.',
      },
      'advice': {
        AppLang.ar:
            'التزم دائماً بإجراءات السلامة وفصل الكهرباء أو المياه قبل العمل، وابدأ بتجارب صغيرة ومضبوطة بإشراف مناسب وتدوين للملاحظات.',
        AppLang.en:
            'Always follow safety rules, isolate power or water before work, and start with small supervised trials.',
        AppLang.es:
            'Respeta siempre las normas de seguridad, corta corriente o agua antes de trabajar y empieza con pruebas guiadas.',
        AppLang.fr:
            'Respectez toujours les règles de sécurité, coupez courant ou eau avant intervention et commencez par des essais encadrés.',
      },
    },
  ];

  static const quizMeta = [
    {
      'title': '1. اختبار المجال الدراسي (20 سؤالاً)',
      'desc':
          'يساعد على استكشاف الميول الدراسية في التخصصات الجامعية (الأعمال، المحاسبة، التمويل، التسويق، القانون، التقنية، الهندسات، والعلوم الصحية).',
      'defaultTarget': 'business',
    },
    {
      'title': '2. اختبار المسارات الحرفية والعملية (20 سؤالاً)',
      'desc':
          'يساعد على استكشاف الميول التطبيقية والحرفية في الفنون والحرف، النجارة والتمديدات والسباكة، الخياطة، والزراعة العملية.',
      'defaultTarget': 'crafts',
    },
    {
      'title': '3. اختبار أسلوب العمل والبيئة المفضلة (20 سؤالاً)',
      'desc':
          'يركّز على طريقة حل المشكلات، طبيعة المهام اليومية، وتفضيل العمل التحليلي أو التنظيمي أو التواصلي أو العملي.',
      'defaultTarget': 'tech',
    },
  ];

  static const booksData = [
    {
      'shelf': 'habits',
      'title': 'العادات السبع للناس الأكثر فعالية',
      'author': 'ستيفن كوفي',
      'note':
          'يساعد الطالب على المبادرة، تحديد الأولويات، وتحمّل المسؤولية في الدراسة والحياة.',
    },
    {
      'shelf': 'habits',
      'title': 'العادات الذرية',
      'author': 'جيمس كلير',
      'note':
          'يوضّح أثر التحسينات الصغيرة المنتظمة في بناء عادة دراسية أو عملية مستمرة.',
    },
    {
      'shelf': 'finance',
      'title': 'الأب الغني والأب الفقير',
      'author': 'روبرت كيوساكي',
      'note':
          'يقرّب مفاهيم الثقافة المالية، الفرق بين الأصول والالتزامات، والتفكير العملي في الموارد.',
    },
    {
      'shelf': 'finance',
      'title': 'سيكولوجية المال',
      'author': 'مورغان هاوسل',
      'note':
          'يركّز على سلوك الإنسان تجاه المال والصبر والقرارات طويلة المدى.',
    },
    {
      'shelf': 'communication',
      'title': 'الرجال من المريخ والنساء من الزهرة',
      'author': 'جون غراي',
      'note':
          'يعرّف باختلاف أساليب التعبير والتواصل وفهم الآخرين في الحياة والعمل.',
    },
    {
      'shelf': 'communication',
      'title': 'كيف تكسب الأصدقاء وتؤثر في الناس',
      'author': 'ديل كارنيغي',
      'note':
          'ينمّي مهارات الإنصات والاحترام وبناء علاقات إيجابية ومهنية.',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _authorController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  String _normalizeText(String input) {
    return input
        .toLowerCase()
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '')
        .replaceAll(RegExp(r'[أإآ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .trim();
  }

  String? _checkCommentGuard(String text) {
    final clean = text.trim();
    if (clean.length < 8) {
      return 'يرجى كتابة تعليق واضح لا يقل عن 8 أحرف.';
    }
    if (RegExp(
      r'(http://|https://|www\.|\.com|\.net|\.org|t\.me/|wa\.me/|\+?\d{8,})',
      caseSensitive: false,
    ).hasMatch(clean)) {
      return 'تم منع التعليق لاحتوائه على روابط أو أرقام هواتف أو رسائل ترويجية.';
    }
    const blockedWords = [
      'غبي',
      'تافه',
      'حقير',
      'كلب',
      'حمار',
      'وسخ',
      'stupid',
      'idiot',
      'moron',
    ];
    final norm = _normalizeText(clean);
    for (final w in blockedWords) {
      if (norm.contains(_normalizeText(w))) {
        return 'تم منع التعليق لاحتوائه على ألفاظ غير لائقة.';
      }
    }
    return null;
  }

  void _addComment() {
    final rawText = _commentController.text;
    final err = _checkCommentGuard(rawText);
    setState(() {
      if (err != null) {
        commentAccepted = false;
        commentFeedback = err;
        return;
      }
      final author = _authorController.text.trim().isEmpty
          ? senderRole
          : _authorController.text.trim();
      commentsList.insert(0, {
        'role': senderRole,
        'author': author,
        'text': rawText.trim(),
      });
      _commentController.clear();
      commentAccepted = true;
      commentFeedback = 'تمت إضافة تعليقك بنجاح بعد اجتياز الفحص الأولي.';
    });
  }

  String _quizQuestionText(int quizIdx, int step) {
    final qNum = step + 1;
    if (quizIdx == 0) {
      return 'سؤال $qNum من 20 (اختبار المجال الدراسي): أي نشاط دراسي يشدّ اهتمامك أكثر عند قراءة مادة أو حل مسألة؟';
    } else if (quizIdx == 1) {
      return 'سؤال $qNum من 20 (اختبار المسارات الحرفية والعملية): كيف تفضّل تنفيذ المهام العملية أو الحرفية أو الزراعية؟';
    } else {
      return 'سؤال $qNum من 20 (اختبار أسلوب العمل والبيئة المفضلة): ما بيئة العمل وطريقة حل المشكلات الأقرب لطبيعتك؟';
    }
  }

  List> _quizOptionsFor(int quizIdx) {
    if (quizIdx == 1) {
      return [
        {
          'domain': 'crafts',
          'label':
              'العمل اليدوي في النجارة أو التمديدات أو السباكة مع الالتزام بالسلامة',
        },
        {
          'domain': 'crafts',
          'label':
              'التفصيل والخياطة أو الفنون التشكيلية والحرف اليدوية والاهتمام بالتفاصيل',
        },
        {
          'domain': 'crafts',
          'label':
              'الزراعة العملية ومتابعة التربة والري ونمو المحاصيل في الهواء الطلق أو البيوت المحمية',
        },
        {
          'domain': 'engineering',
          'label': 'الربط بين التطبيق العملي والهندسة والأنظمة التقنية',
        },
      ];
    }
    return [
      {
        'domain': 'business',
        'label': 'تحليل الأعمال والأرقام والمحاسبة والتمويل والتسويق',
      },
      {
        'domain': 'law',
        'label': 'قراءة النصوص والأنظمة والقانون وبناء الحجج والمنطق',
      },
      {
        'domain': 'tech',
        'label': 'البرمجة والحوسبة وحل المشكلات التقنية والبيانات',
      },
      {
        'domain': 'engineering',
        'label': 'الهندسة الكهربائية أو المعمارية أو الزراعية والتصميم',
      },
      {
        'domain': 'health',
        'label': 'العلوم الصحية والطب والصيدلة وفهم جسم الإنسان',
      },
      {
        'domain': 'crafts',
        'label':
            'المسارات الحرفية والعملية (الفنون والحرف، النجارة، السباكة، الخياطة، الزراعة العملية)',
      },
    ];
  }

  void _showMajorDetails(BuildContext context, Map<String, dynamic> item) {
    final isRtl = lang == AppLang.ar;
    final t = uiText[lang]!;
    final titleMap = item['title'] as Map<AppLang, String>;
    final summaryMap = item['summary'] as Map<AppLang, String>;
    final coursesMap = item['courses'] as Map<AppLang, String>;
    final adviceMap = item['advice'] as Map<AppLang, String>;

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          title: Text(
            titleMap[lang] ?? '',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: kNavy,
              fontSize: 17,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(summaryMap[lang] ?? '', style: const TextStyle(height: 1.5)),
                const SizedBox(height: 12),
                Text(
                  t['coursesHeading']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy),
                ),
                const SizedBox(height: 4),
                Text(coursesMap[lang] ?? '', style: const TextStyle(height: 1.45)),
                const SizedBox(height: 12),
                Text(
                  t['adviceHeading']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy),
                ),
                const SizedBox(height: 4),
                Text(adviceMap[lang] ?? '', style: const TextStyle(height: 1.45)),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(t['closeBtn']!),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = lang == AppLang.ar;
    final t = uiText[lang]!;

    final filteredMajors = majorsData.where((item) {
      final matchesDomain =
          selectedDomain == 'all' || item['domain'] == selectedDomain;
      if (!matchesDomain) return false;

      final isUni = (item['isUni'] as bool?) ?? true;
      if (trackKind == 'uni' && !isUni) return false;
      if (trackKind == 'craft' && isUni) return false;

      if (searchText.trim().isEmpty) return true;
      final q = searchText.trim().toLowerCase();
      final titleMap = item['title'] as Map<AppLang, String>;
      final summaryMap = item['summary'] as Map<AppLang, String>;
      final coursesMap = item['courses'] as Map<AppLang, String>;
      final combined =
          '${titleMap[lang] ?? ''} ${summaryMap[lang] ?? ''} ${coursesMap[lang] ?? ''}'
              .toLowerCase();
      return combined.contains(q);
    }).toList();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: kBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kNavy,
          primary: kNavy,
          secondary: kBlue,
        ),
        useMaterial3: true,
      ),
      home: Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: kNavy,
            foregroundColor: Colors.white,
            title: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: const Color(0xFF173A66),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: kGold, width: 1.3),
                  ),
                  child: const Icon(
                    Icons.explore_outlined,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t['brandTitle']!,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        t['tagline']!,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFFE2E8F0),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              DropdownButton<AppLang>(
                value: lang,
                dropdownColor: kNavy,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                underline: const SizedBox.shrink(),
                items: AppLang.values
                    .map(
                      (l) => DropdownMenuItem<AppLang>(
                        value: l,
                        child: Text(l.name.toUpperCase()),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => lang = v);
                },
              ),
              const SizedBox(width: 10),
            ],
          ),
          body: Column(
            children: [
              Container(height: 3, color: kGold),
              Container(
                color: Colors.white,
                width: double.infinity,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      _navChip(NavSection.majors, t['tabMajors']!),
                      const SizedBox(width: 8),
                      _navChip(NavSection.quizzes, t['tabQuizzes']!),
                      const SizedBox(width: 8),
                      _navChip(NavSection.library, t['tabLibrary']!),
                      const SizedBox(width: 8),
                      _navChip(NavSection.community, t['tabCommunity']!),
                    ],
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                color: const Color(0xFFFFFBEB),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  t['disclaimer']!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF78350F),
                    height: 1.4,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 980),
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        if (section == NavSection.majors)
                          _buildMajorsView(filteredMajors, t),
                        if (section == NavSection.quizzes) _buildQuizzesView(),
                        if (section == NavSection.library) _buildLibraryView(),
                        if (section == NavSection.community) _buildCommunityView(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navChip(NavSection target, String label) {
    final selected = section == target;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) {
        setState(() {
          section = target;
          activeQuizIndex = null;
        });
      },
    );
  }

  Widget _buildMajorsView(
    List> items,
    Map<String, String> t,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _searchController,
          onChanged: (v) => setState(() => searchText = v),
          decoration: InputDecoration(
            hintText: t['searchHint']!,
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: Text(t['allKind']!),
              selected: trackKind == 'all',
              onSelected: (_) => setState(() => trackKind = 'all'),
            ),
            ChoiceChip(
              label: Text(t['uniKind']!),
              selected: trackKind == 'uni',
              onSelected: (_) => setState(() => trackKind = 'uni'),
            ),
            ChoiceChip(
              label: Text(t['craftKind']!),
              selected: trackKind == 'craft',
              onSelected: (_) => setState(() => trackKind = 'craft'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: domainLabels.entries.map((e) {
            final labelText = e.value[lang] ?? e.value[AppLang.ar]!;
            return ChoiceChip(
              label: Text(labelText),
              selected: selectedDomain == e.key,
              onSelected: (_) => setState(() => selectedDomain = e.key),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
        ...items.map((item) {
          final titleMap = item['title'] as Map<AppLang, String>;
          final typeMap = item['type'] as Map<AppLang, String>;
          final summaryMap = item['summary'] as Map<AppLang, String>;
          final coursesMap = item['courses'] as Map<AppLang, String>;

          return Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${typeMap[lang] ?? ''} — ${titleMap[lang] ?? ''}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: kNavy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(summaryMap[lang] ?? '', style: const TextStyle(height: 1.5)),
                  const SizedBox(height: 8),
                  Text(
                    '${t['coursesHeading']!} ${coursesMap[lang] ?? ''}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: kBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: OutlinedButton(
                      onPressed: () => _showMajorDetails(context, item),
                      child: Text(t['detailsBtn']!),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildQuizzesView() {
    if (activeQuizIndex != null) {
      final qIdx = activeQuizIndex!;
      if (questionStep < 20) {
        final opts = _quizOptionsFor(qIdx);
        return Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quizMeta[qIdx]['title'] ?? '',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: kNavy,
                  ),
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(value: (questionStep + 1) / 20),
                const SizedBox(height: 14),
                Text(
                  _quizQuestionText(qIdx, questionStep),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 12),
                ...opts.map(
                  (opt) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            quizAnswers.add(opt['domain'] ?? 'business');
                            questionStep++;
                          });
                        },
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(opt['label'] ?? ''),
                        ),
                      ),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => activeQuizIndex = null),
                  child: const Text('العودة إلى قائمة الاختبارات'),
                ),
              ],
            ),
          ),
        );
      } else {
        final counts = <String, int>{};
        for (final d in quizAnswers) {
          counts[d] = (counts[d] ?? 0) + 1;
        }
        var bestDomain = quizMeta[qIdx]['defaultTarget'] ?? 'business';
        var bestScore = -1;
        counts.forEach((k, v) {
          if (v > bestScore) {
            bestScore = v;
            bestDomain = k;
          }
        });

        final domainTitle =
            domainLabels[bestDomain]?[lang] ??
            domainLabels[bestDomain]?[AppLang.ar] ??
            bestDomain;

        return Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'نتيجة الاختبار (مؤشر استرشادي غير مضمون بنسبة 100%)',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: kNavy,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'المجال أو المسار الأبرز بحسب إجاباتك: $domainTitle',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: kBlue,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'تذكير: قد تتأثر النتيجة بنسبة خطأ بسبب عدم فهم بعض الأسئلة أو تغيّر الميول، وهي أداة مساعدة للاستكشاف وليست ضماناً قطعياً.',
                  style: TextStyle(fontSize: 13, color: Color(0xFF78350F)),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          selectedDomain = bestDomain;
                          trackKind = 'all';
                          section = NavSection.majors;
                          activeQuizIndex = null;
                        });
                      },
                      child: const Text('عرض التخصصات أو المسارات المرتبطة'),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        setState(() {
                          questionStep = 0;
                          quizAnswers.clear();
                        });
                      },
                      child: const Text('إعادة الاختبار'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }
    }

    return Column(
      children: List.generate(quizMeta.length, (index) {
        final q = quizMeta[index];
        return Card(
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            title: Text(
              q['title'] ?? '',
              style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(q['desc'] ?? ''),
            ),
            trailing: ElevatedButton(
              onPressed: () {
                setState(() {
                  activeQuizIndex = index;
                  questionStep = 0;
                  quizAnswers.clear();
                });
              },
              child: const Text('بدء'),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildLibraryView() {
    final shelves = {
      'all': 'جميع الكتب',
      'habits': 'العادات وبناء الشخصية',
      'finance': 'الوعي المالي',
      'communication': 'التواصل والعلاقات',
    };

    final visibleBooks = booksData.where((b) {
      return selectedShelf == 'all' || b['shelf'] == selectedShelf;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: shelves.entries.map((e) {
            return ChoiceChip(
              label: Text(e.value),
              selected: selectedShelf == e.key,
              onSelected: (_) => setState(() => selectedShelf = e.key),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        ...visibleBooks.map(
          (b) => Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                '${b['title'] ?? ''} — ${b['author'] ?? ''}',
                style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(b['note'] ?? ''),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCommunityView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'مشاركات الطلاب وأولياء الأمور والجامعات (مع حماية وفلترة)',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: kNavy,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: ['طالب', 'ولي أمر', 'جامعة']
                      .map(
                        (r) => ChoiceChip(
                          label: Text(r),
                          selected: senderRole == r,
                          onSelected: (_) => setState(() => senderRole = r),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _authorController,
                  decoration: const InputDecoration(
                    labelText: 'الاسم أو اسم الجامعة (اختياري)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _commentController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText:
                        'اكتب تعليقك أو ملاحظتك (يُمنع السب والروابط وأرقام الهواتف)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _addComment,
                  child: const Text('إرسال التعليق'),
                ),
                if (commentFeedback != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    commentFeedback!,
                    style: TextStyle(
                      color: commentAccepted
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
        ...commentsList.map(
          (c) => Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              title: Text(
                '${c['author'] ?? ''} (${c['role'] ?? ''})',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(c['text'] ?? ''),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'المرجعيات والمنهجية: يعتمد التنظيم الاسترشادي للتخصصات والاختبارات على أطر إرشاد مهني عامة منها نموذج هولاند (RIASEC)، ومفاهيم استكشاف المهن (O*NET)، ومعايير الإرشاد المهني (NCDA)، مع التمييز بين الدراسة الجامعية والتدريب المهني والحرفي.',
              style: TextStyle(height: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

