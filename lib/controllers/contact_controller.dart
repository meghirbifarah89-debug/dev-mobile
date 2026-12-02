import '../models/contact.dart';

class ContactController {
  final List<Contact> _contacts = [
    const Contact(nom: 'Foulen Ben Foulen', telephone: '11 22 33 44'),
    const Contact(nom: 'Mouhamed Tounsi', telephone: '55 66 77 88'),
    const Contact(nom: 'Alia Trad', telephone: '44 33 22 11'),
  ];

  List<Contact> getContacts() => List.unmodifiable(_contacts);

  void ajouterContact(Contact contact) {
    _contacts.add(contact);
  }
}