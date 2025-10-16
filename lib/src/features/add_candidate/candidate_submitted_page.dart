import 'package:flutter/material.dart';

class CandidateSubmittedPage extends StatelessWidget {
  const CandidateSubmittedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 72),
            const SizedBox(height: 16),
            Text(
              'Thanks! Your details were submitted successfully.',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'We\'ll review your information and get back to you if there\'s a match.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextButton.icon(
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, '/apply'),
              icon: const Icon(Icons.refresh),
              label: const Text('Submit another response'),
            ),
          ],
        ),
      ),
    );
  }
}
