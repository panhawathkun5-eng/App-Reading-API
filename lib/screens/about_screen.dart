import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Us')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.library_music, size: 80, color: Colors.green),
            const SizedBox(height: 24),
            Text('Spotify Reader Core API', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text(
              'This application was developed as a structured project assignment exploring navigation systems, provider-based state configuration models, dynamic themes, and interface generation parsing metrics matching actual production metadata structures.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, height: 1.4),
            ),
            const Divider(height: 48),
            const Text('Assignment Info', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 8),
            const Text('Topic: App Reading API (Dart/Flutter)\nMember: Kun Pagnawoith, Meng Sokheng'),
          ],
        ),
      ),
    );
  }
}