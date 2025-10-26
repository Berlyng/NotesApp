import 'package:flutter/foundation.dart';
import 'package:notes_app/data/note.dart';
import 'package:notes_app/data/notes_database.dart';

class NotesNotifier with ChangeNotifier {
  final NotesDatabase _database = NotesDatabase.instance;

  List<Note> _notes = [];

  List<Note> get notes => _notes;

  //Metodo para cargar las notas
  Future<void> loadNotes () async{

      _notes = await _database.readAllNotes();

      notifyListeners();
  }
  // Metodo para crear una nueva nota
  Future<void> addNote(Note note) async {
    final newNote = await _database.createNote(note);

    _notes.add(newNote);

    notifyListeners();
  }

  //Metodo para actualizar una nota

  Future<void> updateNote(Note note) async {
    await _database.updateNote(note);

    final index = _notes.indexWhere((n) => n.id == note.id);
    if(index != -1){
      _notes[index] = note;
    }

    notifyListeners();
  }

  //Metodo para eliminar una nota
  Future<void> deleteNote(int id) async{

    await _database.deleteNote(id);

    _notes.removeWhere((note) => note.id == id);

    notifyListeners();
  }
}