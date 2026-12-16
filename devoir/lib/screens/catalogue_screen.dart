import 'package:flutter/material.dart';

import '../models/telephone.dart';
import '../widgets/telephone_card.dart';
import 'about_screen.dart';
import 'telephone_detail_screen.dart';

class CatalogueScreen extends StatelessWidget {
  const CatalogueScreen({super.key});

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
        title: const Text('Nos téléphones'),
        actions: [
          IconButton(
            tooltip: 'À propos',
            onPressed: () => _ouvrirAPropos(context),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: telephones.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.68,
        ),
        itemBuilder: (context, index) {
          final telephone = telephones[index];
          return TelephoneCard(
            telephone: telephone,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      TelephoneDetailScreen(telephone: telephone),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
