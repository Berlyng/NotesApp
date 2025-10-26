import 'package:flutter/material.dart';
import 'package:notes_app/components/note_tile.dart';
import 'package:notes_app/logic/notes_notifier.dart';
import 'package:notes_app/screens/note_editor_screen.dart';
import 'package:provider/provider.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  
  // 1. Llamada a la Capa de Lógica (solo una vez)
  @override
  void initState() {
    super.initState();
    // Acceder al Notifier, pero sin que la UI escuche los cambios AÚN
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<NotesNotifier>(context, listen: false).loadNotes();
    });
  }
  
  // ... dentro del método build de _NotesScreenState en notes_screen.dart

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Mis Notas'),
    ),
    body: Consumer<NotesNotifier>( // <--- ¡Usamos el Consumer aquí!
      builder: (context, notesNotifier, child) {
        // La variable 'notes' tiene la lista que viene del Notifier
        final notes = notesNotifier.notes; 

        // 1. Mostrar mensaje si no hay notas
        if (notes.isEmpty) {
          return const Center(
            child: Text('¡Crea tu primera nota!', style: TextStyle(fontSize: 18)),
          );
        }

        // 2. Mostrar la lista de notas
        return ListView.builder(
          itemCount: notes.length,
          itemBuilder: (context, index) {
            final note = notes[index];
            
            return NoteTile(note: note);
            
          },
        );
      },
    ),

floatingActionButton: FloatingActionButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        // Aquí le decimos qué widget construir en la nueva pantalla
        builder: (context) => const NoteEditorScreen(), 
      ),
    );
  },
  child: const Icon(Icons.add),
),
  );
}
}