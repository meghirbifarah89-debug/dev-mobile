import 'package:flutter/material.dart';

import 'views/add_contact_screen.dart';
import 'views/contact_detail_screen.dart';
import 'views/contact_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contacts MVC',
      debugShowCheckedModeBanner: false,
      initialRoute: ContactListScreen.routeName,
      routes: {
        ContactListScreen.routeName: (context) => const ContactListScreen(),
        ContactDetailScreen.routeName: (context) => const ContactDetailScreen(),
        AddContactScreen.routeName: (context) => const AddContactScreen(),
      },
    );
  }
}