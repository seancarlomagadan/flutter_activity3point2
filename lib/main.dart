import 'package:flutter/material.dart';

// Entry point of the Flutter application
void main() {
  runApp(const MyApp());
}

/// MyApp is a StatelessWidget.
/// A widget is a **basic building block** of a Flutter app. Everything on screen is a widget.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // build() method describes **how to display this widget on screen**
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterPage(), // Sets the main screen of the app
    );
  }
}

/// CounterPage is a StatefulWidget.
/// StatefulWidget can **hold state** that changes over time (like the counter value).
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

/// _CounterPageState holds the mutable state for CounterPage
class _CounterPageState extends State<CounterPage> {
  int counter = 0; // Counter value starts at 0

  /// This function increases the counter by 1
  void incrementCounter() {
    setState(() {
      counter++; // Updates the state and redraws the widget
    });
  }

  @override
  Widget build(BuildContext context) {
    // build() returns a widget tree to display on screen
    return Scaffold(
      appBar: AppBar(
        title: const Text("Counter App"), // Title at the top
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Counter Value:", // Label for counter
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 10),
            Text(
              "$counter", // Displays current counter value
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: incrementCounter, // Calls function to increase counter
              child: const Text("Increment"),
            ),
          ],
        ),
      ),
    );
  }
}

/* 
Key Concept Summary:
1. Widget: Basic building block of Flutter UI (Stateless or Stateful).
2. build(): Method that returns the UI representation of a widget.
3. StatelessWidget: Cannot change; immutable. Good for static content.
4. StatefulWidget: Can change over time; holds mutable state (like a counter).
*/
