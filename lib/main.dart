import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// =======================================================
/// LAB 4 - FLUTTER UI FUNDAMENTALS
/// Includes:
/// 1. Core Widgets Demo
/// 2. Input Widgets Demo
/// 3. Layout Basics Demo
/// 4. Scaffold + Theme Demo
/// 5. Common UI Fixes Demo
/// =======================================================
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      /// Exercise 4 ThemeData
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
      ),

      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,

      home: HomeScreen(
        isDarkMode: isDarkMode,
        onToggleTheme: toggleTheme,
      ),
    );
  }
}

/// =======================================================
/// HOME SCREEN
/// =======================================================
class HomeScreen extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter UI Fundamentals Lab"),
      ),

      /// Exercise 4 Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Floating Action Button Clicked"),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            SwitchListTile(
              title: const Text("Dark Mode"),
              value: isDarkMode,
              onChanged: (value) {
                onToggleTheme();
              },
            ),

            const Divider(),

            ElevatedButton(
              child: const Text("Exercise 1 - Core Widgets"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CoreWidgetsDemo(),
                  ),
                );
              },
            ),

            ElevatedButton(
              child: const Text("Exercise 2 - Input Widgets"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const InputControlsDemo(),
                  ),
                );
              },
            ),

            ElevatedButton(
              child: const Text("Exercise 3 - Layout Basics"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LayoutDemo(),
                  ),
                );
              },
            ),

            ElevatedButton(
              child: const Text("Exercise 5 - UI Error Fixes"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FixErrorsDemo(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================================================
/// EXERCISE 1
/// Core Widgets
/// =======================================================
class CoreWidgetsDemo extends StatelessWidget {
  const CoreWidgetsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercise 1"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Headline Text
            const Text(
              "Flutter Core Widgets Demo",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            /// Icon
            const Icon(
              Icons.favorite,
              size: 60,
              color: Colors.red,
            ),

            const SizedBox(height: 20),

            /// Network Image
            Image.network(
              "https://picsum.photos/300",
              height: 200,
            ),

            const SizedBox(height: 20),

            /// Card + ListTile
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.person),
                title: const Text("John Doe"),
                subtitle: const Text("Flutter Developer"),
                trailing: const Icon(Icons.arrow_forward_ios),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================================================
/// EXERCISE 2
/// Input Widgets
/// Slider, Switch, RadioListTile, DatePicker
/// =======================================================
class InputControlsDemo extends StatefulWidget {
  const InputControlsDemo({super.key});

  @override
  State<InputControlsDemo> createState() => _InputControlsDemoState();
}

class _InputControlsDemoState extends State<InputControlsDemo> {
  double sliderValue = 50;
  bool switchValue = false;
  String gender = "Male";

  DateTime? selectedDate;

  Future<void> pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercise 2"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              "Slider",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            Slider(
              value: sliderValue,
              min: 0,
              max: 100,
              divisions: 100,
              label: sliderValue.toStringAsFixed(0),
              onChanged: (value) {
                setState(() {
                  sliderValue = value;
                });
              },
            ),

            Text("Value: ${sliderValue.toStringAsFixed(0)}"),

            const Divider(),

            const Text(
              "Switch",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            Switch(
              value: switchValue,
              onChanged: (value) {
                setState(() {
                  switchValue = value;
                });
              },
            ),

            Text("Status: $switchValue"),

            const Divider(),

            const Text(
              "RadioListTile",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            RadioListTile(
              title: const Text("Male"),
              value: "Male",
              groupValue: gender,
              onChanged: (value) {
                setState(() {
                  gender = value!;
                });
              },
            ),

            RadioListTile(
              title: const Text("Female"),
              value: "Female",
              groupValue: gender,
              onChanged: (value) {
                setState(() {
                  gender = value!;
                });
              },
            ),

            Text("Selected: $gender"),

            const Divider(),

            ElevatedButton(
              onPressed: pickDate,
              child: const Text("Choose Date"),
            ),

            const SizedBox(height: 10),

            Text(
              selectedDate == null
                  ? "No date selected"
                  : "Selected Date: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================================================
/// EXERCISE 3
/// Layout Basics
/// Column, Row, Padding, ListView
/// =======================================================
class LayoutDemo extends StatelessWidget {
  const LayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final movies = [
      "Avengers",
      "Batman",
      "Spider-Man",
      "Iron Man",
      "Doctor Strange",
      "Superman",
      "Frozen",
      "Avatar",
      "Titanic",
      "Inception"
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercise 3"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Featured Movies",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Icon(Icons.movie, size: 40),
                Icon(Icons.star, size: 40),
                Icon(Icons.favorite, size: 40),
              ],
            ),

            const SizedBox(height: 16),

            const Text(
              "Movie List",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            /// Expanded fixes ListView inside Column
            Expanded(
              child: ListView.builder(
                itemCount: movies.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.movie),
                      title: Text(movies[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================================================
/// EXERCISE 5
/// Common UI Fixes
/// =======================================================
class FixErrorsDemo extends StatefulWidget {
  const FixErrorsDemo({super.key});

  @override
  State<FixErrorsDemo> createState() => _FixErrorsDemoState();
}

class _FixErrorsDemoState extends State<FixErrorsDemo> {
  int counter = 0;

  DateTime? selectedDate;

  Future<void> selectDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  void incrementCounter() {
    /// FIX #3
    /// State update using setState()
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercise 5"),
      ),

      /// FIX #2
      /// Avoid overflow using SingleChildScrollView
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            const Text(
              "Common UI Fixes",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Counter Value: $counter",
              style: const TextStyle(fontSize: 20),
            ),

            ElevatedButton(
              onPressed: incrementCounter,
              child: const Text("Increase Counter"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: selectDate,
              child: const Text("Select Date"),
            ),

            const SizedBox(height: 10),

            Text(
              selectedDate == null
                  ? "No Date Selected"
                  : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
            ),

            const SizedBox(height: 20),

            const Text(
              "Fixes Implemented:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "1. ListView inside Column fixed using Expanded.\n"
                  "2. Overflow fixed using SingleChildScrollView.\n"
                  "3. UI update fixed using setState().\n"
                  "4. DatePicker called from valid BuildContext.",
            ),
          ],
        ),
      ),
    );
  }
}