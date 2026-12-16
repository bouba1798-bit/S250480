import 'package:flutter/material.dart';

import '../models/telephone.dart';
import 'about_screen.dart';

class TelephoneDetailScreen extends StatelessWidget {
  const TelephoneDetailScreen({super.key, required this.telephone});

  final Telephone telephone;

  void _ouvrirAPropos(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AboutScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(telephone.nom),
        actions: [
          IconButton(
            tooltip: 'À propos',
            onPressed: () => _ouvrirAPropos(context),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                telephone.image,
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 22),
            Text(
              telephone.nom,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              telephone.marque,
              style: const TextStyle(fontSize: 18, color: Colors.black54),
            ),
            const SizedBox(height: 14),
            Text(
              '${telephone.prix} FCFA',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Mémoire : ${telephone.memoire}',
              style: const TextStyle(fontSize: 17),
            ),
            const SizedBox(height: 18),
            const Text(
              'Description',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              telephone.description,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
