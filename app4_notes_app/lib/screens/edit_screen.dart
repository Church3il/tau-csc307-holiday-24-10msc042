import 'package:flutter/material.dart';
import '../models/note.dart';

class EditScreen extends StatefulWidget {
  const EditScreen({super.key, this.note});
  final Note? note;
  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late final title = TextEditingController(text: widget.note?.title);
  late final body = TextEditingController(text: widget.note?.body);

  void submit() {
    if (title.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Title is required')));
      return;
    }
    Navigator.pop(context, Note(
        title: title.text.trim(), body: body.text.trim(), time: DateTime.now(),
        done: widget.note?.done ?? false, pinned: widget.note?.pinned ?? false));
  }

  @override
  void dispose() {
    title.dispose();
    body.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.note == null ? 'New note' : 'Edit note')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        TextField(controller: title, decoration: const InputDecoration(labelText: 'Title')),
        TextField(controller: body, maxLines: 8,
            decoration: const InputDecoration(labelText: 'Body')),
        const SizedBox(height: 16),
        ElevatedButton(onPressed: submit, child: const Text('Save')),
      ]),
    );
  }
}
