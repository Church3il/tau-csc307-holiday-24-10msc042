import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.isDark, required this.onThemeChanged});
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  Widget contact(IconData icon, String text) =>
      Card(child: ListTile(leading: Icon(icon), title: Text(text)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student ID'),
        actions: [Switch(value: isDark, onChanged: onThemeChanged)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              children: [
                const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48)),
                const SizedBox(height: 12),
                const Text('Olusunmade Churchill Daniel', style: TextStyle(fontSize: 22)),
                const Text('Matric No: 24/10MSC042'),
                const Text('Computer Science, 300 Level'),
                const SizedBox(height: 12),
                const Text('I am a Junior Developer.', textAlign: TextAlign.center),
                const SizedBox(height: 16),
                contact(Icons.email, 'churchillolusunmade@gmail.com'),
                contact(Icons.phone, '080 7942 6837'),
                contact(Icons.code, 'github.com/Church3il'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
