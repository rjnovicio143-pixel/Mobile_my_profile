import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_portfolio/pages/homepage.dart';

void main() {
  // Ensures Flutter binding is initialized before running the app
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MaterialApp(
      // The first screen that will be displayed
      debugShowCheckedModeBanner: false,
      home: const Homepage(),
      title: 'Profile Card',

      // Light theme configuration
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color.fromARGB(255, 255, 255, 255),
        brightness: Brightness.light,

        // Default text theme using Google Fonts
        // first you must install the packge of the google fonts you can check in the https://pub.dev/
        textTheme: GoogleFonts.playfairDisplayTextTheme(),
      ),
      // Dark theme configuration
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color.fromARGB(255, 0, 0, 0),
      ),

      // ThemeMode has three options:
      // - ThemeMode.light → Always light mode
      // - ThemeMode.dark  → Always dark mode
      // - and this ga addapt ni base sa gi set ni user sa iyang settings na theme
      themeMode: ThemeMode.system,
    ),
  );
}
