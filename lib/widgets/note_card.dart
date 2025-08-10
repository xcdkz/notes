import 'package:flutter/material.dart';

class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key,
    required this.title,
    required this.routeToNotePreview,
  });

  final String title;
  final void Function() routeToNotePreview;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: routeToNotePreview,
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
