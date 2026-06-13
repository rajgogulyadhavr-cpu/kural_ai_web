import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kural AI Dashboard')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              _buildFeatureCard(
                context, 
                title: 'Lessons', 
                icon: Icons.book, 
                route: '/lessons',
                description: 'Learn Uyir and Mei letters',
              ),
              const SizedBox(height: 16),
              _buildFeatureCard(
                context, 
                title: 'Tamilarasi AI Tutor', 
                icon: Icons.face, 
                route: '/tutor',
                description: 'Chat and practice pronunciation',
              ),
              const SizedBox(height: 16),
              _buildFeatureCard(
                context, 
                title: 'Quizzes', 
                icon: Icons.quiz, 
                route: '/quiz',
                description: 'Test your knowledge',
              ),
              const SizedBox(height: 16),
              _buildFeatureCard(
                context, 
                title: 'Profile', 
                icon: Icons.person, 
                route: '/profile',
                description: 'View your progress and XP',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(BuildContext context, {required String title, required IconData icon, required String route, required String description}) {
    return Card(
      elevation: 4,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icon, size: 40, color: Theme.of(context).colorScheme.primary),
        title: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => context.push(route),
      ),
    );
  }
}
