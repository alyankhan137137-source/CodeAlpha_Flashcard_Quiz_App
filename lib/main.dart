import 'package:flutter/material.dart';
import 'flashcard_screen.dart';

/// The entry point of the application.
void main() {
  runApp(const FlashcardQuizApp());
}

/// The root widget of the Flashcard Quiz App.
/// This widget sets up the application theme and initial route.
class FlashcardQuizApp extends StatelessWidget {
  const FlashcardQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flashcard Quiz App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        /// Uses a blue seed color for a consistent look.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      
      /// The initial screen is set to [FlashcardScreen].
      home: const FlashcardScreen(),
    );
  }
}
