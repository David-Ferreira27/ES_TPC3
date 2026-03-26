import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool _button1State = false;
  Color _backgroundColor = Colors.lightGreen;

  void _onButton1Pressed() {
    setState(() {
      _button1State = !_button1State;
    });
  }

  void _onButton2Pressed() {
    setState(() {
      _backgroundColor = _button1State ? Colors.red : Colors.lightGreen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Hi! My name is David Ferreira'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _onButton1Pressed,
              child: Text('Button 1: ${_button1State ? "ON" : "OFF"}'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _onButton2Pressed,
              child: const Text('Button 2: Change Color'),
            ),
          ],
        ),
      ),
    );
  }
}