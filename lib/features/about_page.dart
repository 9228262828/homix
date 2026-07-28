import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About', style: TextStyle(fontWeight: FontWeight.w900)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  Container(
                    width: 92,
                    height: 92,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(26),
                    ),
                    child: Icon(
                      Icons.home_work_outlined,
                      size: 48,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Homix',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 4),
                  const Text('Everything you own. Organized.'),
                  const SizedBox(height: 12),
                  const Text('Version 1.0.0'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.apps_rounded),
                  title: Text('Package'),
                  subtitle: Text('com.homix.inventory'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.offline_bolt_outlined),
                  title: Text('Offline first'),
                  subtitle: Text('No account or server is required.'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.email_outlined),
                  title: Text('Support'),
                  subtitle: Text('asgharjam321@gmail.com'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
