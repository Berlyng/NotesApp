import 'package:flutter/material.dart';
import 'package:notes_app/data/note.dart';
import 'package:notes_app/logic/notes_notifier.dart';
import 'package:notes_app/screens/note_editor_screen.dart';
import 'package:provider/provider.dart';

class NoteTile extends StatelessWidget {
  final Note note;

  const NoteTile({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        note.title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        note.content,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => NoteEditorScreen(note: note)),
        );
      },

      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () {
          context.read<NotesNotifier>().deleteNote(note.id!);
        },
      ),
    );
  }
}
