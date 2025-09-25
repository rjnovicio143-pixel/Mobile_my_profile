import 'package:flutter/material.dart';
import 'package:my_portfolio/widgets/custom_card.dart';
import 'package:my_portfolio/widgets/project_card.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color.fromRGBO(86, 80, 14, 171),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color.fromRGBO(86, 80, 14, 171),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Welcome to My Portfolio'),
          elevation: 0,
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  isDarkMode = !isDarkMode;
                });
              },
              icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            ),
          ],
        ),
        body: SafeArea(
          child: ListView(
            children: const [
              // 👤 Profile card
              CustomCard(),

              // 📦 Project cards
              ProjectCard(
                imagePath: "assets/images/me.jpg",
                title: "Portfolio Website",
                description: "A responsive website built with React.",
              ),
              ProjectCard(
                imagePath: "assets/images/me.jpg",
                title: "Flutter Mobile App",
                description: "A cross-platform app with modern UI.",
              ),
              ProjectCard(
                imagePath: "assets/images/me.jpg",
                title: "Networking Simulation",
                description: "Packet Tracer project for IT course.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
