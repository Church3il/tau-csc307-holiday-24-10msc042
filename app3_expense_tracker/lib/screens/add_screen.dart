import 'package:flutter/material.dart';
import '../models/transaction.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});
  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final formKey = GlobalKey<FormState>();
  final title = TextEditingController();
  final amount = TextEditingController();
  String category = 'Food';
  bool isIncome = false;
  DateTime date = DateTime.now();

  Future<void> pickDate() async {
    final picked = await showDatePicker(
        context: context, initialDate: date,
        firstDate: DateTime(2020), lastDate: DateTime(2030));
    if (picked != null) setState(() => date = picked);
  }

  void save() {
    if (!formKey.currentState!.validate()) return;
    Navigator.pop(context, Transaction(
        title: title.text.trim(), amount: double.parse(amount.text.trim()),
        category: category, isIncome: isIncome, date: date));
  }

  @override
  void dispose() {
    title.dispose();
    amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Transaction')),
      body: Form(
        key: formKey,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          TextFormField(
            controller: title,
            decoration: const InputDecoration(labelText: 'Title'),
            validator: (v) => v!.trim().isEmpty ? 'Required' : null,
          ),
          TextFormField(
            controller: amount,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Amount'),
            validator: (v) {
              final n = double.tryParse(v!.trim());
              return n == null || !n.isFinite || n <= 0 ? 'Enter a positive number' : null;
            },
          ),
          SwitchListTile(
              title: const Text('This is income'), value: isIncome,
              onChanged: (v) => setState(() => isIncome = v)),
          DropdownButton<String>(
            value: category,
            isExpanded: true,
            items: [for (final c in ['Food', 'Transport', 'Data', 'Other'])
              DropdownMenuItem(value: c, child: Text(c))],
            onChanged: (v) => setState(() => category = v!),
          ),
          TextButton(onPressed: pickDate,
              child: Text('Date: ${date.day}/${date.month}/${date.year}')),
          ElevatedButton(onPressed: save, child: const Text('Save')),
        ]),
      ),
    );
  }
}
