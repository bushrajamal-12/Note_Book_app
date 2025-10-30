import 'package:flutter/material.dart';
import 'package:flutter_notes/models/note_model.dart';
import 'package:isar/isar.dart';


class CreateNote extends StatefulWidget {
  final Function(Note)? onNewNoteCreated;
  final Function(Note, int)? onNoteUpdated;
  final Note? existingNote;
  final int? noteIndex;

  const CreateNote({
    super.key,
    this.onNewNoteCreated,
    this.onNoteUpdated,
    this.existingNote,
    this.noteIndex,
  });

  @override
  State<CreateNote> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {
  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.existingNote != null) {
      titleController.text = widget.existingNote!.title;
      bodyController.text = widget.existingNote!.body;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.existingNote == null ? "New Note" : "Edit Note")),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            TextFormField(
              controller: titleController,
              style: const TextStyle(fontSize: 28),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "About :",
              ),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: bodyController,
              style: const TextStyle(fontSize: 18),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "Your story",
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (titleController.text.isEmpty || bodyController.text.isEmpty) return;

          final note = Note()
            ..title = titleController.text
            ..body = bodyController.text;

          if (widget.existingNote != null &&
              widget.noteIndex != null &&
              widget.existingNote!.id != Isar.autoIncrement) {
            note.id = widget.existingNote!.id;
            widget.onNoteUpdated?.call(note, widget.noteIndex!);
          } else {
            widget.onNewNoteCreated?.call(note);
          }

          Navigator.of(context).pop();
        },
        child: const Icon(Icons.save),
      ),
    );
  }
}
