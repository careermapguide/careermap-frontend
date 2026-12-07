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

  // التخصصات والورش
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


  static const Map<String, Map<String, String>> ui = {
    'AR': {
      'brandTitle': 'CareerMap',
      'brandTag': 'مساري واضح',
      'heroTagline':
          'هو التناغم الواعي بين قدراتك العلمية وشغفك الشخصي لتصنع من خلالهما خارطة طريق تقودك إلى مستقبل مهني ناجح ومزدهر',

      'futurePathTitle': 'كيف يختار الطالب طريقه للمستقبل حسب قدراته',
      'futurePathIntro':
          'للحصول على أفضل نتيجة عند اختيار مسارك المستقبلي، أنصحك بـ الاعتماد على قاعدة "التقاطع الثلاثي" (الشغف، القدرة، وحاجة السوق)؛ لأن اختيار التخصص أو المهنة بناءً على رغبة عاطفية فقط أو ضغط اجتماعي قد يؤدي إلى التعثر، بينما يضمن هذا التقاطع الاستمرارية والنجاح.\n'
          'إليك خطة عملية من 4 خطوات تساعد أي طالب على تحديد الطريق الأنسب لقدراته:',
      'futurePathSteps':
          '1. اكتشاف الذات والقدرات (التقييم الداخلي)\n'
          'قبل البحث في التخصصات، يجب أن يفهم الطالب طبيعة شخصيته ومهاراته الفطرية:\n'
          '- تحديد نقاط القوة. اسأل نفسك: ما المواد أو الأنشطة التي أفهمها بسرعة وأنجزها بإتقان دون مجهود شاق؟ (هل هي الأرقام والتحليل، أم الكتابة والتواصل، أم الرسم والتصميم، أم حل المشكلات التقنية؟).\n'
          '- إجراء اختبارات الميول المهنية. استخدام مقاييس علمية موثوقة مثل مقياس هولاند للميول المهنية (RIASEC) أو اختبار أنماط الشخصية (MBTI)؛ فهي تعطي مؤشراً دقيقاً لبيئة العمل التي تناسب طبيعتك (عمل مكتبي، ميداني، إبداعي، أو اجتماعي).\n'
          '- الانتباه لما يستنزف طاقتك. معرفة الأمور التي تكرهها أو تسبب لك الملل السريع لا تقل أهمية عن معرفة ما تحبه، فهي تساعدك على استبعاد المسارات الخاطئة مبكراً.\n\n'
          '2. استكشاف الواقع وسوق العمل (التقييم الخارجي)\n'
          'بعد حصر التخصصات القريبة من قدراتك، اربطها بالواقع العملي:\n'
          '- البحث عن مستقبل التخصص. تعرّف على المهارات المطلوبة في سوق العمل خلال السنوات القادمة (مثل التكنولوجيا، الذكاء الاصطناعي، الرعاية الصحية، الإدارة، والاقتصاد الأخضر)، وتجنب التخصصات التي تتراجع فرصها.\n'
          '- القراءة عن الوصف الوظيفي الفعلي. لا تنخدع باسم التخصص البراق؛ ابحث عن طبيعة المهام اليومية التي يقوم بها خريج هذا التخصص بعد التخرج.\n\n'
          '3. التجربة العملية قبل القرار النهائي\n'
          'المعرفة النظرية وحدها لا تكفي للحكم على مدى ملاءمة المسار لك:\n'
          '- التطوع والتدريب الصيفي. جرب العمل التطوعي أو التدريب الميداني في مجال يثير اهتمامك ولو لفترة قصيرة لتعيش أجواء المهنة عن قرب.\n'
          '- سؤال أصحاب الخبرة (المقابلات الاستكشافية). تواصل مع طلاب في سنوات متقدمة أو موظفين يعملون في المجال الذي تفكر فيه، واسألهم عن مميزات العمل، تحدياته، وأصعب ما يواجههم فيه.\n'
          '- أخذ دورات تمهيدية قصيرة. شاهد محاضرات مجانية عبر الإنترنت في أساسيات التخصص؛ فإذا وجدت نفسك مستمتعاً بالتعلم ومستوعباً للمفاهيم، فهذا مؤشر إيجابي قوي.\n\n'
          '4. تجنّب الأخطاء الشائعة عند الاختيار\n'
          'احرص على ألا يكون قرارك مبنياً على أحد هذه الأسباب:\n'
          '- تقليد الأصدقاء. لكل شخص قدرات وظروف مختلفة، وما يناسب صديقك قد لا يناسبك.\n'
          '- إرضاء رغبة الأهل فقط. استمع لنصائح والديك وخبرتهما، لكن ناقشهما بهدوء حول قدراتك الحقيقية للوصول إلى نقطة التقاء ترضيك وتقنعهما.\n'
          '- الانبهار بالمسميات أو الدخل المادي وحده. التفوق والرزق يأتيان من الإتقان والتميز في المجال الذي تبدع فيه، وليس من مجرد حمل لقب وظيفي معين.',
      'futurePathSummaryTitle': 'ملخص القرار الصحيح',
      'futurePathSummary':
          'اكتب قائمة بأفضل 3 خيارات تتوفر فيها هذه الشروط الثلاثة معاً:\n'
          '1. أستطيع فعله (يناسب قدراتي العقلية ومهاراتي).\n'
          '2. أحب فعله (يثير فضولي ولا أشعر بالملل منه).\n'
          '3. يحتاجه المجتمع (له فرص عمل ونمو مستقبلي).\n\n'
          'إذا كنت ترغب في تطبيق هذه الخطوات عملياً الآن، أخبرني عن:\n'
          '- مرحلتك الدراسية الحالية (ثانوي أم جامعي)\n'
          '- أبرز المواد أو الهوايات التي تجيدها وتستمتع بها',

      'uniGuideTitle': 'ما يجب على الطالب معرفته قبل التسجيل في أي جامعة (والمسار التقني والمهني البديل)',
      'uniGuideIntro':
          'قبل التسجيل في أي جامعة، على الطالب معرفة بعض الأمور المهمة والتأكد منها بدقة:',
      'uniGuideQuestions':
          '• كم تكلف الدراسة في الجامعة؟\n'
          '• ما هي شروط القبول في الجامعة؟\n'
          '• ما هي التخصصات الموجودة في الجامعة؟\n'
          '• ما هو ترتيب الجامعة عالمياً؟\n'
          '• هل القبول في الجامعة صعب؟\n'
          '• هل يمكن الدراسة في الجامعة مجاناً؟',
      'uniGuideMajorsTitle': 'أبرز التخصصات الجامعية والتركيزات الأكاديمية',
      'uniGuideMajorsBody':
          'أبرز التخصصات الموجودة في أغلب الجامعات هي البكالوريوس والعلوم والآداب، وتُسمى التخصصات في مرحلة البكالوريوس بـ «التركيزات الأكاديمية» وتشمل:\n'
          '• العلوم الطبيعية والرياضيات: علم الأحياء، الكيمياء، الفيزياء الفلكية، الرياضيات التطبيقية، علوم الأرض والكواكب.\n'
          '• الهندسة والحوسبة: علوم الحاسوب، الهندسة الحيوية، الهندسة الكهربائية، علوم المواد والهندسة.\n'
          '• العلوم الاجتماعية والسياسة: الاقتصاد، العلوم السياسية، علم النفس، الأنثروبولوجيا، الدراسات الأفريقية والأمريكية الأفريقية.\n'
          '• الإنسانيات والفنون: التاريخ، الفنون والسينما والدراسات البصرية، الدراسات الإقليمية والثقافية.\n\n'
          'كما تضم الجامعة كليات متخصصة في مجالات مهنية متعددة:\n'
          '• الطب والصحة: الطب البشري، طب الأسنان، الصحة العامة.\n'
          '• الأعمال والسياسة والقانون: إدارة الأعمال، السياسة العامة والإدارة الحكومية، القانون.\n'
          '• التصميم والتربية والدراسات الدينية: العمارة والتخطيط الحضري، التربية، الألوهية والديانات.\n'
          '• بالإضافة إلى برامج الدراسات العليا والكليات المهنية وبرامج الماجستير والدكتوراه في الآداب والعلوم، كما تقدم بعض الجامعات الدورات الأونلاين المجانية.',
      'uniGuideTvetTitle': 'في حالة لم تكن ميول الطالب أكاديمية ويريد العمل اليدوي أو الفني: كيف يجد مكاناً للتعلم والتدريب بمستوى الأكاديمي؟',
      'uniGuideTvetIntro':
          'يُعد هذا المسار منافساً قوياً للمسار الأكاديمي لعدة أسباب:\n'
          '• سرعة دخول سوق العمل: مدة الدراسة تتراوح غالباً بين سنتين إلى سنتين ونصف، مما يتيح للطالب البدء في جني الدخل واكتساب الخبرة مبكراً.\n'
          '• ندرة الكفاءات الوطنية: تعاني أسواق العمل الخليجية والعربية من نقص حاد في الفنيين المهرة مقارنة بتكدس الخريجين النظريين، مما يرفع من قيمة الفني وراتبه.\n'
          '• إمكانية العمل الحر: يمتلك الفني مهارة يدوية ملموسة تمكّنه من فتح مشروعه الخاص (ورشة صيانة، شركة مقاولات صغيرة، خدمات تقنية) بسهولة أكبر من الموظف الإداري.\n\n'
          'عالمياً، يجب التوجه نحو التعليم والتدريب التقني والمهني (TVET - Technical and Vocational Education and Training)، وهو نظام عالمي معتمد يركز على المهارة العملية بنسبة تصل إلى 70-80%. إليك الخريطة العامة لأفضل الطرق والمؤسسات لبناء مستقبل مهني مرموق عالمياً:',
      'uniGuideTvetPaths':
          '1. المؤسسات التعليمية التطبيقية (البديل العالمي للجامعة النظرية)\n'
          'توجد في معظم دول العالم مؤسسات تعليم عالٍ مخصصة للتطبيق العملي تمنح درجات معترفاً بها دولياً (دبلوم متقدم، أو بكالوريوس تطبيقي):\n'
          '- الجامعات التطبيقية والعلوم التكنولوجية (Universities of Applied Sciences / Polytechnics): منتشرة في أوروبا (مثل ألمانيا وهولندا)، أمريكا الشمالية، وآسيا، وتجمع بين الأساس العلمي والتدريب المكثف في الورش والمصانع.\n'
          '- كليات المجتمع والمعاهد التقنية العليا (Community Colleges & Technical Institutes): تمنح درجات مشارك (Associate Degree) في تخصصات دقيقة جداً (مثل الروبوتات، الطاقة المتجددة، صيانة الطائرات، واللحام الدقيق) وتُعد الخيار الأول للشركات الصناعية.\n\n'
          '2. نظام "التدريب المزدوج" أو التلمذة الصناعية (Apprenticeships)\n'
          'يُعد هذا النظام (المشهور عالمياً بالنموذج الألماني والسويسري) أقوى وسيلة ليصبح الفني في مستوى الأكاديمي:\n'
          '- الجمع بين الدراسة والعمل الفعلي: يقضي الطالب يومين في المعهد التقني لدراسة الأسس النظرية، و3 أيام داخل مصنع أو شركة كبرى يتدرب فيها على يد خبراء.\n'
          '- راتب أثناء التعلم: يتقاضى المتدرب أجراً شهرياً طوال فترة دراسته (التي تمتد غالباً من سنتين إلى 3 سنوات).\n'
          '- توظيف مباشر: ينتهي البرنامج بشهادة مهنية معتمدة وخبرة عملية حقيقية تجعل الطالب جاهزاً للعمل فوراً دون الحاجة لفترة تدريب إضافية.\n\n'
          '3. الأكاديميات التابعة للشركات العالمية والمصانع الكبرى\n'
          'تُنشئ الشركات الصناعية والتكنولوجية الكبرى (في مجالات السيارات، الطيران، الطاقة، والاتصالات) مراكز تدريب خاصة بها لتأهيل الفنيين وفق أحدث المعايير العالمية:\n'
          '- مراكز تدريب صيانة الطيران: تمنح رخصاً دولية لصيانة الطائرات (مثل رخص EASA الأوروبية أو FAA الأمريكية)، وهي من أعلى المهن الفنية دخلاً ومكانة في العالم.\n'
          '- أكاديميات الطاقة والسيارات الكهربائية: تقدم برامج تدريبية متخصصة في صيانة الأنظمة الهجينة، الألواح الشمسية، وتوربينات الرياح.\n\n'
          '4. الشهادات والرخص المهنية الدولية (معيار الكفاءة العالمي)\n'
          'ليثبت الفني كفاءته في أي دولة ويعادل مكانته بالمهندس الأكاديمي، يعتمد سوق العمل العالمي على الشهادات الاحترافية المعتمدة:\n'
          '- مجال الشبكات والأنظمة: شهادات Cisco و CompTIA.\n'
          '- مجال الصناعة والميكانيكا: شهادات الجمعية الأمريكية للمهندسين الميكانيكيين (ASME) أو الجمعية الأمريكية للحام (AWS).\n'
          '- مجال إدارة المشاريع الفنية والسلامة: شهادات OSHA للسلامة المهنية، وشهادات إدارة الصيانة.',
      'uniGuideLocalStartTitle': 'كيف يبدأ الطالب بالبحث في بلده؟',
      'uniGuideLocalStart':
          'يمكن لأي طالب في أي دولة الوصول إلى هذه الفرص عبر البحث عن:\n'
          '1. الوزارات أو الهيئات الحكومية للتدريب المهني والتقني في بلده (برامج الدبلوم التطبيقي).\n'
          '2. برامج التلمذة الصناعية (Apprenticeships) التي تطرحها الغرف الصناعية والتجارية.\n'
          '3. منح التدريب المهني التي تقدمها الشركات الصناعية الكبرى والموانئ وشركات الطاقة.',

      'article2Title': 'تطوير مهارات الطالب: مفتاح النجاح في المستقبل',
      'article2Intro':
          'لم يعد النجاح في العصر الحديث يقتصر على حفظ المناهج الدراسية والحصول على أعلى الدرجات فحسب، بل أصبح سوق العمل والحياة العامة يتطلبان شخصية متكاملة تمتلك مهارات عملية، وقدرة على التكيف، وتفكيراً قيادياً. إن مرحلة الدراسة هي البيئة المثالية لبناء هذه الشخصية وصقلها قبل الانخراط في تحديات الواقع.',
      'article2Sec1Title': 'أولاً: أهمية تطوير المهارات للطلاب',
      'article2Sec1Intro':
          'تمنح المهارات الحياتية والقيادية الطالب ميزة تنافسية تجعله مستعداً للمستقبل، وتتجلى أهميتها في:',
      'article2Sec1Points':
          '- تعزيز الثقة بالنفس: الطالب الذي يمتلك مهارات متعددة يواجه التحديات بجرأة وثبات دون خوف من الفشل.\n'
          '- الاستعداد لسوق العمل: تبحث المؤسسات اليوم عن أصحاب المبادرة والقدرة على حل المشكلات أكثر من بحثها عن الشهادات المجردة.\n'
          '- القدرة على التكيف: التغير التكنولوجي والمهني المتسارع يتطلب مرونة عالية وقدرة مستمرة على التعلم الذاتي.',
      'article2Sec2Title': 'ثانياً: أبرز المهارات التي يحتاجها الطالب لمستقبل ناجح',
      'colSkillType': 'نوع المهارة',
      'colSkillEx': 'أمثلة تطبيقية',
      'colSkillImpact': 'أثرها على مستقبل الطالب',
      'article2Sec3Title': 'ثالثاً: خطوات عملية للتطوير الذاتي للطالب',
      'article2Sec3Intro':
          'يمكن للطالب أن يبدأ رحلة التطوير الذاتي من خلال خطوات بسيطة ومستمرة داخل المدرسة أو الجامعة وخارجها:',
      'article2Sec3Points':
          '1. المشاركة في الأنشطة الطلابية والتطوعية: الانضمام إلى الأندية الجامعية أو المدرسية، والمشاركة في الأعمال التطوعية يكسبان الطالب خبرة عملية في التعامل مع مختلف الشخصيات وإدارة الأزمات.\n'
          '2. القراءة وتوسيع المدارك: تخصيص وقت يومي للقراءة خارج المنهج الدراسي (في مجالات تطوير الذات، السير الذاتية، والتاريخ) يثري العقل ويقوي أسلوب التعبير.\n'
          '3. تعلّم إدارة الوقت والأولويات: التدرب على الموازنة بين الدراسة، الهوايات، وتطوير المهارات يبني شخصية منضبطة قادرة على الإنجاز تحت الضغط.\n'
          '4. تقبّل الفشل والتعلم منه: النظر إلى الأخطاء الدراسية أو الاجتماعية كدروس وتجارب ضرورية للنضج، بدلاً من الاستسلام للإحباط.\n'
          '5. بناء شبكة علاقات إيجابية: مصاحبة الأشخاص الطموحين والمجتهدين، والتواصل مع المعلمين والمرشدين للاستفادة من خبراتهم.',
      'article2OutroTitle': 'خاتمة',
      'article2Outro':
          'إن الاستثمار الحقيقي الذي يصنع مستقبلاً مشرقاً للطالب هو استثماره في ذاته؛ فالدرجات العلمية قد تفتح لك باب المقابلة الأولى، لكن شخصيتك القوية ومهاراتك المتنوعة هما ما يضمنان لك الاستمرار والتميز والقيادة.',

      'article3Title': 'مقولة شهيرة في عالم الأعمال والتطوير الذاتي: ماذا تعني للطالب ومستقبله؟',
      'article3Intro':
          'هنالك مقولة شهيرة في عالم الأعمال والتطوير الذاتي شاعت بفضل كتابات رواد الأعمال مثل روبرت كيوساكي (مؤلف كتاب: لماذا يعمل طلاب الامتياز لدى طلاب المقبول، ويعمل طلاب الجيد جداً لدى الحكومة).',
      'article3Sec1Title': 'أصل الفكرة وتفسيرها في عالم الأعمال',
      'article3Sec1Intro':
          'تستند هذه المقولة إلى تحليل الفروقات في المهارات وطريقة التفكير التي يكتسبها كل طالب خلال فترة الدراسة، والتي تؤثر لاحقاً على مساره المهني:',
      'article3Sec1Points':
          '• طلاب الامتياز (A Students): يتقنون الالتزام بالقواعد، واتباع التعليمات بدقة، والعمل الفردي لتحقيق الكمال؛ مما يجعلهم موظفين ومتخصصين بارعين (مثل الأطباء، المهندسين، والمحاسبين) يفضلون الأمان الوظيفي ويتجنبون المخاطرة.\n'
          '• طلاب الجيد جداً (B Students): يميلون إلى التوازن بين الدراسة والحياة الاجتماعية، ويمتلكون مهارات تواصل وعمل جماعي جيدة، مما يؤهلهم غالباً لتولي المناصب الإدارية والإشرافية وتنظيم فرق العمل.\n'
          '• طلاب المقبول (C Students): لا يلتزمون بالضرورة بالقوالب التقليدية، ويميلون إلى التفكير خارج الصندوق، وتقبل الفشل، وخوض المخاطر، وتفويض المهام للآخرين؛ وهي صفات جوهرية لتأسيس الشركات وريادة الأعمال.',
      'article3Sec2Title': 'ماذا تقول الأبحاث والإحصائيات الواقعية؟',
      'article3Sec2Intro':
          'تُظهر الدراسات المتعلقة بالنجاح المهني والمالي صورة أكثر توازناً وتنفي أن يكون التفوق الدراسي عائقاً أمام القيادة:',
      'article3Sec2Points':
          '• التفوق الدراسي لا يمنع القيادة: تشير بيانات إحصائية حول المليونيرات العصاميين إلى أن 41% منهم كانوا من طلاب الـ (جيد جداً)، و29% من طلاب الـ (مقبول)، بينما مثّل طلاب الـ (امتياز) نسبة 21%؛ مما يعني أن النجاح القيادي والمالي متاح للجميع وليس حكراً على أصحاب الدرجات المتدنية.\n'
          '• الذكاء العاطفي والمهارات الناعمة: تؤكد أبحاث علم النفس التنظيمي (مثل دراسات دانيال جولمان) أن الوصول إلى المناصب الإدارية والقيادية يعتمد بنسبة كبيرة على الذكاء العاطفي، ومهارات التفاوض، وبناء العلاقات، أكثر من اعتماده على المعدل التراكمي وحده.',
      'article3SummaryTitle': 'الخلاصة',
      'article3Summary':
          'باختصار، الدرجات الجامعية تقيس مدى قدرتك على الاستيعاب والالتزام بالمنهج، بينما تعتمد الإدارة والقيادة على مهارات التواصل، وإدارة المخاطر، والعمل مع الآخرين.',

      'article4Title': 'تطوير المهارات القيادية',
      'article4Intro':
          'لتطوير مهاراتك القيادية بفعالية، أنصحك بالبدء بـ تغيير طريقة تفكيرك من "منفّذ للمهام" إلى "موجّه للنتائج"، لأن القيادة الحقيقية تبدأ من كيفية تعاملك مع الآخرين والمواقف قبل حصولك على أي مسمى إداري رسمي.\n'
          'إليك خطة عملية مقسمة إلى خطوات واضحة لبناء شخصيتك القيادية:',
      'article4Sec1Title': '1. بناء المهارات الشخصية والذكاء العاطفي',
      'article4Sec1Intro':
          'القائد الناجح يبدأ بإدارة نفسه أولاً قبل إدارة الآخرين:',
      'article4Sec1Points':
          '- الاستماع الفعّال: ركّز على فهم وجهة نظر الطرف الآخر بالكامل قبل الرد، بدلاً من الاستماع لمجرد تجهيز الإجابة.\n'
          '- التحكم في الانفعالات: حافظ على هدوئك تحت الضغط؛ فالفريق يستمد ثقته واستقراره من ردة فعل قائده وقت الأزمات.\n'
          '- الوعي الذاتي: تعرّف على نقاط قوتك وضعفك بصدق، وتقبّل النقد البناء كفرصة للتطوير لا كهجوم شخصي.',
      'article4Sec2Title': '2. مهارات التعامل مع الفريق والتواصل',
      'article4Sec2Intro':
          'الإدارة تعتمد على إنجاز الأعمال من خلال الآخرين، وليس القيام بكل شيء بمفردك:',
      'article4Sec2Points':
          '- فن التفويض: تخلّص من الرغبة في فعل كل شيء بنفسك لضمان الكمال، وتعلّم توزيع المهام حسب مهارات كل فرد مع منحهم الثقة.\n'
          '- التواصل الواضح: عبّر عن أهدافك وتوقعاتك بلغة بسيطة ومباشرة تمنع سوء الفهم.\n'
          '- التحفيز والتقدير: اعتد على مدح الإنجازات علناً، وتوجيه الملاحظات التصحيحية على انفراد وبأسلوب داعم.',
      'article4Sec3Title': '3. اتخاذ القرار وحل المشكلات',
      'article4Sec3Points':
          '- المبادرة وتحمل المسؤولية: لا تنتظر التوجيهات دائماً؛ اقترح حلولاً للمشكلات التي تواجهك، وتحمّل نتيجة قراراتك دون إلقاء اللوم على الظروف أو الفريق.\n'
          '- التفكير الاستراتيجي: درّب نفسك على رؤية الصورة الكاملة وتأثير قرارات اليوم على المدى البعيد، بدلاً من الانشغال بالتفاصيل الصغيرة فقط.',
      'article4Sec4Title': 'خطوات تطبيقية يمكنك البدء بها فوراً',
      'article4Sec4Points':
          '- تطوّع لقيادة المشاريع الصغيرة: سواء في الدراسة أو العمل، بادر بتنظيم فريق لمشروع ما أو فعالية معينة لاكتساب خبرة عملية.\n'
          '- ابحث عن قدوة (Mentor): راقب مديراً أو قائداً ناجحاً في محيطك، وتعلّم من أسلوبه في إدارة الاجتماعات وحل النزاعات.\n'
          '- اقرأ في القيادة وعلم النفس: مثل كتاب "العادات السبع للناس الأكثر فعالية" لستيفن كوفي، أو "الذكاء العاطفي" لدانيال جولمان.',
      'article4SummaryTitle': 'لتخصيص نصائح ومصادر أدق لمرحلتك',
      'article4Summary':
          'حدّد مرحلتك الحالية (طالب جامعي، موظف مبتدئ، أو مدير جديد) وأكثر تحدٍ تواجهه حالياً عند العمل مع الآخرين (مثل التحدث أمام الجمهور، التفويض، أو حل الخلافات).',

      'articleSourcesTitle': 'مصادر المقالات والدراسات التنظيمية وعلم النفس وسوق العمل',
      'articleSourcesIntro':
          'تستند المقالات السابقة إلى مجموعة من المراجع في علم النفس وتطوير الذات، بالإضافة إلى تقارير وإحصائيات الدراسات التنظيمية وسوق العمل:',
      'articleSourcesBody':
          '1. مصادر المقولة الأولى (طلاب الامتياز والجيد جداً والمقبول):\n'
          '• كتاب: "لماذا يعمل طلاب الامتياز لدى طلاب المقبول، ويعمل طلاب الجيد جداً لدى الحكومة" (Why \'A\' Students Work for \'C\' Students and Why \'B\' Students Work for the Government) – للمؤلف ورائد الأعمال الأمريكي روبرت كيوساكي (Robert Kiyosaki)، وهو المصدر الرئيسي الذي روّج لهذه الفكرة في عالم الأعمال.\n'
          '• كتاب: "المليونير المجاور" (The Millionaire Next Door) – للباحثين توماس ستانلي (Thomas J. Stanley) وويليام دانكو (William D. Danko)، وهو دراسة إحصائية واسعة شملت مئات المليونيرات العصاميين في أمريكا، وأوضحت أن الغالبية العظمى منهم لم يكونوا أوائل دفعاتهم، بل كانوا طلاباً بمعدلات متوسطة (جيد جداً ومقبول)، وركزت الدراسة على دور الانضباط والمخاطرة المحسوبة في نجاحهم.\n\n'
          '2. مصادر المهارات القيادية والذكاء العاطفي:\n'
          '• كتاب: "الذكاء العاطفي" (Emotional Intelligence) وكتاب "القيادة الأولية" (Primal Leadership) – لعالم النفس دانيال جولمان (Daniel Goleman)، وفيهما أثبت بالأبحاث العلمية أن الذكاء العاطفي (الوعي بالذات، التحكم بالانفعالات، والتواصل) يمثل العامل الحاسم في الوصول إلى المناصب القيادية والنجاح فيها، متفوقاً على معدل الذكاء الأكاديمي (IQ) والدرجات الدراسية.\n'
          '• كتاب: "العادات السبع للناس الأكثر فعالية" (The 7 Habits of Highly Effective People) – للمؤلف ستيفن كوفي (Stephen Covey)، وهو مرجع أساسي في بناء الشخصية، المبادرة، إدارة الأولويات، والانتقال من الاعتماد على الآخرين إلى القيادة الفعّالة.\n\n'
          '3. مصادر مهارات الطلاب وسوق العمل المستقبلي:\n'
          '• تقارير "مستقبل الوظائف" (The Future of Jobs Report) – الصادرة عن المنتدى الاقتصادي العالمي (World Economic Forum)، والتي تحدد دورياً أهم المهارات المطلوبة في سوق العمل العالمي، وتؤكد على تصدّر مهارات مثل: التفكير النقدي، حل المشكلات المعقدة، المرونة، القيادة، والتعامل مع الذكاء الاصطناعي.\n'
          '• أبحاث مؤسسة غالوب (Gallup) حول التعليم والاستعداد للعمل (مثل تقرير Gallup-Purdue Index)، والتي خلصت إلى أن مشاركة الطلاب في الأنشطة اللامنهجية، المشاريع العملية، وبناء العلاقات مع المرشدين خلال فترة الدراسة تفوق في أثرها على النجاح المهني مجرد التركيز على المعدل التراكمي وحده.',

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
          'المصادر العلمية والإرشادية: يستند التنظيم الاسترشادي إلى نموذج هولاند (RIASEC)، والسمات الشخصية الخمس الكبرى (Big Five / OCEAN)، ومفاهيم O*NET، ومعايير NCDA، وأبعاد الشخصية (مثل MBTI) والقيم المهنية، إضافةً إلى المراجع الموثقة أعلاه (كيوساكي، ستانلي ودانكو، جولمان، كوفي، المنتدى الاقتصادي العالمي، ومؤسسة غالوب).',
    },
    'EN': {
      'brandTitle': 'CareerMap',
      'brandTag': 'Clear Pathway',
      'heroTagline':
          'The conscious harmony between your academic abilities and personal passion, crafting a roadmap that leads you to a successful and thriving career future.',
      'futurePathTitle': 'How a Student Chooses Their Future Path Based on Their Abilities',
      'futurePathIntro':
          'For the best outcome when choosing a future path, rely on the "Triple Intersection" rule (Passion, Ability, and Market Need). Choosing a major based solely on emotion or social pressure often leads to stumbling, whereas this intersection ensures sustainability and success.\n'
          'Here is a practical 4-step plan to help any student identify the best path for their abilities:',
      'futurePathSteps':
          '1. Self-Discovery & Abilities (Internal Assessment)\n'
          '• Identify Strengths: Ask which subjects or activities you grasp quickly and perform well with ease (numbers/analysis, writing/communication, design, or technical problem-solving).\n'
          '• Career Interest Assessments: Use reliable frameworks like Holland Codes (RIASEC) or MBTI to clarify your ideal work environment.\n'
          '• Notice Energy Drains: Knowing what bores or drains you helps rule out mismatched paths early.\n\n'
          '2. Exploring Reality & the Job Market (External Assessment)\n'
          '• Research Future Demand: Look into growing fields (technology, AI, healthcare, management, green economy).\n'
          '• Read Actual Job Descriptions: Look beyond flashy major titles to understand day-to-day responsibilities after graduation.\n\n'
          '3. Hands-On Experience Before the Final Decision\n'
          '• Volunteering & Summer Internships: Experience the field up close even for a short period.\n'
          '• Informational Interviews: Ask senior students or professionals about daily rewards and challenges.\n'
          '• Short Introductory Courses: Watch free introductory lectures online to test your curiosity and comprehension.\n\n'
          '4. Avoiding Common Choice Mistakes\n'
          '• Copying Friends: Every student has unique abilities and circumstances.\n'
          '• Pleasing Parents Alone: Listen respectfully to parents\' advice while discussing your real strengths calmly.\n'
          '• Chasing Titles or Pay Alone: Excellence and reward follow mastery in a field where you truly thrive.',
      'futurePathSummaryTitle': 'Summary of the Right Decision',
      'futurePathSummary':
          'List your top 3 options that satisfy all three conditions together:\n'
          '1. I can do it (matches my mental abilities and skills).\n'
          '2. I love doing it (sparks curiosity without boredom).\n'
          '3. Society needs it (offers future career opportunities and growth).\n\n'
          'If you want to apply these steps now, share:\n'
          '- Your current stage (high school or university)\n'
          '- Your favorite subjects or hobbies you excel at and enjoy',
      'uniGuideTitle': 'What Students Must Know Before Enrolling in Any University (& Technical/Vocational TVET Alternatives)',
      'uniGuideIntro':
          'Before applying to any university, students should check six essential questions:',
      'uniGuideQuestions':
          '• How much does studying at the university cost?\n'
          '• What are the admission requirements?\n'
          '• What majors and programs are offered?\n'
          '• What is the university\'s global ranking?\n'
          '• How competitive or difficult is admission?\n'
          '• Is it possible to study for free (scholarships or tuition-free)?',
      'uniGuideMajorsTitle': 'Core University Majors & Academic Concentrations',
      'uniGuideMajorsBody':
          'Most universities offer Bachelor of Arts and Bachelor of Science degrees organized into academic concentrations:\n'
          '• Natural Sciences & Mathematics: Biology, Chemistry, Astrophysics, Applied Mathematics, Earth & Planetary Sciences.\n'
          '• Engineering & Computing: Computer Science, Bioengineering, Electrical Engineering, Materials Science & Engineering.\n'
          '• Social Sciences & Policy: Economics, Political Science, Psychology, Anthropology, African & African American Studies.\n'
          '• Humanities & Arts: History, Visual Arts & Film Studies, Regional & Cultural Studies.\n\n'
          'Universities also include specialized professional schools:\n'
          '• Medicine & Health: Medicine, Dentistry, Public Health.\n'
          '• Business, Policy & Law: Business Administration, Public Policy & Government, Law.\n'
          '• Design, Education & Religion: Architecture & Urban Planning, Education, Divinity & Religious Studies.\n'
          '• Plus graduate master\'s and doctoral programs, alongside free online courses offered by many universities.',
      'uniGuideTvetTitle': 'For Hands-On & Technical Learners: How to Train & Reach Academic-Equivalent Career Standing (TVET)',
      'uniGuideTvetIntro':
          'Technical and hands-on career tracks compete strongly with traditional academic paths:\n'
          '• Faster Entry to the Workforce: Programs typically take 2 to 2.5 years, allowing earlier income and experience.\n'
          '• High Demand for Skilled Technicians: Regional and global markets face a shortage of certified technicians compared to theoretical graduates.\n'
          '• Entrepreneurship Potential: Practical technical skills make launching an independent workshop, contracting business, or tech service easier.\n\n'
          'Globally, Technical and Vocational Education and Training (TVET) dedicates 70–80% of learning to applied practice across four proven pathways:',
      'uniGuideTvetPaths':
          '1. Applied Higher Education Institutions (Global Alternative to Theoretical Universities)\n'
          '- Universities of Applied Sciences / Polytechnics: Widely established in Europe (e.g., Germany, Netherlands), North America, and Asia, combining scientific foundations with intensive lab and factory training.\n'
          '- Community Colleges & Technical Institutes: Award Associate Degrees in specialized fields (robotics, renewable energy, aviation maintenance, precision welding).\n\n'
          '2. Dual Training & Apprenticeships (German & Swiss Model)\n'
          '- Combine Study & Paid Work: Spend 2 days in technical classes and 3 days training inside a major factory or company under experts.\n'
          '- Earn While Learning: Apprentices receive a monthly salary throughout their 2–3 year training.\n'
          '- Direct Employment: Graduate with an accredited credential and real work experience.\n\n'
          '3. Corporate & Industrial Academies\n'
          '- Aviation Maintenance Centers: Grant international licenses (EASA in Europe or FAA in the US).\n'
          '- Energy & Electric Vehicle Academies: Train technicians in hybrid systems, solar panels, and wind turbines.\n\n'
          '4. International Professional Licenses & Certifications\n'
          '- Networking & IT: Cisco and CompTIA certifications.\n'
          '- Manufacturing & Mechanics: ASME and American Welding Society (AWS) credentials.\n'
          '- Safety & Maintenance Management: OSHA occupational safety and maintenance management certifications.',
      'uniGuideLocalStartTitle': 'How to Start Searching Locally in Your Country',
      'uniGuideLocalStart':
          'Students in any country can access these opportunities by checking:\n'
          '1. National ministries or government authorities for technical and vocational training (applied diploma programs).\n'
          '2. Apprenticeship programs offered by chambers of industry and commerce.\n'
          '3. Vocational training scholarships offered by major industrial companies, ports, and energy firms.',
      'article2Title': 'Developing Student Skills: The Key to Future Success',
      'article2Intro':
          'Success today goes beyond memorizing textbooks and earning top grades; the modern workplace and public life require a well-rounded personality with practical skills, adaptability, and leadership thinking. School and university years provide the ideal environment to shape this character before stepping into real-world challenges.',
      'article2Sec1Title': 'First: Importance of Skill Development for Students',
      'article2Sec1Intro':
          'Life and leadership skills give students a competitive edge and prepare them for tomorrow:',
      'article2Sec1Points':
          '- Self-Confidence: Students with diverse skills face challenges boldly without fear of failure.\n'
          '- Workforce Readiness: Organizations look for initiative and problem-solving alongside academic degrees.\n'
          '- Adaptability: Rapid technological and career shifts demand flexibility and continuous self-learning.',
      'article2Sec2Title': 'Second: Key Skills Every Student Needs for a Successful Future',
      'colSkillType': 'Skill Category',
      'colSkillEx': 'Practical Examples',
      'colSkillImpact': 'Impact on Student\'s Future',
      'article2Sec3Title': 'Third: Practical Steps for Student Self-Development',
      'article2Sec3Intro':
          'Students can start their self-development journey through steady, simple habits inside and outside school or university:',
      'article2Sec3Points':
          '1. Student Clubs & Volunteering: Joining clubs and community initiatives builds hands-on teamwork and crisis-handling experience.\n'
          '2. Reading & Broadening Horizons: Daily reading outside the curriculum (self-development, biographies, history) enriches thought and expression.\n'
          '3. Time & Priority Management: Balancing studies, hobbies, and skill-building fosters discipline under pressure.\n'
          '4. Embracing Failure as Feedback: Viewing academic or social setbacks as lessons for maturity rather than discouragement.\n'
          '5. Building a Positive Network: Connecting with ambitious peers, teachers, and mentors to learn from their experience.',
      'article2OutroTitle': 'Conclusion',
      'article2Outro':
          'Investing in oneself is the true foundation of a bright future: grades may open the door to your first interview, but strong character and versatile skills sustain growth, excellence, and leadership.',
      'article3Title': 'A Famous Business & Self-Development Saying: What Does It Mean for Students?',
      'article3Intro':
          'A well-known saying in business and self-development was popularized by entrepreneurs such as Robert Kiyosaki (author of "Why \'A\' Students Work for \'C\' Students and \'B\' Students Work for the Government").',
      'article3Sec1Title': 'Origin of the Idea & Its Business Interpretation',
      'article3Sec1Intro':
          'This saying analyzes differences in mindset and skills formed during school years that later influence career paths:',
      'article3Sec1Points':
          '• A Students: Excel at following rules, executing instructions accurately, and working independently for perfection—making them skilled specialists (doctors, engineers, accountants) who value stability.\n'
          '• B Students: Balance academics with social life and develop teamwork and communication skills, often qualifying for management and supervisory roles.\n'
          '• C Students: Often think outside conventional molds, accept failure, take calculated risks, and delegate tasks—core traits in entrepreneurship.',
      'article3Sec2Title': 'What Do Research & Real-World Data Show?',
      'article3Sec2Intro':
          'Studies on career and financial success paint a balanced picture and refute the idea that academic excellence blocks leadership:',
      'article3Sec2Points':
          '• Academic Excellence Does Not Block Leadership: Data on self-made millionaires shows 41% were B students, 29% were C students, and 21% were A students—proving leadership and financial success are open to all.\n'
          '• Emotional Intelligence & Soft Skills: Organizational psychology research (including Daniel Goleman\'s work) confirms that reaching leadership positions relies heavily on emotional intelligence, negotiation, and relationship-building alongside GPA.',
      'article3SummaryTitle': 'Takeaway',
      'article3Summary':
          'In short, academic grades measure comprehension and curriculum discipline, while management and leadership rely on communication, risk management, and working with people.',
      'article4Title': 'Developing Leadership Skills',
      'article4Intro':
          'To develop leadership skills effectively, shift your mindset from "task executor" to "results-oriented," because real leadership starts with how you handle people and situations before holding any formal title.\n'
          'Here is a practical step-by-step plan to build your leadership character:',
      'article4Sec1Title': '1. Personal Skills & Emotional Intelligence',
      'article4Sec1Intro':
          'A successful leader starts by managing themselves before managing others:',
      'article4Sec1Points':
          '- Active Listening: Focus on fully understanding the other person\'s view before replying rather than just preparing a response.\n'
          '- Emotional Regulation: Stay calm under pressure; teams draw confidence and stability from a leader\'s response during crises.\n'
          '- Self-Awareness: Know your strengths and weaknesses honestly, and treat constructive feedback as growth rather than a personal attack.',
      'article4Sec2Title': '2. Team & Communication Skills',
      'article4Sec2Intro':
          'Management relies on getting work done through others rather than doing everything alone:',
      'article4Sec2Points':
          '- Art of Delegation: Let go of doing everything yourself for perfection; distribute tasks by each member\'s strengths with trust.\n'
          '- Clear Communication: State goals and expectations in simple, direct language that prevents misunderstandings.\n'
          '- Motivation & Recognition: Praise achievements publicly and share corrective feedback privately and constructively.',
      'article4Sec3Title': '3. Decision-Making & Problem-Solving',
      'article4Sec3Points':
          '- Initiative & Accountability: Don\'t always wait for instructions; propose solutions and own outcomes without blaming circumstances or the team.\n'
          '- Strategic Thinking: Train yourself to see the big picture and long-term impact of today\'s decisions beyond minor details.',
      'article4Sec4Title': 'Practical Steps You Can Start Right Away',
      'article4Sec4Points':
          '- Volunteer to Lead Small Projects: In study or work, step up to organize a project or event for real-world experience.\n'
          '- Find a Mentor: Observe a successful leader or manager nearby and learn how they run meetings and resolve conflicts.\n'
          '- Read Leadership & Psychology: Such as "The 7 Habits of Highly Effective People" by Stephen Covey or "Emotional Intelligence" by Daniel Goleman.',
      'article4SummaryTitle': 'Tailor Advice & Resources Further',
      'article4Summary':
          'Share your current stage (university student, junior employee, or new manager) and your main teamwork challenge (public speaking, delegation, or conflict resolution).',
      'articleSourcesTitle': 'Sources & References (Psychology, Organizational Studies & Labor Market)',
      'articleSourcesIntro':
          'The articles above draw on documented psychology, personal development, and labor market research:',
      'articleSourcesBody':
          '1. Sources on Academic Grades & Entrepreneurship:\n'
          '• "Why \'A\' Students Work for \'C\' Students and Why \'B\' Students Work for the Government" by Robert Kiyosaki.\n'
          '• "The Millionaire Next Door" by researchers Thomas J. Stanley and William D. Danko, a broad statistical study of self-made millionaires highlighting discipline and calculated risk-taking.\n\n'
          '2. Sources on Leadership & Emotional Intelligence:\n'
          '• "Emotional Intelligence" and "Primal Leadership" by psychologist Daniel Goleman, demonstrating the decisive role of self-awareness, emotional regulation, and interpersonal skills in leadership.\n'
          '• "The 7 Habits of Highly Effective People" by Stephen Covey, a foundational reference on proactivity, prioritization, and personal leadership.\n\n'
          '3. Sources on Student Skills & Future Workforce:\n'
          '• "The Future of Jobs Report" by the World Economic Forum (WEF), highlighting critical thinking, complex problem-solving, resilience, leadership, and AI literacy.\n'
          '• Gallup education and workforce readiness research (including the Gallup-Purdue Index), showing that extracurricular engagement, applied projects, and mentorship strongly predict career success beyond GPA alone.',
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
          'Sources: Guidance draws on Holland (RIASEC), Big Five (OCEAN), O*NET, NCDA, personality dimensions (MBTI), work values, and cited works (Kiyosaki, Stanley & Danko, Goleman, Covey, WEF, and Gallup).',
    },
    'FR': {
      'brandTitle': 'CareerMap',
      'brandTag': 'Parcours Clair',
      'heroTagline':
          'L’harmonie consciente entre vos capacités académiques et votre passion personnelle pour tracer une feuille de route vers un avenir professionnel réussi et florissant.',
      'futurePathTitle': 'Comment choisir sa voie future selon ses capacités',
      'futurePathIntro':
          'Pour un choix réussi, appuyez-vous sur la règle de la « Triple Intersection » (Passion, Capacité et Besoin du marché). Voici un plan pratique en 4 étapes :',
      'futurePathSteps':
          '1. Découverte de soi et des capacités (Évaluation interne)\n'
          '• Identifier ses points forts : Repérer les matières ou activités maîtrisées naturellement.\n'
          '• Passer des tests d’orientation : Utiliser RIASEC (Holland) ou MBTI pour cerner son environnement idéal.\n'
          '• Repérer ce qui épuise l’énergie : Écarter tôt les voies qui génèrent un ennui rapide.\n\n'
          '2. Explorer la réalité et le marché du travail (Évaluation externe)\n'
          '• Étudier l’avenir de la filière : Identifier les secteurs porteurs (technologie, IA, santé, gestion, économie verte).\n'
          '• Lire les missions réelles du métier : Regarder au-delà de l’intitulé du diplôme.\n\n'
          '3. L’expérience pratique avant la décision finale\n'
          '• Bénévolat et stages d’été : Vivre l’ambiance du métier de près.\n'
          '• Entretiens exploratoires : Échanger avec des étudiants avancés ou des professionnels.\n'
          '• Cours d’introduction courts : Suivre des cours en ligne pour tester son intérêt.\n\n'
          '4. Éviter les erreurs fréquentes\n'
          '• Imiter ses amis.\n'
          '• Suivre uniquement le souhait des parents sans dialogue sur ses capacités réelles.\n'
          '• Se focaliser uniquement sur le titre ou le revenu.',
      'futurePathSummaryTitle': 'Résumé de la bonne décision',
      'futurePathSummary':
          'Notez vos 3 meilleures options réunissant ces 3 conditions :\n'
          '1. Je peux le faire (adapté à mes capacités).\n'
          '2. J’aime le faire (suscite ma curiosité).\n'
          '3. La société en a besoin (opportunités d’avenir).\n\n'
          'Pour appliquer ces étapes dès maintenant, indiquez :\n'
          '- Votre niveau actuel (lycée ou université)\n'
          '- Vos matières ou loisirs préférés',
      'uniGuideTitle': 'Ce qu’il faut savoir avant de s’inscrire à l’université (& Alternatives techniques TVET)',
      'uniGuideIntro':
          'Avant toute inscription universitaire, l’étudiant doit vérifier six questions clés :',
      'uniGuideQuestions':
          '• Combien coûtent les études à l’université ?\n'
          '• Quelles sont les conditions d’admission ?\n'
          '• Quelles sont les spécialités proposées ?\n'
          '• Quel est le classement mondial de l’université ?\n'
          '• L’admission est-elle sélective ou difficile ?\n'
          '• Peut-on y étudier gratuitement (bourses ou exonérations) ?',
      'uniGuideMajorsTitle': 'Principales spécialités universitaires et facultés professionnelles',
      'uniGuideMajorsBody':
          'En licence (Bachelor), les concentrations académiques couvrent :\n'
          '• Sciences naturelles et mathématiques : Biologie, Chimie, Astrophysique, Mathématiques appliquées, Sciences de la Terre.\n'
          '• Ingénierie et informatique : Informatique, Bio-ingénierie, Génie électrique, Science des matériaux.\n'
          '• Sciences sociales et politique : Économie, Sciences politiques, Psychologie, Anthropologie.\n'
          '• Humanités et arts : Histoire, Arts visuels et cinéma, Études culturelles.\n\n'
          'Facultés professionnelles spécialisées :\n'
          '• Médecine et santé : Médecine, Odontologie, Santé publique.\n'
          '• Gestion, politique et droit : Administration des affaires, Politiques publiques, Droit.\n'
          '• Design, éducation et religions : Architecture et urbanisme, Éducation, Sciences religieuses.\n'
          '• Ainsi que les programmes de master, doctorat et cours en ligne gratuits.',
      'uniGuideTvetTitle': 'Pour les profils pratiques et techniques : atteindre un niveau équivalent à l’académique (TVET)',
      'uniGuideTvetIntro':
          'La voie technique et professionnelle rivalise fortement avec la voie académique :\n'
          '• Insertion rapide : Études de 2 à 2,5 ans permettant un revenu et une expérience précoces.\n'
          '• Forte demande de techniciens qualifiés : Pénurie de compétences techniques sur le marché du travail.\n'
          '• Création d’entreprise facilitée : Possibilité d’ouvrir son propre atelier ou service technique.\n\n'
          'Au niveau mondial, l’enseignement et la formation techniques et professionnels (TVET) consacrent 70 à 80 % à la pratique :',
      'uniGuideTvetPaths':
          '1. Établissements d’enseignement supérieur appliqué\n'
          '- Universités des sciences appliquées / Polytechniques (Europe, Amérique du Nord, Asie).\n'
          '- Collèges communautaires et instituts techniques (robotique, énergies renouvelables, maintenance aéronautique, soudage de précision).\n\n'
          '2. Formation en alternance / Apprentissage (Modèle allemand et suisse)\n'
          '- 2 jours en institut technique et 3 jours en entreprise.\n'
          '- Rémunération mensuelle pendant les 2 à 3 ans de formation et embauche directe.\n\n'
          '3. Académies des grandes entreprises industrielles\n'
          '- Centres de maintenance aéronautique (licences EASA ou FAA).\n'
          '- Académies de l’énergie et des véhicules électriques.\n\n'
          '4. Certifications professionnelles internationales\n'
          '- Réseaux et IT : Cisco, CompTIA.\n'
          '- Industrie et mécanique : ASME, AWS.\n'
          '- Sécurité et maintenance : OSHA.',
      'uniGuideLocalStartTitle': 'Comment commencer ses recherches dans son pays ?',
      'uniGuideLocalStart':
          '1. Ministères ou organismes publics de formation professionnelle et technique.\n'
          '2. Programmes d’apprentissage proposés par les chambres de commerce et d’industrie.\n'
          '3. Bourses de formation des grandes entreprises industrielles, ports et compagnies énergétiques.',
      'article2Title': 'Développer les compétences de l’étudiant : clé de la réussite future',
      'article2Intro':
          'La réussite moderne ne se limite plus à mémoriser les cours et obtenir de bonnes notes ; le marché du travail et la vie publique exigent une personnalité équilibrée dotée de compétences pratiques, d’adaptabilité et d’esprit de leadership.',
      'article2Sec1Title': 'Premièrement : Importance du développement des compétences',
      'article2Sec1Intro':
          'Les compétences de vie et de leadership offrent un avantage décisif :',
      'article2Sec1Points':
          '- Confiance en soi : Affronter les défis avec assurance sans craindre l’échec.\n'
          '- Préparation au marché du travail : Les employeurs recherchent l’initiative et la résolution de problèmes.\n'
          '- Capacité d’adaptation : Les évolutions rapides exigent flexibilité et apprentissage continu.',
      'article2Sec2Title': 'Deuxièmement : Compétences clés pour un avenir réussi',
      'colSkillType': 'Type de compétence',
      'colSkillEx': 'Exemples pratiques',
      'colSkillImpact': 'Impact sur l’avenir',
      'article2Sec3Title': 'Troisièmement : Étapes pratiques pour le développement personnel',
      'article2Sec3Intro':
          'L’étudiant peut progresser grâce à des habitudes simples et régulières :',
      'article2Sec3Points':
          '1. Activités étudiantes et bénévolat : Développer l’esprit d’équipe et la gestion de situations réelles.\n'
          '2. Lecture et ouverture d’esprit : Lire en dehors du programme enrichit la réflexion et l’expression.\n'
          '3. Gestion du temps et des priorités : Équilibrer études, loisirs et compétences renforce la discipline.\n'
          '4. Accepter l’échec et en tirer des leçons : Transformer les erreurs en expérience.\n'
          '5. Construire un réseau positif : S’entourer de pairs ambitieux, d’enseignants et de mentors.',
      'article2OutroTitle': 'Conclusion',
      'article2Outro':
          'Investir en soi-même est la clé d’un avenir brillant : les diplômes ouvrent la porte du premier entretien, mais la personnalité et les compétences assurent la réussite durable.',
      'article3Title': 'Une citation célèbre du monde des affaires : quel sens pour l’étudiant ?',
      'article3Intro':
          'Une citation célèbre popularisée par des entrepreneurs comme Robert Kiyosaki explique pourquoi les très bons élèves deviennent souvent spécialistes, les élèves moyens managers et d’autres entrepreneurs.',
      'article3Sec1Title': 'Origine et interprétation dans le monde professionnel',
      'article3Sec1Intro':
          'Cette réflexion analyse les habitudes acquises durant les études :',
      'article3Sec1Points':
          '• Les élèves excellents (A) : Maîtrisent la rigueur et le travail individuel, devenant d’excellents spécialistes (médecins, ingénieurs, comptables).\n'
          '• Les élèves très bien (B) : Équilibrent études et vie sociale, développant des compétences de communication et de gestion d’équipe.\n'
          '• Les élèves passables (C) : Sortent des cadres classiques, acceptent le risque et délèguent, des qualités clés en entrepreneuriat.',
      'article3Sec2Title': 'Ce que disent les études et statistiques réelles',
      'article3Sec2Intro':
          'Les recherches montrent un tableau équilibré :',
      'article3Sec2Points':
          '• L’excellence académique n’empêche pas le leadership : Parmi les millionnaires autodidactes, 41 % étaient des élèves B, 29 % des élèves C et 21 % des élèves A.\n'
          '• Intelligence émotionnelle et compétences humaines : Les travaux (comme ceux de Daniel Goleman) soulignent le rôle majeur de l’intelligence émotionnelle et de la négociation.',
      'article3SummaryTitle': 'En résumé',
      'article3Summary':
          'Les notes mesurent la maîtrise du programme, tandis que le leadership repose sur la communication, la gestion du risque et le travail collectif.',
      'article4Title': 'Développer ses compétences de leadership',
      'article4Intro':
          'Pour développer efficacement votre leadership, passez d’une posture d’« exécutant de tâches » à « orienté résultats », car le vrai leadership commence avant tout titre officiel.\n'
          'Voici un plan pratique en étapes claires :',
      'article4Sec1Title': '1. Compétences personnelles et intelligence émotionnelle',
      'article4Sec1Intro':
          'Un leader efficace commence par se gérer lui-même :',
      'article4Sec1Points':
          '- Écoute active : Cherchez à bien comprendre l’autre avant de répondre.\n'
          '- Maîtrise émotionnelle : Gardez votre calme sous pression pour inspirer confiance et stabilité.\n'
          '- Conscience de soi : Identifiez honnêtement vos forces et axes d’amélioration et accueillez les retours constructifs.',
      'article4Sec2Title': '2. Gestion d’équipe et communication',
      'article4Sec2Intro':
          'La gestion repose sur l’accomplissement avec les autres :',
      'article4Sec2Points':
          '- Art de la délégation : Répartissez les missions selon les forces de chacun avec confiance.\n'
          '- Communication claire : Exprimez objectifs et attentes simplement pour éviter les malentendus.\n'
          '- Motivation et reconnaissance : Valorisez les réussites publiquement et donnez les retours correctifs en privé.',
      'article4Sec3Title': '3. Prise de décision et résolution de problèmes',
      'article4Sec3Points':
          '- Initiative et responsabilité : Proposez des solutions et assumez vos choix sans blâmer les autres.\n'
          '- Vision stratégique : Gardez une vue d’ensemble et anticipez l’impact à long terme.',
      'article4Sec4Title': 'Actions concrètes à lancer dès maintenant',
      'article4Sec4Points':
          '- Mener de petits projets : Organisez une activité ou un projet collectif pour gagner de l’expérience.\n'
          '- Trouver un mentor : Observez un leader inspirant sur la gestion des réunions et des conflits.\n'
          '- Lire sur le leadership et la psychologie : Comme « Les 7 Habitudes... » de Stephen Covey ou « L’Intelligence émotionnelle » de Daniel Goleman.',
      'article4SummaryTitle': 'Pour personnaliser davantage',
      'article4Summary':
          'Précisez votre étape actuelle (étudiant, débutant, nouveau manager) et votre principal défi d’équipe (prise de parole, délégation ou gestion des conflits).',
      'articleSourcesTitle': 'Sources et références (Psychologie, études organisationnelles et marché du travail)',
      'articleSourcesIntro':
          'Les articles ci-dessus s’appuient sur des références reconnues :',
      'articleSourcesBody':
          '1. Notes scolaires et entrepreneuriat :\n'
          '• « Why \'A\' Students Work for \'C\' Students and Why \'B\' Students Work for the Government » de Robert Kiyosaki.\n'
          '• « The Millionaire Next Door » de Thomas J. Stanley et William D. Danko, étude statistique sur les millionnaires autodidactes.\n\n'
          '2. Leadership et intelligence émotionnelle :\n'
          '• « Emotional Intelligence » et « Primal Leadership » du psychologue Daniel Goleman.\n'
          '• « Les 7 Habitudes de ceux qui réalisent tout ce qu’ils entreprennent » de Stephen Covey.\n\n'
          '3. Compétences des étudiants et avenir du travail :\n'
          '• Rapports « The Future of Jobs Report » du Forum économique mondial (WEF).\n'
          '• Recherches Gallup sur l’éducation et la préparation professionnelle (Gallup-Purdue Index).',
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
          'Sources : Holland (RIASEC), Big Five (OCEAN), O*NET, NCDA, dimensions de personnalité (MBTI), valeurs professionnelles et auteurs cités (Kiyosaki, Stanley & Danko, Goleman, Covey, WEF, Gallup).',
    },
  };

  static const List skillTableRows = [
    {
      'type_AR': 'المهارات التواصلية',
      'ex_AR': 'التحدث أمام الجمهور، الاستماع الفعّال، الإقناع.',
      'impact_AR': 'بناء علاقات مهنية قوية والنجاح في مقابلات العمل.',
      'type_EN': 'Communication Skills',
      'ex_EN': 'Public speaking, active listening, persuasion.',
      'impact_EN': 'Building strong professional networks and excelling in interviews.',
      'type_FR': 'Compétences relationnelles',
      'ex_FR': 'Prise de parole en public, écoute active, persuasion.',
      'impact_FR': 'Bâtir un réseau solide et réussir les entretiens.',
    },
    {
      'type_AR': 'المهارات القيادية',
      'ex_AR': 'العمل الجماعي، إدارة الوقت، تحمل المسؤولية.',
      'impact_AR': 'التأهل للمناصب الإشرافية والقدرة على إدارة المشاريع.',
      'type_EN': 'Leadership Skills',
      'ex_EN': 'Teamwork, time management, accountability.',
      'impact_EN': 'Qualifying for supervisory roles and managing projects effectively.',
      'type_FR': 'Compétences de leadership',
      'ex_FR': 'Travail d’équipe, gestion du temps, sens des responsabilités.',
      'impact_FR': 'Accéder aux postes de responsabilité et gérer des projets.',
    },
    {
      'type_AR': 'المهارات الذهنية',
      'ex_AR': 'التفكير النقدي، الإبداع، حل المشكلات.',
      'impact_AR': 'اتخاذ قرارات صائبة والابتكار في بيئة العمل.',
      'type_EN': 'Cognitive Skills',
      'ex_EN': 'Critical thinking, creativity, problem-solving.',
      'impact_EN': 'Making sound decisions and innovating in the workplace.',
      'type_FR': 'Compétences cognitives',
      'ex_FR': 'Esprit critique, créativité, résolution de problèmes.',
      'impact_FR': 'Prendre de bonnes décisions et innover au travail.',
    },
    {
      'type_AR': 'المهارات التقنية',
      'ex_AR': 'التعامل مع الذكاء الاصطناعي، البحث الرقمي، البرمجة الأساسية.',
      'impact_AR': 'مواكبة متطلبات الوظائف الحديثة وزيادة الإنتاجية.',
      'type_EN': 'Technical Skills',
      'ex_EN': 'Working with AI tools, digital research, basic coding.',
      'impact_EN': 'Keeping pace with modern job demands and boosting productivity.',
      'type_FR': 'Compétences techniques',
      'ex_FR': 'Outils d’IA, recherche numérique, notions de programmation.',
      'impact_FR': 'Répondre aux exigences modernes et accroître sa productivité.',
    },
  ];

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

  static const List> tracks = [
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

  String _field(Map<String, String> item, String prefix) {
    final localized = item['${prefix}_$lang'];
    if (localized != null && localized.isNotEmpty) {
      return localized;
    }
    return item['${prefix}_AR'] ?? '';
  }

  String _commentAuthor(Map<String, String> c) {
    final direct = c['author'] ?? '';
    if (direct.isNotEmpty) return direct;
    return _field(c, 'author');
  }

  String _commentText(Map<String, String> c) {
    final direct = c['text'] ?? '';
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

  Widget _buildHeroMasthead() {
    const order = ['AR', 'EN', 'FR'];
    final nextCode = order[(order.indexOf(lang) + 1) % order.length];
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 22),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1040),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFFCBD5E1)),
                    ),
                    child: Text(
                      _t('brandTag'),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A),
                      ),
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
              const SizedBox(height: 12),
              Image.asset(
                'assets/logo.png',
                height: 155,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Column(
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.explore_outlined,
                          size: 40,
                          color: Color(0xFF0F172A),
                        ),
                        const SizedBox(width: 10),
                        ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Color(0xFF0F172A), Color(0xFF0284C7)],
                          ).createShader(bounds),
                          child: Text(
                            _t('brandTitle'),
                            style: const TextStyle(
                              fontSize: 46,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.2,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 220,
                      height: 3,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF0284C7), Color(0xFF0F172A), Color(0xFF0284C7)],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 780),
                child: Text(
                  _t('heroTagline'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    height: 1.65,
                    color: Color(0xFF1E293B),
                  ),
                ),
              ),
            ],
          ),
        ),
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

  Widget _buildSkillsMatrixTable() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFCBD5E1)),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Table(
        border: TableBorder.symmetric(
          inside: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        columnWidths: const {
          0: FlexColumnWidth(1.1),
          1: FlexColumnWidth(1.5),
          2: FlexColumnWidth(1.5),
        },
        children: [
          TableRow(
            decoration: const BoxDecoration(color: Color(0xFFF1F5F9)),
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  _t('colSkillType'),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  _t('colSkillEx'),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  _t('colSkillImpact'),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5),
                ),
              ),
            ],
          ),
          ...skillTableRows.map((row) {
            return TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    _field(row, 'type'),
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    _field(row, 'ex'),
                    style: const TextStyle(fontSize: 12, height: 1.45),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    _field(row, 'impact'),
                    style: const TextStyle(fontSize: 12, height: 1.45),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildEditorialArticlesSection() {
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
                border: Border.all(color: const Color(0xFFCBD5E1)),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    color: const Color(0xFF0F172A),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text(
                      _t('futurePathTitle'),
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _t('futurePathIntro'),
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.65,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _t('futurePathSteps'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.65,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F9FF),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFFBAE6FD)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _t('futurePathSummaryTitle'),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13.5,
                            color: Color(0xFF0369A1),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _t('futurePathSummary'),
                          style: const TextStyle(
                            fontSize: 12.5,
                            height: 1.6,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            Container(
              width: double.infinity,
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
                    color: const Color(0xFF0369A1),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text(
                      _t('uniGuideTitle'),
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _t('uniGuideIntro'),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Text(
                      _t('uniGuideQuestions'),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        height: 1.65,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _t('uniGuideMajorsTitle'),
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _t('uniGuideMajorsBody'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.65,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const Divider(height: 24),
                  Text(
                    _t('uniGuideTvetTitle'),
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0369A1),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _t('uniGuideTvetIntro'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.65,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _t('uniGuideTvetPaths'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.65,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F9FF),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFFBAE6FD)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _t('uniGuideLocalStartTitle'),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13.5,
                            color: Color(0xFF0369A1),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _t('uniGuideLocalStart'),
                          style: const TextStyle(
                            fontSize: 12.5,
                            height: 1.6,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            LayoutBuilder(
              builder: (context, constraints) {
                final article2Card = Container(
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
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        child: Text(
                          _t('article2Title'),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _t('article2Intro'),
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.65,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _t('article2Sec1Title'),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _t('article2Sec1Intro'),
                        style: const TextStyle(fontSize: 12.5, color: Color(0xFF334155)),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _t('article2Sec1Points'),
                        style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.6,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _t('article2Sec2Title'),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildSkillsMatrixTable(),
                      const SizedBox(height: 12),
                      Text(
                        _t('article2Sec3Title'),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _t('article2Sec3Intro'),
                        style: const TextStyle(fontSize: 12.5, color: Color(0xFF334155)),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _t('article2Sec3Points'),
                        style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.6,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _t('article2OutroTitle'),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _t('article2Outro'),
                              style: const TextStyle(
                                fontSize: 12.5,
                                height: 1.55,
                                color: Color(0xFF1E293B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );

                final article3Card = Container(
                  width: double.infinity,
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
                        color: const Color(0xFF1E293B),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        child: Text(
                          _t('article3Title'),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _t('article3Intro'),
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.65,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _t('article3Sec1Title'),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _t('article3Sec1Intro'),
                        style: const TextStyle(fontSize: 12.5, color: Color(0xFF334155)),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _t('article3Sec1Points'),
                        style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.65,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _t('article3Sec2Title'),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _t('article3Sec2Intro'),
                        style: const TextStyle(fontSize: 12.5, color: Color(0xFF334155)),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _t('article3Sec2Points'),
                        style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.65,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F9FF),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: const Color(0xFFBAE6FD)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _t('article3SummaryTitle'),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13.5,
                                color: Color(0xFF0369A1),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _t('article3Summary'),
                              style: const TextStyle(
                                fontSize: 12.5,
                                height: 1.6,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );

                if (constraints.maxWidth >= 820) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: article2Card),
                      const SizedBox(width: 14),
                      Expanded(child: article3Card),
                    ],
                  );
                }

                return Column(
                  children: [
                    article2Card,
                    const SizedBox(height: 14),
                    article3Card,
                  ],
                );
              },
            ),
            const SizedBox(height: 14),

            Container(
              width: double.infinity,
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
                    color: const Color(0xFF0369A1),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text(
                      _t('article4Title'),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _t('article4Intro'),
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.65,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _t('article4Sec1Title'),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _t('article4Sec1Intro'),
                    style: const TextStyle(fontSize: 12.5, color: Color(0xFF334155)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _t('article4Sec1Points'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.65,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _t('article4Sec2Title'),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _t('article4Sec2Intro'),
                    style: const TextStyle(fontSize: 12.5, color: Color(0xFF334155)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _t('article4Sec2Points'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.65,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _t('article4Sec3Title'),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _t('article4Sec3Points'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.65,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _t('article4Sec4Title'),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _t('article4Sec4Points'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.65,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F9FF),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFFBAE6FD)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _t('article4SummaryTitle'),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13.5,
                            color: Color(0xFF0369A1),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _t('article4Summary'),
                          style: const TextStyle(
                            fontSize: 12.5,
                            height: 1.6,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            Container(
              width: double.infinity,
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
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text(
                      _t('articleSourcesTitle'),
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _t('articleSourcesIntro'),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _t('articleSourcesBody'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.65,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ],
              ),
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
                    _buildHeroMasthead(),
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
                      _buildEditorialArticlesSection(),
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

  Widget _buildTracksSection(List> filtered) {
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
        ...tracks.where((item) { final q = query.trim().toLowerCase(); final matchGroup = selectedGroup == 'ALL' || (item['group']?.toString() ?? '') == selectedGroup; final matchQuery = q.isEmpty || item.values.any((v) => v.toString().toLowerCase().contains(q)); return matchGroup && matchQuery; }).map((item) {
          final keyId = item['title_AR'] ?? '';
          final isExpanded = expandedTrackTitle == keyId;
          final imgUrl = item['image'] ?? '';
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
                              '${_groupLabel(item['group'] ?? 'ALL')} — ${_field(item, 'title')}',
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
          final partner = item['partner'] ?? '';
          final url = item['url'] ?? '';
          final imgUrl = item['image'] ?? '';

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
                  '${_stageLabel(item['stage'] ?? 'ALL')} — ${_supplyCatLabel(item['cat'] ?? 'ALL')}',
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
          final imgUrl = b['image'] ?? '';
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
                  '${_commentAuthor(c)} (${_roleLabel(c['role'] ?? 'STUDENT')})',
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _t('refs'),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  height: 1.55,
                ),
              ),
              const Divider(height: 18),
              Text(
                _t('articleSourcesBody'),
                style: const TextStyle(
                  fontSize: 12.5,
                  height: 1.65,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
 
