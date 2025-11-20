import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/border_radius_provider.dart';
import 'widgets/box.dart';
import 'widgets/sliders.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => BorderRadiusProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "lab11",
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: Scaffold(
        backgroundColor: Colors.white,

        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          title: const Text(
            "Flutter Demo Home Page",
            style: TextStyle(
                color: Colors.white,
            ),
          ),
          centerTitle: true,
        ),

        body: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Box(),
          const SizedBox(height: 40),
          Sliders(),
        ],
      ),
    );
  }
}