import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const routeName = '/home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('STILLME'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Daily habits',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.no_drinks, color: Colors.teal),
                title: const Text('Sobriety'),
                subtitle: const Text('Track alcohol-free days'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Navigate to sobriety tracking flow when available.
                },
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.smoke_free, color: Colors.deepOrange),
                title: const Text('No Smoking'),
                subtitle: const Text('Track smoke-free days'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Navigate to no-smoking tracking flow when available.
                },
              ),
            ),
            const Spacer(),
            Wrap(
              spacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/history'),
                  icon: const Icon(Icons.history),
                  label: const Text('History'),
                ),
                OutlinedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/settings'),
                  icon: const Icon(Icons.settings),
                  label: const Text('Settings'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
