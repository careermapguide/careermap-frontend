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
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E3A8A)),
        useMaterial3: true,
      ),
      home: const CareerMapHomePage(),
    );
  }
}

class CareerMapHomePage extends StatefulWidget {
  const CareerMapHomePage({super.key});

  @override
  State<CareerMapHomePage> createState() => _CareerMapHomePageState();
}

class _CareerMapHomePageState extends State<CareerMapHomePage> {
  String query = '';
  String selectedGroup = 'ALL';

  static const List> tracks = [
    {
      'title': 'Software Engineering & AI',
      'group': 'UNI',
      'desc': 'University pathway for building intelligent software systems.',
    },
    {
      'title': 'Project Management & Entrepreneurship',
      'group': 'WORKSHOP',
      'desc': 'Practical workshop for planning and launching ventures.',
    },
    {
      'title': 'UX/UI & Product Design',
      'group': 'UNI',
      'desc': 'Design pathway combining usability and visual problem-solving.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final q = query.trim().toLowerCase();
    final filtered = tracks.where((item) {
      final matchGroup =
          selectedGroup == 'ALL' || (item['group'] ?? '') == selectedGroup;
      final matchQuery = q.isEmpty ||
          (item['title'] ?? '').toLowerCase().contains(q) ||
          (item['desc'] ?? '').toLowerCase().contains(q);
      return matchGroup && matchQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('CareerMap')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(
              'career_map_title.png',
              fit: BoxFit.contain,
              height: 180,
              errorBuilder: (context, error, stackTrace) => const Text(
                'CareerMap',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                hintText: 'Search career tracks...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (val) => setState(() => query = val),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('All'),
                  selected: selectedGroup == 'ALL',
                  onSelected: (_) => setState(() => selectedGroup = 'ALL'),
                ),
                ChoiceChip(
                  label: const Text('University'),
                  selected: selectedGroup == 'UNI',
                  onSelected: (_) => setState(() => selectedGroup = 'UNI'),
                ),
                ChoiceChip(
                  label: const Text('Workshops'),
                  selected: selectedGroup == 'WORKSHOP',
                  onSelected: (_) => setState(() => selectedGroup = 'WORKSHOP'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text('No matching career tracks found.'))
                  : ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final track = filtered[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            title: Text(track['title'] ?? ''),
                            subtitle: Text(track['desc'] ?? ''),
                            trailing: Chip(label: Text(track['group'] ?? '')),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
 
