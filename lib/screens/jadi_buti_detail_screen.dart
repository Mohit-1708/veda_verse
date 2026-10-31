import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/ayur_ui.dart';

class JadiButiDetailScreen extends StatelessWidget {
  final String name;
  final String image;
  final String description;

  const JadiButiDetailScreen({
    super.key,
    required this.name,
    required this.image,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.sand, width: 2),
              ),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 250,
              ),
            ),
            const SizedBox(height: 22),
            SectionHeader(
              title: name,
              subtitle: "Ayurvedic herb · Jadi Buti",
              icon: Icons.local_florist,
            ),
            const SizedBox(height: 14),
            AyurCard(
              child: Text(
                description,
                style: const TextStyle(fontSize: 16, height: 1.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
