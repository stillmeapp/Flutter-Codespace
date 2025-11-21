import 'package:flutter/material.dart';

import '../../home/presentation/home_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const routeName = '/onboarding';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome to STILLME'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Build two powerful habits',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            Text(
              'Stay on track with sobriety and smoke-free days. This quick onboarding will set your goals.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Save onboarding completion state and navigate accordingly.
                  Navigator.pushReplacementNamed(context, HomeScreen.routeName);
                },
                child: const Text('Get started'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
