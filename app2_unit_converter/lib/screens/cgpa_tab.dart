import 'package:flutter/material.dart';
import '../gpa.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});
  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

// keep-alive stops the course list resetting when you switch tabs
class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final units = TextEditingController();
  final courses = <Course>[];
  String grade = 'A';

  @override
  bool get wantKeepAlive => true;

  void addCourse() {
    if (!formKey.currentState!.validate()) return;
    setState(() => courses.add(
        Course(name.text.trim(), int.parse(units.text.trim()), grade)));
    name.clear();
    units.clear();
  }

  @override
  void dispose() {
    name.dispose();
    units.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Form(
          key: formKey,
          child: Column(children: [
            TextFormField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Course code'),
              validator: (v) => v!.trim().isEmpty ? 'Required' : null,
            ),
            TextFormField(
              controller: units,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Credit units'),
              validator: (v) {
                final n = int.tryParse(v!.trim());
                return n == null || n <= 0 || n > 12 ? 'Enter 1 to 12' : null;
              },
            ),
          ]),
        ),
        DropdownButton<String>(
          value: grade,
          items: [for (final g in gradePoints.keys) DropdownMenuItem(value: g, child: Text(g))],
          onChanged: (v) => setState(() => grade = v!),
        ),
        ElevatedButton(onPressed: addCourse, child: const Text('Add course')),
        Text('GPA: ${calculateGpa(courses).toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 24)),
        for (final c in courses)
          ListTile(
            title: Text(c.name),
            subtitle: Text('${c.units} units, grade ${c.grade}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => setState(() => courses.remove(c)),
            ),
          ),
      ],
    );
  }
}
