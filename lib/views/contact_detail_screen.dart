import 'package:flutter/material.dart';

import '../models/contact.dart';

class ContactDetailScreen extends StatelessWidget {
  static const String routeName = '/detail';

  const ContactDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;

    // Gestion d'erreur : aucun argument (ou mauvais type) reçu
    if (args is! Contact) {
      return Scaffold(
        appBar: AppBar(title: const Text('Erreur')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 64),
                const SizedBox(height: 16),
                const Text(
                  'Aucun contact reçu.',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Retour à la liste'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final Contact contact = args;

    return Scaffold(
      appBar: AppBar(title: Text(contact.nom)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Nom : ${contact.nom}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Téléphone : ${contact.telephone}'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.arrow_back),
        label: const Text('Retourner avec message'),
        onPressed: () {
          Navigator.pop(context, 'Contact ${contact.nom} consulté ✅');
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}