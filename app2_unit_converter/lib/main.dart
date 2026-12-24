import 'package:flutter/material.dart';
import 'screens/converter_tab.dart';
import 'screens/cgpa_tab.dart';

void main() => runApp(const UtilityApp());

class UtilityApp extends StatelessWidget {
  const UtilityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Unit & CGPA Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Smart Calculator'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.swap_horiz), text: 'Unit Converter'),
                Tab(icon: Icon(Icons.school), text: 'CGPA'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [ConverterTab(), CgpaTab()],
          ),
        ),
      ),
    );
  }
}
