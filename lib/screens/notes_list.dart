import 'package:flutter/material.dart';
import 'package:notepad/screens/note_preview.dart';
import 'package:notepad/widgets/note_card.dart';

class NotesListScreen extends StatefulWidget {
  const NotesListScreen({super.key});

  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  void routeToNotePreview(String title) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => NotePreviewScreen(title: title)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notes')),
      body: ListView(
        children: [
          NoteCard(
            title: 'title 1',
            routeToNotePreview: () => routeToNotePreview('title 1'),
          ),
          NoteCard(
            title: 'title 2',
            routeToNotePreview: () => routeToNotePreview('title 2'),
          ),
          NoteCard(
            title: 'title 3',
            routeToNotePreview: () => routeToNotePreview('title 3'),
          ),
          NoteCard(
            title: 'title 4',
            routeToNotePreview: () => routeToNotePreview('title 4'),
          ),
          NoteCard(
            title: 'title 5',
            routeToNotePreview: () => routeToNotePreview('title 5'),
          ),
        ],
      ),
    );
  }
}
