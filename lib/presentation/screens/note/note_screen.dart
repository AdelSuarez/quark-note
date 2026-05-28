import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quark_note/presentation/screens/screens.dart';
import 'package:quark_note/presentation/widgets/widgets.dart';

class NoteScreen extends StatelessWidget {
  static const String routeName = "note_screen";
  const NoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> carpetasDesdeDB = List.generate(
      20,
      (i) => "Carpeta ${i + 1}",
    );
    return Scaffold(
      appBar: AppBar(title: const Text("Notas")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Carpetas',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    GestureDetector(
                      onTap: () => context.pushNamed(FoldersScreen.routeName),
                      child: Text('Ver todo'),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: carpetasDesdeDB.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Folder(title: carpetasDesdeDB[index], items: 10),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text(
                  'Todas la notas',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 10),

            ListView.separated(
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemCount: 10,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => Note(
                title:
                    'Eu excepteur officia elit cupidatat enim proident consectetur duis.',
                description:
                    'Tempor incididunt enim tempor pariatur.Magna sit pariatur est dolore qui do in pariatur proident ex magna et non.Tempor incididunt enim tempor pariatur.Magna sit pariatur Tempor incididunt enim tempor pariatur.Magna sit pariatur',
                isQuickNote: true,
                folder: 'Carpeta 1',
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () => showModalBottomSheet(
              barrierColor: Colors.black.withValues(alpha: 0.3),
              isScrollControlled: true,
              useSafeArea: true,
              context: context,
              builder: (context) {
                return Optionbottomsheet();
              },
            ),
            // context.push('/new-observation', extra: plant);
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
