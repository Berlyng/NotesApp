import 'package:notes_app/data/note.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class NotesDatabase {
  static final NotesDatabase instance = NotesDatabase._init();
  static Database? _database;

  NotesDatabase._init();

  // 1. Método que verifica si la DB existe, si no, la inicializa
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('notes.db');
    return _database!;
  }

  // 2. Método principal para inicializar la DB
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      // MÉTODO DE CREACIÓN
      onCreate: (db, version) async {
        String query = '''CREATE TABLE notes(id INTEGER PRIMARY KEY AUTOINCREMENT, 
            title TEXT NOT NULL, 
            content TEXT NOT NULL)''';

        await db.execute(query);
      },
    );
  }

  Future<Note> createNote (Note note) async {
    final db = await instance.database;

    final id = await db.insert("notes", note.toMap(),);

    // En caso de conflicto, reemplaza 
    ConflictAlgorithm.replace;

    return Note(
      id: id,
      title: note.title,
      content: note.content
    );
  }

  Future<List<Note>> readAllNotes() async {
    final db = await instance.database;

    final resultMaps = await db.query("notes", orderBy: "id DESC");

    return resultMaps.map((map) => Note.fromMap(map)).toList();
  }

  Future<int> updateNote(Note note) async {
    final db = await instance.database;

    return db.update(
      "notes",
      note.toMap(),
      where : "?",

      whereArgs: [note.id]
    );
  }

  Future<int> deleteNote(int id) async {
    final db = await instance.database;

    return await db.delete(
      "notes",
      where: "?",

      whereArgs: [id]
    );
  }
}
