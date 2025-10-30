import 'package:flutter/material.dart';
import 'package:flutter_notes/models/note_model.dart';
import 'package:flutter_notes/screens/create_note.dart';
import 'package:flutter_notes/screens/widgets/note_card.dart';
import 'package:flutter_notes/main.dart';
import 'package:isar/isar.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  void loadNotes() async {
    final allNotes = await isar.notes.where().findAll();
    setState(() {
      notes = allNotes;
    });
  }

  void onNewNoteCreated(Note note) async {
    await isar.writeTxn(() async {
      await isar.notes.put(note);
    });
    loadNotes();
  }

  void onNoteDeleted(int index) async {
    await isar.writeTxn(() async {
      await isar.notes.delete(notes[index].id);
    });
    loadNotes();
  }

  void onNoteUpdated(Note updatedNote, int index) async {
    await isar.writeTxn(() async {
      await isar.notes.put(updatedNote);
    });
    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Note_Bucket")),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          return NoteCard(
            note: notes[index],
            index: index,
            onNoteDeleted: onNoteDeleted,
            onNoteUpdated: onNoteUpdated,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) =>
                CreateNote(onNewNoteCreated: onNewNoteCreated),
          ));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
