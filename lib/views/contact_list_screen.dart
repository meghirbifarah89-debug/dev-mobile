import 'package:flutter/material.dart';

import '../controllers/contact_controller.dart';
import '../models/contact.dart';
import 'add_contact_screen.dart';
import 'contact_detail_screen.dart';

class ContactListScreen extends StatefulWidget {
  static const String routeName = '/';

  const ContactListScreen({super.key});

  @override
  State<ContactListScreen> createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  final ContactController _controller = ContactController();

  void _afficherMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Ouvre la page détail et attend le résultat du pop
  Future<void> _ouvrirDetail(Contact contact) async {
    final resultat = await Navigator.pushNamed(
      context,
      ContactDetailScreen.routeName,
      arguments: contact,
    );

    if (!mounted) return;

    if (resultat != null) {
      _afficherMessage(resultat.toString());
    }
  }

  // Ouvre l'écran d'ajout et récupère le nouveau contact
  Future<void> _ajouterContact() async {
    final nouveau = await Navigator.pushNamed(
      context,
      AddContactScreen.routeName,
    );

    if (!mounted) return;

    if (nouveau is Contact) {
      setState(() {
        _controller.ajouterContact(nouveau);
      });
      _afficherMessage('Contact ${nouveau.nom} ajouté ✅');
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Contact> contacts = _controller.getContacts();

    return Scaffold(
      appBar: AppBar(title: const Text('Liste des contacts')),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            title: Text(contact.nom),
            subtitle: Text(contact.telephone),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _ouvrirDetail(contact),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _ajouterContact,
        child: const Icon(Icons.add),
      ),
    );
  }
}