import 'package:flutter/material.dart';
import 'package:flutter_notes/models/note_model.dart';
import 'package:flutter_notes/screens/note_view.dart';

class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key,
    required this.note,
    required this.index,
    required this.onNoteDeleted,
    required this.onNoteUpdated,
  });

  final Note note;
  final int index;
  final Function(int) onNoteDeleted;
  final Function(Note, int) onNoteUpdated;

  @override
  Widget build(BuildContext context) {
    return InkWell(

      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => NoteView(
            note: note,
            index: index,
            onNoteDeleted: onNoteDeleted,
            onNoteUpdated: onNoteUpdated,
          ),
        ));
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Text(note.title, style: const TextStyle(fontSize: 20)),
              Text(
                note.body,
                style: const TextStyle(fontSize: 18),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
