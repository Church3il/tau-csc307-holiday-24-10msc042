import 'package:flutter/material.dart';
import 'screens/converter_tab.dart';
import 'screens/cgpa_tab.dart';

void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 2,
        child: HomeTabs(),
      ),
    ));

class HomeTabs extends StatelessWidget {
  const HomeTabs({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Unit & CGPA'),
        bottom: const TabBar(tabs: [Tab(text: 'Converter'), Tab(text: 'CGPA')]),
      ),
      body: const TabBarView(children: [ConverterTab(), CgpaTab()]),
    );
  }
}
