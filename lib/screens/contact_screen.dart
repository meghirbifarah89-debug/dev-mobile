import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const ListTile(
              leading: Icon(Icons.email),
              title: Text('mariem.daly@exemple.com'),
            ),
            const ListTile(
              leading: Icon(Icons.phone),
              title: Text('+216 28 688 259'),
            ),
            const ListTile(
              leading: Icon(Icons.code),
              title: Text('github.com/ton-pseudo'),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Retour'),
            ),
          ],
        ),
      ),
    );
  }
}