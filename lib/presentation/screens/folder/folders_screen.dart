import 'package:flutter/material.dart';

class FoldersScreen extends StatelessWidget {
  static const String routeName = 'folders_screen';
  const FoldersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Carpetas')));
  }
}
