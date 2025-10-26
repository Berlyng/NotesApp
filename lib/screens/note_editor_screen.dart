import 'package:flutter/material.dart';
import 'package:notes_app/data/note.dart';
import 'package:notes_app/logic/notes_notifier.dart';
import 'package:provider/provider.dart';

class NoteEditorScreen extends StatefulWidget {
  final Note? note;
  const NoteEditorScreen({super.key, this.note});

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late FocusNode _contentFocusNode;

  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController();
    _contentController = TextEditingController();
    _contentFocusNode = FocusNode();

    // 2. Pre-cargar si se está editando
    if (widget.note != null) {
      // Llenamos los controladores con la data de la nota recibida
      _titleController.text = widget.note!.title;
      _contentController.text = widget.note!.content;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _contentFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _contentFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.note != null;
    final titleText = isEditing ? 'Editar Nota' : 'Crear Nueva Nota';

    return Scaffold(
      appBar: AppBar(
        title: Text(titleText),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () {
              _saveNote();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              focusNode: _contentFocusNode,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                hintText: 'Título',
                border: InputBorder.none,
              ),
            ),
            const SizedBox(height: 16), // Espacio entre título y contenido
            // 2. TextField para el CONTENIDO
            Expanded(
              // Usamos Expanded para que ocupe el espacio restante
              child: TextField(
                controller:
                    _contentController, // <-- ¡Conexión con el controlador!
                maxLines:
                    null, // <-- ¡Permite un número ilimitado de líneas y el scroll!
                keyboardType:
                    TextInputType.multiline, // Sugiere el teclado multi-línea
                decoration: const InputDecoration(
                  hintText: 'Escriba su nota aquí...',
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  // Dentro de _NoteEditorScreenState

  void _saveNote() {
    // Aseguramos que no se guarden notas vacías
    if (_titleController.text.isEmpty && _contentController.text.isEmpty) {
      Navigator.pop(context); // Simplemente cerramos si está vacío
      return;
    }

    // 1. Determinar si estamos editando o creando
    final isEditing = widget.note != null;

    // 2. Construir el objeto Note
    final noteToSave = Note(
      // Si estamos editando, usamos el ID existente; si no, dejamos null
      id: isEditing ? widget.note!.id : null,
      title: _titleController.text,
      content: _contentController.text,
    );

    // 3. Llamar a la Capa de Lógica (NotesNotifier) con el método correcto
    if (isEditing) {
      // Si estamos editando, llamamos a updateNote()
      context.read<NotesNotifier>().updateNote(noteToSave);
    } else {
      // Si es nuevo, llamamos a addNote()
      context.read<NotesNotifier>().addNote(noteToSave);
    }

    // 4. Cerrar la pantalla
    Navigator.pop(context);
  }
}
