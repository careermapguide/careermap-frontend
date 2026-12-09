import 'package:flutter/material.dart';

void main() {
  runApp(const CareerMapApp());
}

class CareerMapApp extends StatelessWidget {
  const CareerMapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CareerMap',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F2942),
          primary: const Color(0xFF0F2942),
          secondary: const Color(0xFFC59B27),
        ),
        scaffoldBackgroundColor: const Color(0xFFFAFBFD),
        useMaterial3: true,
      ),
      home: const CareerMapHomePage(),
    );
  }
}

class CareerMapHomePage extends StatelessWidget {
  const CareerMapHomePage({super.key});

  static const Color pageBg = Color(0xFFFAFBFD);
  static const Color navyColor = Color(0xFF0F2942);
  static const Color goldColor = Color(0xFFC59B27);
  static const Color tealColor = Color(0xFF1B7A78);
  static const Color storeCardBg = Color(0xFFF3F6FA);
  static const Color testsCardBg = Color(0xFFF1F5F9);

  static const List> articles = [
    {
      'step': 'ARTICLE 01',
      'title': 'Discovering Your Academic Strengths',
      'summary':
          'How to evaluate your natural abilities, favorite subjects, and learning style before choosing a major.',
      'content':
          'Choosing the right university major starts with understanding your core academic strengths. Review your consistent performance across analytical, creative, and communication subjects, and match them with fields that reward those exact skills.',
    },
    {
      'step': 'ARTICLE 02',
      'title': 'Aligning Passion with Market Demand',
      'summary':
          'Balancing what you love doing with sustainable future career opportunities and emerging industries.',
      'content':
          'A successful career sits at the intersection of personal passion and real-world demand. Research growing sectors such as AI, sustainable engineering, digital health, and entrepreneurship to see where your interests fit best.',
    },
    {
      'step': 'ARTICLE 03',
      'title': 'Building Practical Skills Early',
      'summary':
          'Why workshops, volunteering, and small student projects set you apart before graduation.',
      'content':
          'Academic grades open doors, but practical experience builds confidence. Joining hands-on workshops, building a portfolio, and participating in student initiatives help you test career paths early.',
    },
    {
      'step': 'ARTICLE 04',
      'title': 'Planning Your University Roadmap',
      'summary':
          'A step-by-step guide to organizing your study plan, goals, and milestones from year one.',
      'content':
          'Divide your academic journey into clear yearly milestones: foundation and exploration in year one, skill specialization in year two, internships in year three, and career launch preparation in your final year.',
    },
  ];

  void _showArticleDialog(BuildContext context, Map<String, String> article) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: pageBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              article['step'] ?? '',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: goldColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              article['title'] ?? '',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: navyColor,
              ),
            ),
          ],
        ),
        content: Text(
          article['content'] ?? '',
          style: const TextStyle(fontSize: 15, height: 1.6, color: Color(0xFF1E293B)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(BuildContext context, String title, String body) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: pageBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          title,
          style: const TextStyle(color: navyColor, fontWeight: FontWeight.bold),
        ),
        content: Text(
          body,
          style: const TextStyle(fontSize: 15, height: 1.5, color: Color(0xFF1E293B)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. HEADER SECTION (Logo + Tagline)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
              decoration: BoxDecoration(
                color: pageBg,
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade200),
                ),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Image.asset(
                    'career_map_title.png',
                    fit: BoxFit.contain,
                    height: 170,
                    errorBuilder: (context, error, stackTrace) => const Column(
                      children: [
                        Text(
                          'CAREER MAP',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: navyColor,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'The conscious alignment of your academic abilities and personal passion, guiding you toward a successful career.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 15, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // 2. MAIN HUB SECTION (Articles on Left & Right, Store & Tests in Center)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 900;
                      if (isWide) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Column: Article 1 & Article 2
                            Expanded(
                              flex: 3,
                              child: Column(
                                children: [
                                  _buildArticleCard(context, articles[0], tealColor),
                                  const SizedBox(height: 24),
                                  _buildArticleCard(context, articles[1], navyColor),
                                ],
                              ),
                            ),
                            const SizedBox(width: 28),
                            // Center Column: Study Store & Personality Tests
                            Expanded(
                              flex: 4,
                              child: Column(
                                children: [
                                  _buildStoreHub(context),
                                  const SizedBox(height: 28),
                                  _buildPersonalityTestsSection(context),
                                ],
                              ),
                            ),
                            const SizedBox(width: 28),
                            // Right Column: Article 3 & Article 4
                            Expanded(
                              flex: 3,
                              child: Column(
                                children: [
                                  _buildArticleCard(context, articles[2], goldColor),
                                  const SizedBox(height: 24),
                                  _buildArticleCard(context, articles[3], tealColor),
                                ],
                              ),
                            ),
                          ],
                        );
                      } else {
                        // Mobile / Narrow Screen Layout
                        return Column(
                          children: [
                            _buildStoreHub(context),
                            const SizedBox(height: 24),
                            _buildPersonalityTestsSection(context),
                            const SizedBox(height: 24),
                            _buildArticleCard(context, articles[0], tealColor),
                            const SizedBox(height: 16),
                            _buildArticleCard(context, articles[1], navyColor),
                            const SizedBox(height: 16),
                            _buildArticleCard(context, articles[2], goldColor),
                            const SizedBox(height: 16),
                            _buildArticleCard(context, articles[3], tealColor),
                          ],
                        );
                      }
                    },
                  ),
                ),
              ),
            ),

            // 3. FOOTER SECTION
            Container(
              width: double.infinity,
              color: const Color(0xFF16324F),
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    children: [
                      Wrap(
                        spacing: 28,
                        runSpacing: 12,
                        alignment: WrapAlignment.center,
                        children: [
                          _footerButton(
                            context,
                            'About Us',
                            'CareerMap is an educational guidance platform dedicated to helping students align their academic strengths and personal passions with the right career path.',
                          ),
                          _footerButton(
                            context,
                            'Study Store',
                            'Our curated store provides essential study tools, planners, and academic resources for students.',
                          ),
                          _footerButton(
                            context,
                            'Contact Us',
                            'Have questions or suggestions? Reach out to the CareerMap team anytime through our official channels.',
                          ),
                          _footerButton(
                            context,
                            'Privacy Policy',
                            'We respect student privacy and ensure a safe, supportive, and educational environment for all visitors.',
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Divider(color: Colors.white.withValues(alpha: 0.2)),
                      const SizedBox(height: 12),
                      const Text(
                        '© 2026 CareerMap. All rights reserved.',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArticleCard(
    BuildContext context,
    Map<String, String> article,
    Color accentColor,
  ) {
    return InkWell(
      onTap: () => _showArticleDialog(context, article),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: pageBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                article['step'] ?? '',
                style: TextStyle(
                  color: accentColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 0.8,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              article['title'] ?? '',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: navyColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              article['summary'] ?? '',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF475569),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Text(
                  'Read Article',
                  style: TextStyle(
                    color: accentColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.arrow_forward_rounded, size: 16, color: accentColor),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoreHub(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: storeCardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: goldColor.withValues(alpha: 0.7), width: 1.8),
        boxShadow: [
          BoxShadow(
            color: navyColor.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: goldColor, width: 1.5),
            ),
            child: const Icon(
              Icons.storefront_rounded,
              size: 40,
              color: navyColor,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Study Tools Store',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: navyColor,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Explore curated planners, study essentials, and academic productivity tools designed to support your learning journey.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF475569),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => _showInfoDialog(
              context,
              'Study Tools Store',
              'Welcome to the CareerMap Study Tools Store! Soon you can browse study planners, stationery sets, and student productivity kits directly here.',
            ),
            icon: const Icon(Icons.shopping_bag_outlined),
            label: const Text(
              'Browse Study Tools',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: navyColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalityTestsSection(BuildContext context) {
    final tests = [
      {
        'title': 'Holland Code (RIASEC) Career Test',
        'subtitle': 'Match your personality type with ideal work environments',
      },
      {
        'title': 'MBTI Academic & Career Profile',
        'subtitle': 'Understand how you learn, decide, and collaborate',
      },
      {
        'title': 'Multiple Intelligences Assessment',
        'subtitle': 'Identify your strongest cognitive and creative abilities',
      },
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: testsCardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tealColor.withValues(alpha: 0.35), width: 1.5),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: tealColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'PERSONALITY & CAREER TESTS',
              style: TextStyle(
                color: tealColor,
                fontWeight: FontWeight.bold,
                fontSize: 12,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Discover Your Career Fit',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: navyColor,
            ),
          ),
          const SizedBox(height: 14),
          ...tests.map(
            (test) => Card(
              color: pageBg,
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: ListTile(
                leading: const Icon(Icons.psychology_alt_rounded, color: tealColor),
                title: Text(
                  test['title'] ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: navyColor,
                  ),
                ),
                subtitle: Text(
                  test['subtitle'] ?? '',
                  style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
                ),
                trailing: const Icon(Icons.open_in_new_rounded, size: 18, color: navyColor),
                onTap: () => _showInfoDialog(
                  context,
                  test['title'] ?? 'Personality Test',
                  'This link will guide students to the ${test['title']} to help evaluate their strengths and suitable academic paths.',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _footerButton(BuildContext context, String label, String description) {
    return TextButton(
      onPressed: () => _showInfoDialog(context, label, description),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
    );
  }
}
 
