import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:book_library/pages/home_page.dart';
import 'package:book_library/utils/constants.dart';

void main() {
  runApp(const BookLibraryApp());
}

/// Main application widget
class BookLibraryApp extends StatelessWidget {
  const BookLibraryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Book Library',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppConstants.primaryColor,
        scaffoldBackgroundColor: AppConstants.backgroundColor,
        textTheme: GoogleFonts.interTextTheme(
          Theme.of(context).textTheme,
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppConstants.primaryColor,
          background: AppConstants.backgroundColor,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

