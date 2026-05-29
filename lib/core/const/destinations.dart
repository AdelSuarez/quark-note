import 'package:flutter/material.dart';
import 'package:quark_note/presentation/screens/screens.dart';

enum Destinations {
  home('Home', 'Inicio', Icons.flash_on_rounded, QuickNoteScreen()),
  note('Note', 'Notas', Icons.folder, NotesScreen()),
  todo('To-do', 'To-do', Icons.check_circle_sharp, TodoScreen()),
  diary('Diary', 'Diario', Icons.menu_book_outlined, DiaryScreen());

  const Destinations(
    this.destination,
    this.destinationText,
    this.icon,
    this.screen,
  );

  final String destination;
  final String destinationText;
  final IconData icon;
  final Widget screen;

  static Destinations fromString(String destinationString) {
    return Destinations.values.firstWhere(
      (d) => d.destination == destinationString,
      orElse: () => Destinations.home,
    );
  }
}
