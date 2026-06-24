import 'package:flutter/material.dart';
import 'lab9_1.dart';
import 'lab9_2.dart';
import 'lab9_3.dart';

void main() {
  runApp(Lab9App());
}

class Lab9App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 9 Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: MainNavigationScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  @override
  _MainNavigationScreenState createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    Lab91Screen(),
    Lab92Screen(),
    Lab93Screen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'Lab 9.1',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.save),
            label: 'Lab 9.2',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storage),
            label: 'Lab 9.3',
          ),
        ],
      ),
    );
  }
}
