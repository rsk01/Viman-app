import 'package:flutter/material.dart';

class DecisionTreeScreen extends StatelessWidget {
  const DecisionTreeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pathfinder Decision Tree'),
        backgroundColor: const Color(0xFF0F172A),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: _buildOptionCard(
                context,
                title: 'Cadet Pilot Program',
                budget: '₹1 Cr+ Budget / Loan',
                benefits: [
                  'Direct airline seat reserved',
                  'Streamlined integrated package',
                  'Easier bank financing approval',
                ],
                tagColor: Colors.amber,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _buildOptionCard(
                context,
                title: 'Traditional Pathway',
                budget: 'Budget under ₹70-80 Lakhs',
                benefits: [
                  'Flexible pay-as-you-go stages',
                  'Freedom to fly anywhere globally',
                  'Complete pacing control',
                ],
                tagColor: Colors.blueAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard(
    BuildContext context, {
    required String title,
    required String budget,
    required List<String> benefits,
    required Color tagColor,
  }) {
    return Card(
      color: const Color(0xFF1E293B),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: tagColor, borderRadius: BorderRadius.circular(8)),
              child: Text(budget, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(height: 20),
            ...benefits.map((b) => Padding(
                  padding: const EdgeInsets.only(bottom: 6.0),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle_outline, size: 18, color: Colors.green),
                      const SizedBox(width: 8),
                      Expanded(child: Text(b)),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}