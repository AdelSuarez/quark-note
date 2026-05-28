import 'package:flutter/material.dart';

class DiaryScreen extends StatelessWidget {
  static const String routeName = 'diary_screen';
  const DiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Diario')));
  }
}
