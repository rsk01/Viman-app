import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'decision_tree_screen.dart';
import 'login_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String selectedStage = 'Ground school';

  final List<String> stages = [
    'Thinking to become a pilot',
    'Ground school',
    'Flight school',
    'Ready to taxi',
    'CPL',
    'Ready to take off',
  ];

  final List<Map<String, String>> roadmapSteps = [
    {'title': '1. 12th Board Exams', 'desc': 'Complete with Physics and Mathematics (or NIOS option)'},
    {'title': '2. Medical Clearances', 'desc': 'Class 2 and Class 1 DGCA Medical certifications'},
    {'title': '3. eGCA & Computer Number', 'desc': 'Administrative setup on official DGCA portals'},
    {'title': '4. Ground School Exams', 'desc': 'Clear 5 core theoretical papers (70% pass mark)'},
    {'title': '5. WPC RTR(A) License', 'desc': 'Aeronautical radio communication certification'},
    {'title': '6. Flight Training', 'desc': '200 hours flight time at approved FTO'},
    {'title': '7. CPL License Conversion', 'desc': 'Skill tests and official DGCA license issuance'},
    {'title': '8. Type Rating', 'desc': 'A320 or B737 jetliner simulator endorsement'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VIMAN Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0F172A),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              try {
                await FirebaseAuth.instance.signOut();
              } catch (_) {}
              if (mounted) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              }
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: const Color(0xFF1E293B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: Color(0xFFD97706), width: 1.5),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.alt_route, size: 40, color: Color(0xFFD97706)),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Cadet vs Traditional Path', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('Compare budgets, timelines, and airline seats', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(minimumSize: const Size(80, 36)),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const DecisionTreeScreen()),
                        );
                      },
                      child: const Text('Explore'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            const Text('Which stage are you in?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: stages.length,
                itemBuilder: (context, index) {
                  final stage = stages[index];
                  final isSelected = stage == selectedStage;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(stage),
                      selected: isSelected,
                      selectedColor: const Color(0xFFD97706),
                      onSelected: (bool selected) {
                        setState(() => selectedStage = stage);
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            const Text('Steps to Become an Airline Pilot', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: roadmapSteps.length,
              itemBuilder: (context, index) {
                final item = roadmapSteps[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFD97706),
                      foregroundColor: Colors.black,
                      child: Text('${index + 1}'),
                    ),
                    title: Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(item['desc']!),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}