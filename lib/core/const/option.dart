import 'package:flutter/material.dart';

enum OptionNotes {
  newFolder('folder', 'Crear Carpeta', Icons.folder_open_rounded),
  newNote('Note', 'Crear Nota', Icons.description_outlined);

  const OptionNotes(this.option, this.title, this.icon);

  final String option;
  final String title;
  final IconData icon;

  static OptionNotes fromString(String option) {
    return OptionNotes.values.firstWhere(
      (o) => o.option == option,
      orElse: () => OptionNotes.newNote,
    );
  }
}
