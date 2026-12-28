import 'package:flutter/material.dart';
import '../models/transaction.dart';
import 'add_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final items = <Transaction>[];
  String filter = 'All';

  double total(bool income) => items
      .where((t) => t.isIncome == income)
      .fold(0, (sum, t) => sum + t.amount);

  Future<void> openAdd() async {
    final t = await Navigator.push<Transaction>(
        context, MaterialPageRoute(builder: (_) => const AddScreen()));
    if (t != null) setState(() => items.add(t));
  }

  void remove(Transaction t) {
    final index = items.indexOf(t);
    setState(() => items.removeAt(index));
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(SnackBar(
      content: Text('${t.title} deleted'),
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () => setState(
            () => items.insert(index.clamp(0, items.length), t)),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final shown = items.where((t) =>
        filter == 'All' ||
        filter == (t.isIncome ? 'Income' : 'Expense') ||
        filter == t.category).toList();
    final income = total(true), expense = total(false);
    const filters = ['All', 'Income', 'Expense', 'Food', 'Transport', 'Data', 'Other'];

    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      floatingActionButton:
          FloatingActionButton(onPressed: openAdd, child: const Icon(Icons.add)),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Wrap(spacing: 16, children: [
            Text('Income: ₦${income.toStringAsFixed(2)}'),
            Text('Expenses: ₦${expense.toStringAsFixed(2)}'),
            Text('Balance: ₦${(income - expense).toStringAsFixed(2)}'),
          ]),
        ),
        DropdownButton<String>(
          value: filter,
          items: [for (final f in filters) DropdownMenuItem(value: f, child: Text(f))],
          onChanged: (v) => setState(() => filter = v!),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: shown.length,
            itemBuilder: (_, i) {
              final t = shown[i];
              return Dismissible(
                key: ObjectKey(t),
                background: Container(color: Colors.red),
                onDismissed: (_) => remove(t),
                child: ListTile(
                  title: Text(t.title),
                  subtitle: Text('${t.category} • ${t.date.day}/${t.date.month}/${t.date.year}'),
                  trailing: Text('${t.isIncome ? '+' : '-'}₦${t.amount.toStringAsFixed(2)}'),
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
}
