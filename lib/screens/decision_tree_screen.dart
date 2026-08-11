import 'package:flutter/material.dart';

class DecisionTreeScreen extends StatefulWidget {
  const DecisionTreeScreen({super.key});

  @override
  State<DecisionTreeScreen> createState() => _DecisionTreeScreenState();
}

class _DecisionTreeScreenState extends State<DecisionTreeScreen> {
  int _currentStep = 0;
  final List<Map<String, dynamic>> _treeSteps = [
    {
      'title': 'Step 1',
      'description': 'What is your query about?',
      'options': ['Option A', 'Option B', 'Option C'],
    },
    {
      'title': 'Step 2',
      'description': 'Select your preference',
      'options': ['Choice 1', 'Choice 2', 'Choice 3'],
    },
    {
      'title': 'Complete',
      'description': 'Decision tree completed successfully!',
      'options': [],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Decision Tree'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _treeSteps[_currentStep]['title'],
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _treeSteps[_currentStep]['description'],
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 24),
            if (_treeSteps[_currentStep]['options'].isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: _treeSteps[_currentStep]['options'].length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: ElevatedButton(
                        onPressed: () {
                          if (_currentStep < _treeSteps.length - 1) {
                            setState(() {
                              _currentStep++;
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          alignment: Alignment.centerLeft,
                        ),
                        child: Text(_treeSteps[_currentStep]['options'][index]),
                      ),
                    );
                  },
                ),
              )
            else
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        size: 64,
                        color: Colors.green,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('Back to Dashboard'),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
