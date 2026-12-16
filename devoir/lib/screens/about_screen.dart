import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          ListTile(
            leading: Icon(Icons.location_on_outlined),
            title: Text('Adresse'),
            subtitle: Text('12 rue du Commerce, Dakar'),
          ),

          ListTile(
            leading: Icon(Icons.access_time),
            title: Text('Horaires'),
            subtitle: Text('Du lundi au samedi, de 9 h à 19 h'),
          ),
          ListTile(
            leading: Icon(Icons.phone_outlined),
            title: Text('Téléphone'),
            subtitle: Text('+221 77 123 45 67'),
          ),
        ],
      ),
    );
  }
}
