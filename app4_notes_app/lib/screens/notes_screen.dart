import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';
import 'edit_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});
  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<Note> notes = [];
  String query = '';
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('notes');
    if (!mounted) return;
    setState(() {
      if (raw != null) {
        notes = (jsonDecode(raw) as List).map((e) => Note.fromJson(e)).toList();
      }
      loading = false;
    });
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('notes', jsonEncode(notes.map((n) => n.toJson()).toList()));
  }

  void change(VoidCallback update) {
    setState(update);
    save();
  }

  Future<void> edit([Note? note]) async {
    final result = await Navigator.push<Note>(
        context, MaterialPageRoute(builder: (_) => EditScreen(note: note)));
    if (result == null) return;
    change(() {
      if (note == null) {
        notes.add(result);
      } else {
        notes[notes.indexOf(note)] = result;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = query.toLowerCase();
    final shown = notes.where((n) =>
        n.title.toLowerCase().contains(q) || n.body.toLowerCase().contains(q)).toList()
      ..sort((a, b) => a.pinned == b.pinned
          ? b.time.compareTo(a.time)
          : (a.pinned ? -1 : 1));

    return Scaffold(
      appBar: AppBar(title: const Text('Notes')),
      floatingActionButton: loading
          ? null
          : FloatingActionButton(onPressed: () => edit(), child: const Icon(Icons.add)),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  decoration: const InputDecoration(
                      labelText: 'Search', prefixIcon: Icon(Icons.search)),
                  onChanged: (v) => setState(() => query = v),
                ),
              ),
              Expanded(
                child: ListView(children: [
                  for (final n in shown)
                    ListTile(
                      key: ObjectKey(n),
                      onTap: () => edit(n),
                      leading: Checkbox(
                          value: n.done, onChanged: (v) => change(() => n.done = v!)),
                      title: Text(n.title),
                      subtitle: Text('${n.body}\n${n.time.toString().substring(0, 16)}',
                          maxLines: 3, overflow: TextOverflow.ellipsis),
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(
                          icon: Icon(n.pinned ? Icons.push_pin : Icons.push_pin_outlined),
                          onPressed: () => change(() => n.pinned = !n.pinned),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => change(() => notes.remove(n)),
                        ),
                      ]),
                    ),
                ]),
              ),
            ]),
    );
  }
}
