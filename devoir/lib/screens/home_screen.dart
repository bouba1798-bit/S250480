import 'package:flutter/material.dart';

import 'about_screen.dart';
import 'catalogue_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
        title: const Text('Mobile Corner'),
        actions: [
          IconButton(
            tooltip: 'À propos',
            onPressed: () => _ouvrirAPropos(context),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: 230,
                height: 160,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 24),
              const Text(
                'Bienvenue chez Mobile Corner',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Découvrez notre sélection de téléphones.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 28),
              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CatalogueScreen(),
                    ),
                  );
                },
                child: const Text('Voir le catalogue'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
