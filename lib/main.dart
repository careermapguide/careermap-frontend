import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
class AffiliateLinks {
  // 1. Levanta (بانتظار موافقة الحساب وتوليد رابط التتبع)
  static const String cleverFox = 'https://cleverfoxplanner.com';

  // 2. Rakuten Advertising (بانتظار قبول الطلبات واستخراج روابط Deep Link)
  static const String pearsonInformIT = 'https://www.informit.com';
  static const String alibris = 'https://www.alibris.com';
  static const String cottonOn = 'https://cottonon.com/US/';
}

void main() {
  runApp(const CareerMapApp());
}

class CareerMapApp extends StatelessWidget {
  const CareerMapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CareerMap | Student Academic & Career Guidance',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F2942),
          primary: const Color(0xFF0F2942),
          secondary: const Color(0xFF1E6B7B),
          surface: Colors.white,
        ),
        fontFamily: 'Segoe UI',
      ),
      home: const HomePage(),
    );
  }
}

class ContentItem {
  final String tag;
  final String title;
  final String summary;
  final String fullContent;
  final IconData icon;
  final Color accentColor;

  const ContentItem({
    required this.tag,
    required this.title,
    required this.summary,
    required this.fullContent,
    required this.icon,
    required this.accentColor,
  });
}

class AssessmentItem {
  final String badge;
  final String title;
  final String subtitle;
  final String url;
  final IconData icon;

  const AssessmentItem({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.url,
    required this.icon,
  });
}

class StoreItem {
  final String badge;
  final String title;
  final String subtitle;
  final String shippingNote;
  final String url;
  final IconData icon;

  const StoreItem({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.shippingNote,
    required this.url,
    required this.icon,
  });
}

class ReferenceItem {
  final String author;
  final String work;

  const ReferenceItem({
    required this.author,
    required this.work,
  });
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const String contactEmail = 'careermapguide@gmail.com';

  static const List<ContentItem> leftColumnItems = [
    ContentItem(
      tag: 'ARTICLE 01',
      title: "'A', 'B', and 'C' Students: What Shapes Career and Leadership Paths?",
      summary:
          'How academic habits, mindsets, and emotional intelligence influence career trajectories, management roles, and entrepreneurship.',
      icon: Icons.insights_rounded,
      accentColor: Color(0xFF0F2942),
      fullContent: '''
A Famous Saying in the World of Business and Self-Development

There is a well-known adage in the worlds of business and personal development, popularized by the writings of entrepreneurs and authors such as Robert Kiyosaki (Why 'A' Students Work for 'C' Students, and 'B' Students Work for the Government).

The Origin and Interpretation of This Concept in the Business World

This idea is based on an analysis of differences in skills and mindsets that students develop during their education—factors that help shape their subsequent career paths:
- 'A' Students: They often excel at adhering to rules, following instructions precisely, and working independently to achieve high standards. This often prepares them well for specialized or technical roles—such as medicine, engineering, and accounting—where precision matters and risk tolerance may be lower.
- 'B' Students: They tend to balance academics with social engagement and often possess strong communication, coordination, and teamwork skills, which can qualify them for managerial and supervisory roles.
- 'C' Students: They do not always conform to traditional molds; some think outside the box, tolerate setbacks, take calculated risks, and delegate tasks—traits often associated with entrepreneurship and building ventures.

What Do Research and Real-World Statistics Say?

Studies on career and financial success present a more balanced picture, refuting the idea that academic excellence prevents leadership:
- Academic achievement does not preclude leadership: Statistical data on self-made millionaires shows that 41% were "very good" students, 29% were "satisfactory" (average) students, and 21% were "excellent" students—suggesting that leadership and financial success are accessible across different academic profiles rather than belonging exclusively to lower grades.
- Emotional intelligence and soft skills: Research in organizational psychology—such as studies by Daniel Goleman—indicates that reaching managerial and leadership roles depends heavily on emotional intelligence, negotiation skills, and relationship-building alongside academic performance.

In short, university grades largely reflect mastery of coursework and adherence to a curriculum, whereas management and leadership rely on communication, risk management, and working effectively with others.
''',
    ),
    ContentItem(
      tag: 'ARTICLE 02',
      title: 'What Does a Student Gain During Their Studies?',
      summary:
          'How key mindsets and core practical skills built during education prepare students for long-term career growth and adaptability.',
      icon: Icons.school_rounded,
      accentColor: Color(0xFF1E6B7B),
      fullContent: '''
What Does a Student Gain During Their Studies?

During their studies, students build a blend of practical skills and mindsets—such as lifelong learning, critical thinking, adaptability, and communication—that shape how they solve problems, collaborate with others, and grow in their careers.

Key Mindsets
- Lifelong learning and curiosity: Treating school or university as a launchpad rather than a finish line, staying curious, and learning how to pick up new tools independently.
- Growth and entrepreneurial mindset: Viewing challenges as opportunities to improve rather than threats to confidence, and taking initiative instead of waiting for what to do.
- Adaptability and resilience: Adjusting smoothly when plans, teams, or industries shift, and bouncing back effectively from setbacks.
- Accountability and ethical judgment: Owning mistakes, honoring commitments, and making fair, responsible decisions.

Core Skills
- Critical thinking and problem-solving: Breaking down complex problems, evaluating information objectively, and making sound decisions.
- Communication and teamwork: Writing and speaking clearly, listening actively, and collaborating across diverse personalities and backgrounds.
- Time management and organization: Balancing deadlines, prioritizing tasks, and keeping projects moving without burnout.
- Digital and data literacy: Using modern software, AI tools, and basic data analysis to work smarter and stay current.
- Emotional intelligence and relationship building: Reading team dynamics, handling feedback constructively, and building genuine connections with peers and mentors.

How They Shape Your Career
- Faster adaptation in new roles: Knowing how to learn on the go helps you get up to speed quickly when starting a job or switching fields.
- Stronger trust and leadership: Reliability, clear communication, and calm problem-solving make leaders and teams more confident entrusting you with larger responsibilities.
- Long-term career durability: Technical tools can become outdated over time, while strong habits, adaptability, and sound judgment keep you relevant as workplaces evolve.
''',
    ),
    ContentItem(
      tag: 'ACADEMIC GUIDE',
      title: 'University Majors: B.Sc., B.A., B.B.A., and B.F.A. Explained',
      summary:
          'A clear overview of the four main undergraduate degree tracks, common specializations, and a side-by-side comparison.',
      icon: Icons.account_balance_rounded,
      accentColor: Color(0xFF2B5B84),
      fullContent: '''
University Majors

At the undergraduate level, specializations are often referred to as academic majors or concentrations and commonly include four primary degree tracks:

1. Bachelor of Science (B.Sc. / B.S.)
- Focus: STEM, technical, and quantitative subjects featuring structured coursework, laboratory work, and research.
- Common Majors: Computer science, engineering, biology, nursing, mathematics, and data science.
- Typical Length: Usually 3 to 4 years, depending on the country and institution.

2. Bachelor of Arts (B.A.)
- Focus: Humanities, social sciences, and creative disciplines offering broader elective flexibility, communication, and critical analysis.
- Common Majors: Psychology, economics, history, English, political science, and communications.
- Typical Length: Usually 3 to 4 years, depending on the country and institution.

3. Bachelor of Business Administration (B.B.A.)
- Focus: Practical and applied aspects of the corporate and economic world, commonly offered by colleges of business and administrative sciences (such as the College of Administrative Sciences at Kuwait University, or private universities like AUM and GUST).
- Common Majors:
  - Accounting: Financial auditing, taxation, and budgeting.
  - Finance and Investment: Investment portfolio management, banking, and financial markets.
  - Marketing: Consumer behavior, advertising, and digital marketing.
  - Management & Supply Chain: Human resource management, operations, and logistics.
  - Management Information Systems (MIS): Bridging technology and data management within organizations.

4. Bachelor of Fine Arts (B.F.A.)
- Focus: Creative and technical skills—relying heavily on studio work and hands-on application rather than the theoretical focus found in B.A. programs—typically offered by colleges of architecture, arts, and design.
- Common Majors:
  - Graphic Design & Visual Communication: Designing visual identities, print media, and digital interfaces.
  - Interior Design: Planning interior spaces, decor, and lighting.
  - Fine Arts: Drawing, sculpture, and ceramics.
  - Film Production & Animation: Directing, editing, and character design.
  - Fashion Design: Clothing design, textiles, and fashion brand management.

Quick Comparison of Undergraduate Degrees

- B.Sc. (Bachelor of Science)
  - Primary Focus: Scientific research, laboratory work, and mathematics.
  - Key Examples: Computer science, engineering, biology, and physics.

- B.A. (Bachelor of Arts / Humanities)
  - Primary Focus: Humanities, languages, and social sciences.
  - Key Examples: English literature, history, psychology, and media studies.

- B.B.A. (Bachelor of Business Administration)
  - Primary Focus: Market applications, finance, and corporate management.
  - Key Examples: Accounting, finance, and marketing.

- B.F.A. (Bachelor of Fine Arts)
  - Primary Focus: Intensive artistic practice and studio work.
  - Key Examples: Graphic design, interior design, and painting.
''',
    ),
  ];

  static const List<ContentItem> rightColumnItems = [
    ContentItem(
      tag: 'ARTICLE 03',
      title: 'How a Student Can Choose a Future Path Based on Their Abilities',
      summary:
          'A practical four-step framework based on the intersection of ability, passion, and market demand to help students choose the right path.',
      icon: Icons.explore_rounded,
      accentColor: Color(0xFF1E6B7B),
      fullContent: '''
How a Student Can Choose a Future Path Based on Their Abilities

To achieve the best outcome when choosing your future path, rely on the "triple intersection" principle: passion, ability, and market demand. Choosing a field of study or profession based solely on emotional desire or social pressure can often lead to setbacks; conversely, this intersection supports both sustainability and long-term success.

Here is a practical, four-step plan to help any student identify the path best suited to their abilities:

1. Self-Discovery and Ability Assessment (Internal Evaluation)
Before exploring specific fields of study, a student must understand their own personality and innate strengths:
- Identify your strengths: Ask yourself which subjects or activities you grasp quickly and execute proficiently without excessive effort—whether working with numbers and analysis, writing and communication, design and visual creativity, or solving technical problems.
- Take vocational aptitude tests: Use reliable assessments—such as the Holland Codes (RIASEC) or the Myers-Briggs Type Indicator (MBTI)—to gain a clearer picture of the work environments that align with your nature (office-based, field-based, creative, or social).
- Pay attention to what drains your energy: Recognizing what you dislike or what quickly bores you is just as important as identifying what you enjoy; it helps you rule out unsuitable paths early on.

2. Exploring Reality and the Job Market (External Evaluation)
Once you have narrowed down the fields that align with your abilities, connect them to the practical realities of the professional world:
- Research the future outlook for the field: Familiarize yourself with in-demand skills for the coming years—such as technology, artificial intelligence, healthcare, management, and the green economy—while being cautious of sectors where opportunities are declining.
- Research the actual job description: Do not be swayed merely by an appealing-sounding major; examine the daily tasks and responsibilities that a graduate in that field actually performs.

3. Gain Practical Experience Before Making a Final Decision
Theoretical knowledge alone is not enough to determine whether a path is the right fit for you:
- Volunteer and seek summer internships: Try volunteering or completing a short field internship in a sector that interests you to get a firsthand look at the profession in action.
- Consult with experienced individuals (informational interviews): Reach out to upper-year students or professionals working in your target field, and ask about both the rewards and the toughest daily challenges they encounter.
- Take short introductory courses: Explore introductory lectures covering the fundamentals of the field; enjoying the learning process and grasping core concepts is a strong positive indicator.

4. Avoid Common Pitfalls When Making Your Choice
Ensure that your decision is not driven by any of the following:
- Following your friends: Everyone has different strengths and circumstances; what suits a friend may not be the right fit for you.
- Solely trying to fulfill your parents' wishes: Listen respectfully to your parents' advice and draw upon their experience, then engage in a calm discussion about your true capabilities to reach common ground that satisfies you and reassures them.
- Being dazzled solely by job titles or potential earnings: Lasting success and prosperity stem from mastery and excellence in a field where you genuinely excel—not merely from a prestigious title.

Summary for Making the Right Decision
Create a shortlist of your top three options that satisfy all three criteria:
1. You are capable of doing it (it aligns with your cognitive abilities and skills).
2. You enjoy doing it (it sparks your curiosity and sustains your interest).
3. There is a real-world need for it (it offers solid career opportunities and future growth).

Start by writing down your current stage of study alongside the subjects and activities you excel at most, then test your top three options against these three pillars.
''',
    ),
    ContentItem(
      tag: 'ARTICLE 04',
      title: 'Developing Student Skills: The Key to Future Success',
      summary:
          'Why building practical, leadership, cognitive, and technical skills alongside academic studies is essential for long-term career success.',
      icon: Icons.trending_up_rounded,
      accentColor: Color(0xFF0F2942),
      fullContent: '''
Developing Student Skills: The Key to Future Success

In the modern era, success is no longer defined solely by memorizing curricula or achieving top grades. Today's job market and public life demand well-rounded individuals who possess practical skills, adaptability, and a leadership mindset. The academic years provide the ideal environment to build and refine these qualities before stepping into the challenges of the real world.

First: The Importance of Skill Development for Students
Life and leadership skills give students a clear competitive edge and prepare them for the future. Their importance is reflected in:
- Boosting Self-Confidence: Students with a diverse skill set face challenges with confidence and resilience, without letting fear of failure hold them back.
- Job Market Readiness: Modern organizations value initiative, practical competence, and problem-solving abilities alongside academic credentials.
- Adaptability: Rapid technological and professional shifts require high flexibility and a continuous capacity for self-directed learning.

Second: Key Skills Students Need for a Successful Future
- Communication Skills
  - Practical Examples: Public speaking, active listening, and persuasion.
  - Impact on the Student's Future: Building strong professional relationships and excelling in interviews and team settings.

- Leadership Skills
  - Practical Examples: Teamwork, time management, and taking responsibility.
  - Impact on the Student's Future: Qualifying for supervisory roles and managing projects effectively.

- Cognitive Skills
  - Practical Examples: Critical thinking, creativity, and problem-solving.
  - Impact on the Student's Future: Making sound decisions and fostering innovation in the workplace.

- Technical Skills
  - Practical Examples: Working with artificial intelligence, digital research, and foundational programming.
  - Impact on the Student's Future: Keeping pace with modern workplace demands and boosting productivity.

Third: Practical Steps for Student Self-Development
Students can begin their self-development journey through simple, consistent steps—both inside and outside school or university:
1. Participating in student and volunteer activities: Joining school or university clubs and engaging in volunteer work builds real-world experience in collaborating with diverse personalities and handling challenges.
2. Reading and broadening one's horizons: Dedicating daily time to reading beyond the curriculum—such as books on self-development, biographies, or history—enriches thinking and strengthens expression.
3. Learning time management and prioritization: Practicing how to balance academics, hobbies, and skill development fosters discipline and the ability to deliver results under pressure.
4. Embracing failure and learning from it: Viewing academic or social setbacks as valuable lessons for personal growth rather than reasons for discouragement.
5. Building a positive network: Surrounding oneself with ambitious, hardworking peers and connecting with teachers and mentors to learn from their experience.

Conclusion
The finest investment that secures a bright future for any student is an investment in oneself. While academic degrees may open the door to an initial interview, it is character, adaptability, and a diverse skill set that sustain long-term excellence and leadership.

Reference Note
- The Future of Jobs Report (World Economic Forum) highlights critical thinking, complex problem-solving, resilience, leadership, and working effectively with artificial intelligence among the core competencies shaping the global labor market.
''',
    ),
    ContentItem(
      tag: 'CAREER TRACK',
      title: 'Technical Education & Applied Career Pathways',
      summary:
          'How hands-on technical education, co-op programs, and applied polytechnic degrees prepare students for global engineering and tech leadership.',
      icon: Icons.precision_manufacturing_rounded,
      accentColor: Color(0xFF236477),
      fullContent: '''
Technical Education & Applied Career Pathways

Technical education—often part of Technical and Vocational Education and Training (TVET) or Career and Technical Education (CTE)—focuses on practical, hands-on skills and applied knowledge that prepare students for specific trades, technical roles, and engineering professions.

What It Covers
- Hands-on learning: Labs, workshops, simulations, and real-world projects alongside core theory.
- Common fields: Information technology and cybersecurity, engineering and manufacturing, healthcare, skilled trades (such as electrical, welding, or automotive), and applied business.
- Where it happens: Secondary/high school tracks, trade and vocational schools, polytechnics, community and technical colleges, and university applied programs.

Why Students Choose It
- Direct career readiness: Builds job-specific skills and practical experience suited to immediate entry-level work or apprenticeships.
- Flexible pathways: Many programs offer diplomas, certificates, or integrated pathways into bachelor's degrees.
- In-demand skills: Aligns closely with technical and operational roles needed across modern industries.

While traditional academic routes often prioritize theory over execution, students who excel at building, optimizing, and solving tangible problems can gain tremendous global market value through cooperative engineering programs, elite polytechnic degrees, and dual-study models that combine rigorous applied training with direct industry experience.

1. Core Educational Pathways
- Cooperative (Co-op) Education
  - Structure: Alternates full-time academic semesters with full-time paid industry placements (12–20 months total).
  - Best For: Engineering, Computer Science, and Applied Sciences.
  - Global Prestige & ROI: Graduates enter the job market with nearly two years of experience at leading global firms.

- Dual Studies (Duales Studium)
  - Structure: Combines university lectures with structured vocational training inside a sponsoring corporation.
  - Best For: Mechatronics, Industrial Engineering, and Manufacturing.
  - Global Prestige & ROI: Often includes tuition sponsorship, a paid stipend from day one, and strong management-track placement.

- Applied Polytechnic Degrees
  - Structure: Focuses heavily on laboratory work, prototyping, and industry-sponsored capstone projects.
  - Best For: Robotics, Energy Systems, and Advanced Manufacturing.
  - Global Prestige & ROI: High employability with rapid progression into technical leadership roles.

- Accelerated Technical Fellowships
  - Structure: Intensive, project-based programs bypassing traditional lecture formats in favor of real-world sprints.
  - Best For: Software Engineering, AI Systems, and Hardware Startups.
  - Global Prestige & ROI: Direct access to innovation ecosystems and high-growth global tech hubs.

2. Premier Global & Regional Institutions
- North America (Co-op & Applied Engineering)
  - University of Waterloo (Canada): Runs the world's largest co-op program, feeding directly into Silicon Valley, global fintech, and hardware leaders.
  - Georgia Institute of Technology (USA): Renowned for hands-on makerspaces, an extensive co-op network, and top-tier industrial and mechanical engineering programs.
  - Purdue University (USA): Deep ties to global aerospace, defense, and advanced manufacturing, emphasizing practical lab execution.

- Europe (Polytechnics & Dual-Study Powerhouses)
  - ETH Zurich (Switzerland): Bridges world-leading technical rigor with industry spin-offs and precision engineering laboratories.
  - TU Delft (Netherlands): Emphasizes design-based engineering, civil infrastructure, aerospace, and renewable energy systems through practical team challenges.
  - TU Munich & Baden-Württemberg Cooperative State University (Germany): Offers direct integration with German industrial leaders (such as Siemens, Bosch, and BMW) through applied engineering and dual-study tracks.

- Asia-Pacific (Innovation & Industrial Execution)
  - Nanyang Technological University (Singapore): Features deep industry partnerships in smart manufacturing, clean energy, and applied robotics.
  - KAIST (South Korea): Focuses on rapid prototyping, semiconductor hardware, and applied technology commercialization.

- Kuwait & Regional Applied Pathways
  - Australian University (AU) in Kuwait: Offers an internationally validated applied engineering curriculum bridging technical diplomas with bachelor's degrees.
  - Kuwait College of Science and Technology (KCST): Focuses on practical technology, electronics, and cybersecurity with modern laboratory infrastructure.
  - Scholarship Pathways (MOHE / KPC): Utilizing Kuwait's Ministry of Higher Education or Kuwait Petroleum Corporation scholarships to attend top-tier global polytechnics (such as Purdue, Georgia Tech, or UK Russell Group engineering schools) offers funded entry into global technical leadership.

3. Step-by-Step Career Roadmap
- Phase 1: Foundation & Portfolio (High School / Early Undergrad)
  - Build Tangible Proof: Replace passive extracurriculars with physical or digital builds (robotics competitions, open-source contributions, CAD designs, or functional hardware).
  - Target Industry Certifications: Acquire early credentials in cloud architecture, industrial automation, or data systems to stand out for early internships.

- Phase 2: Execution & Industry Integration (University Years)
  - Prioritize Co-op Semesters: Choose institutions that allow you to pause classes for 4-to-8-month full-time engineering placements.
  - Compete Globally: Join international engineering teams (such as Formula Student, Solar Car Challenge, or RoboCup), which act as direct recruiting pipelines for multinational firms.

- Phase 3: Specialization & Global Mobility (Early Career)
  - Enter Rotational Leadership Programs: Target Technical Rotational Programs at multinational corporations (such as Siemens, SLB, GE, or Schneider Electric) that rotate high-potential technical graduates across different countries every 6–12 months.
  - Bridge Tech and Business: After 3–5 years of hands-on technical execution, add a specialized Master of Engineering Management (MEM) or executive certification to transition into Chief Technology Officer (CTO) or VP of Engineering tracks.
''',
    ),
  ];

  static const List<AssessmentItem> assessments = [
    AssessmentItem(
      badge: 'HOLLAND CODES (RIASEC)',
      title: 'O*NET Interest Profiler',
      subtitle:
          'Official U.S. Department of Labor career interest assessment matching your personality type with real-world occupations.',
      url: 'https://www.mynextmove.org/explore/ip',
      icon: Icons.compass_calibration_rounded,
    ),
    AssessmentItem(
      badge: 'PERSONALITY TYPE (MBTI)',
      title: '16Personalities Assessment',
      subtitle:
          'Discover your communication style, learning preferences, and ideal team environment in under 12 minutes.',
      url: 'https://www.16personalities.com/',
      icon: Icons.psychology_rounded,
    ),
    AssessmentItem(
      badge: 'CHARACTER STRENGTHS',
      title: 'VIA Character Strengths Survey',
      subtitle:
          'Scientifically validated assessment identifying your core personal strengths to guide academic and leadership growth.',
      url: 'https://www.viacharacter.org/',
      icon: Icons.auto_awesome_rounded,
    ),
  ];

  static const List<StoreItem> storeItems = [
    StoreItem(
      badge: 'EUROPEAN BRAND • ITALY',
      title: 'Moleskine',
      subtitle:
          'Global Italian brand specializing in durable academic notebooks, annual planners, and clean writing tools for lectures and research.',
      shippingNote: 'Purchase & delivery completed on the official store.',
      url: 'https://www.moleskine.com',
      icon: Icons.menu_book_rounded,
    ),
    StoreItem(
      badge: 'EUROPEAN BRAND • GERMANY',
      title: 'Leuchtturm1917',
      subtitle:
          'German stationery maker known for indexed notebooks, structured bullet journals, and systematic study note-taking tools.',
      shippingNote: 'Purchase & delivery completed on the official store.',
      url: 'https://www.leuchtturm1917.com',
      icon: Icons.edit_note_rounded,
    ),
    StoreItem(
      badge: 'EUROPEAN BRAND • UK',
      title: 'Clever Fox',
      subtitle:
          'UK-registered brand specializing in student productivity planners, habit trackers, and project organization tools.',
      shippingNote: 'Check regional shipping availability on the official store.',
      url:  AffiliateLinks.cleverFox,
      icon: Icons.track_changes_rounded,
    ),
  ];

  static const List<ReferenceItem> references = [
    ReferenceItem(
      author: 'Robert T. Kiyosaki',
      work:
          "Why 'A' Students Work for 'C' Students, and 'B' Students Work for the Government",
    ),
    ReferenceItem(
      author: 'Thomas J. Stanley & William D. Danko',
      work: 'The Millionaire Next Door (Academic & Entrepreneurial Statistics)',
    ),
    ReferenceItem(
      author: 'Daniel Goleman',
      work: 'Emotional Intelligence: Why It Can Matter More Than IQ',
    ),
    ReferenceItem(
      author: 'World Economic Forum (WEF)',
      work: 'The Future of Jobs Report (Global Labor Market & AI Competencies)',
    ),
    ReferenceItem(
      author: 'Stephen R. Covey',
      work: 'The 7 Habits of Highly Effective People (Proactivity & Prioritization)',
    ),
    ReferenceItem(
      author: 'Gallup',
      work: 'CliftonStrengths & Student Career Readiness Research',
    ),
  ];

  Future<void> _launchExternalUrl(BuildContext context, String urlString) async {
    final Uri uri = Uri.parse(urlString);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open link: $urlString')),
        );
      }
    }
  }

  void _openStoreWindow(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: Colors.white,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900, maxHeight: 720),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF0F2942), Color(0xFF1E6B7B)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.storefront_rounded, color: Colors.white, size: 24),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'RECOMMENDED STUDY RESOURCES',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.2,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'CareerMap Study Tools & Productivity Store',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFFD4AF37).withValues(alpha: 0.6),
                            ),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Student Guidance & Ethical Standards',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.5,
                                  color: Color(0xFF0F2942),
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'CareerMap independently recommends helpful study planning stores and tools to support students in their academic journey. Selected brands are vetted to uphold public decency, mutual respect, and non-discrimination across all religions and backgrounds. Purchases, payments, and delivery are handled directly on each official store.',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  height: 1.5,
                                  color: Color(0xFF334155),
                                ),
                              ),
                              const SizedBox(height: 8),
const Text(
  'Affiliate Disclosure: Some links to external stores or tools may generate a commission for CareerMap at no additional cost to you.',
  style: TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w600,
    color: Color(0xFF0F2942),
  ),
),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        ...storeItems.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: const Color(0xFFE2E8F0)),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF0F2942).withValues(alpha: 0.08),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      item.icon,
                                      color: const Color(0xFF0F2942),
                                      size: 22,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.badge,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF1E6B7B),
                                            letterSpacing: 0.8,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item.title,
                                          style: const TextStyle(
                                            fontSize: 16.5,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF0F2942),
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          item.subtitle,
                                          style: const TextStyle(
                                            fontSize: 13.8,
                                            height: 1.45,
                                            color: Color(0xFF475569),
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          item.shippingNote,
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF1E6B7B),
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        FilledButton.icon(
                                          style: FilledButton.styleFrom(
                                            backgroundColor: const Color(0xFF0F2942),
                                            foregroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                          ),
                                          onPressed: () =>
                                              _launchExternalUrl(context, item.url),
                                          icon: const Icon(
                                            Icons.open_in_new_rounded,
                                            size: 16,
                                          ),
                                          label: const Text('Open Official Store'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
                    border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF0F2942),
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openArticleDialog(BuildContext context, ContentItem item) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: Colors.white,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780, maxHeight: 680),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                  decoration: BoxDecoration(
                    color: item.accentColor,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Row(
                    children: [
                      Icon(item.icon, color: Colors.white, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.tag,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(28),
                    child: SelectableText(
                      item.fullContent.trim(),
                      style: const TextStyle(
                        fontSize: 15.5,
                        height: 1.7,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
                    border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: item.accentColor,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openFooterInfoDialog(
    BuildContext context,
    String title,
    String body, {
    bool showEmailButton = false,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF0F2942),
          ),
        ),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: SelectableText(
            body,
            style: const TextStyle(fontSize: 15, height: 1.6, color: Color(0xFF334155)),
          ),
        ),
        actions: [
          if (showEmailButton)
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF0F2942),
                foregroundColor: Colors.white,
              ),
              onPressed: () =>
                  _launchExternalUrl(context, 'mailto:$contactEmail'),
              icon: const Icon(Icons.email_outlined, size: 18),
              label: const Text('Send Email'),
            ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isDesktop = screenWidth >= 900;
    final List<ContentItem> allContentItems = [
      ...leftColumnItems,
      ...rightColumnItems,
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2B1B68),
              Color(0xFF214A8A),
              Color(0xFF1B86B8),
              Color(0xFF32C5E9),
            ],
            stops: [0.0, 0.35, 0.72, 1.0],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1140),
                    child: Column(
                      children: [
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: isDesktop ? 740 : double.infinity,
                          ),
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: isDesktop ? 14 : 10,
                              vertical: isDesktop ? 10 : 8,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFAFBFD),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: const Color(0xFFD4AF37).withValues(alpha: 0.45),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.18),
                                  blurRadius: 20,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Image.network(
                              'career_map_title.png',
                              width: double.infinity,
                              fit: BoxFit.fitWidth,
                              errorBuilder: (context, error, stackTrace) {
                                return Text(
                                  'CAREER MAP',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: isDesktop ? 48 : 34,
                                    fontWeight: FontWeight.w900,
                                    color: const Color(0xFF0F2942),
                                    letterSpacing: 1.5,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Aligning Your Academic Abilities and Personal Passions with the Right Career Path',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: isDesktop ? 24 : 19,
                            fontWeight: FontWeight.w800,
                            height: 1.35,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 780),
                          child: const Text(
                            'Evidence-based articles, undergraduate and technical specialization guides, and verified self-discovery assessments for students.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15.5,
                              height: 1.55,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Divider(height: 1, color: Colors.white.withValues(alpha: 0.2)),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionHeading(
                          title: 'Articles & Academic Pathways',
                          subtitle:
                              'Explore core insights on student mindsets, skill development, university degrees, and applied technical tracks.',
                        ),
                        const SizedBox(height: 24),
                        if (isDesktop)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  children: leftColumnItems
                                      .map(
                                        (item) => Padding(
                                          padding: const EdgeInsets.only(bottom: 20),
                                          child: _buildContentCard(context, item),
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                child: Column(
                                  children: rightColumnItems
                                      .map(
                                        (item) => Padding(
                                          padding: const EdgeInsets.only(bottom: 20),
                                          child: _buildContentCard(context, item),
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                            ],
                          )
                        else
                          Column(
                            children: allContentItems
                                .map(
                                  (item) => Padding(
                                    padding: const EdgeInsets.only(bottom: 18),
                                    child: _buildContentCard(context, item),
                                  ),
                                )
                                .toList(),
                          ),
                        const SizedBox(height: 36),
                        _buildSectionHeading(
                          title: 'Personality & Career Assessments',
                          subtitle:
                              'Take scientifically backed assessments to understand your interests, work style, and natural strengths.',
                        ),
                        const SizedBox(height: 20),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            if (constraints.maxWidth >= 860) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: assessments
                                    .map(
                                      (test) => Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 8),
                                          child: _buildAssessmentCard(context, test),
                                        ),
                                      ),
                                    )
                                    .toList(),
                              );
                            }
                            return Column(
                              children: assessments
                                  .map(
                                    (test) => Padding(
                                      padding: const EdgeInsets.only(bottom: 16),
                                      child: _buildAssessmentCard(context, test),
                                    ),
                                  )
                                  .toList(),
                            );
                          },
                        ),
                        const SizedBox(height: 40),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF0F2942), Color(0xFF1E6B7B)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: const Color(0xFFD4AF37).withValues(alpha: 0.45),
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.18),
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 20,
                            runSpacing: 16,
                            children: [
                              ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 700),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.18),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: const Text(
                                        'RECOMMENDED STUDY RESOURCES',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.2,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    const Text(
                                      'CareerMap Study Tools & Productivity Store',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 21,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    const Text(
                                      'CareerMap independently recommends helpful study planning stores and tools to support students in their studies. Clicking any link directs you to the official store.',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14.5,
                                        height: 1.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              FilledButton.icon(
                                style: FilledButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: const Color(0xFF0F2942),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 22,
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: () => _openStoreWindow(context),
                                icon: const Icon(Icons.storefront_rounded, size: 20),
                                label: const Text(
                                  'Open Stores',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 14,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    Icons.menu_book_rounded,
                                    color: Color(0xFF0F2942),
                                    size: 22,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    'Research & Literature References',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF0F2942),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              ...references.map(
                                (ref) => Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        '• ',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF1E6B7B),
                                        ),
                                      ),
                                      Expanded(
                                        child: RichText(
                                          text: TextSpan(
                                            style: const TextStyle(
                                              fontSize: 14,
                                              height: 1.5,
                                              color: Color(0xFF334155),
                                            ),
                                            children: [
                                              TextSpan(
                                                text: '${ref.author}: ',
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: Color(0xFF0F2942),
                                                ),
                                              ),
                                              TextSpan(
                                                text: ref.work,
                                                style: const TextStyle(
                                                  fontStyle: FontStyle.italic,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                color: const Color(0xFF0F2942),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1140),
                    child: Column(
                      children: [
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 24,
                          runSpacing: 8,
                          children: [
                            TextButton(
                              onPressed: () => _openFooterInfoDialog(
                                context,
                                'About CareerMap',
                                'CareerMap is a licensed educational and career guidance platform dedicated to helping students align their academic strengths, personal passions, and practical skills with suitable university majors, technical tracks, and future career paths.',
                              ),
                              child: const Text(
                                'About Us',
                                style: TextStyle(color: Colors.white, fontSize: 14),
                              ),
                            ),
                            TextButton(
                              onPressed: () => _openFooterInfoDialog(
                                context,
                                'Contact Us',
                                'Have questions, suggestions, or store partnership inquiries?\n\nReach out to CareerMap at:\n$contactEmail',
                                showEmailButton: true,
                              ),
                              child: const Text(
                                'Contact',
                                style: TextStyle(color: Colors.white, fontSize: 14),
                              ),
                            ),
                            TextButton(
                              onPressed: () => _openFooterInfoDialog(
                                context,
                                'Privacy Policy',
                                'CareerMap respects student privacy. We do not collect sensitive personal data or store assessment answers on our servers. External personality assessments and recommended stores are hosted on their respective official platforms.',
                              ),
                              child: const Text(
                                'Privacy Policy',
                                style: TextStyle(color: Colors.white, fontSize: 14),
                              ),
                            ),
                            TextButton(
                              onPressed: () => _openFooterInfoDialog(
                                context,
                                'Terms of Use',
                                'CareerMap provides educational articles, academic pathway guides, and links to third-party assessments and external study stores for informational purposes only. External links direct you to official third-party platforms operating under their own terms and privacy policies. Some store links may be affiliate recommendations at no extra cost to you.',
                              ),
                              child: const Text(
                                'Terms of Use',
                                style: TextStyle(color: Colors.white, fontSize: 14),
                              ),
                            ),
                            TextButton(
                              onPressed: () => _openFooterInfoDialog(
                                context,
                                'Affiliate Disclosure & Disclaimer',
                                'CareerMap provides career assessments, aptitude tests, and educational guides for general informational and self-discovery purposes only, and does not guarantee employment or academic admission outcomes. Some links to external stores, books, or educational platforms may be affiliate links, meaning CareerMap may earn a commission at no extra cost to you if you make a purchase or sign up.',
                              ),
                              child: const Text(
                                'Affiliate Disclosure',
                                style: TextStyle(color: Colors.white, fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        InkWell(
                          onTap: () =>
                              _launchExternalUrl(context, 'mailto:$contactEmail'),
                          borderRadius: BorderRadius.circular(8),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.email_outlined,
                                  color: Color(0xFFFDE68A),
                                  size: 17,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  contactEmail,
                                  style: TextStyle(
                                    color: Color(0xFFFDE68A),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
 const SizedBox(height: 6),
TextButton.icon(
  onPressed: () => _launchExternalUrl(context, 'https://www.instagram.com/careermapguide/'),
  icon: const Icon(Icons.camera_alt_outlined, color: Color(0xFFFDE68A), size: 17),
  label: const Text(
    'Instagram: @careermapguide',
    style: TextStyle(
      color: Color(0xFFFDE68A),
      fontSize: 14,
      fontWeight: FontWeight.w600,
    ),
  ),
),
                        const SizedBox(height: 10),
                        const Text(
                          'Licensed Commercial Activity: CareerMap',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                         '© 2026–2027 CareerMap. All rights reserved.',
                          style: TextStyle(color: Colors.white60, fontSize: 13),
                        ),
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

  Widget _buildSectionHeading({required String title, required String subtitle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 14.5,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  Widget _buildContentCard(BuildContext context, ContentItem item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _openArticleDialog(context, item),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: item.accentColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item.tag,
                        style: TextStyle(
                          color: item.accentColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Icon(item.icon, color: item.accentColor, size: 22),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    height: 1.35,
                    color: Color(0xFF0F2942),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  item.summary,
                  style: const TextStyle(
                    fontSize: 14.5,
                    height: 1.55,
                    color: Color(0xFF475569),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      'Read Full Guide',
                      style: TextStyle(
                        color: item.accentColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 16,
                      color: item.accentColor,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAssessmentCard(BuildContext context, AssessmentItem test) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E6B7B).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(test.icon, color: const Color(0xFF1E6B7B), size: 22),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  test.badge,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E6B7B),
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            test.title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F2942),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            test.subtitle,
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Color(0xFF475569),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF0F2942),
              side: const BorderSide(color: Color(0xFFCBD5E1)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () => _launchExternalUrl(context, test.url),
            icon: const Icon(Icons.open_in_new_rounded, size: 16),
            label: const Text('Start Assessment'),
          ),
        ],
      ),
    );
  }
}
