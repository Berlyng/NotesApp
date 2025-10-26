import 'package:flutter/material.dart';
import 'package:notes_app/logic/notes_notifier.dart';
import 'package:notes_app/screens/notes_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => NotesNotifier(),
      child: MaterialApp(
        title: "Notes App",
        theme: ThemeData(primarySwatch: Colors.blueGrey),
        home: const NotesScreen(),
      ),

      
    );
  }
}
