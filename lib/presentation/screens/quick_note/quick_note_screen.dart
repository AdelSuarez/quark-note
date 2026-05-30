import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:quark_note/core/const/const.dart';
import 'package:quark_note/presentation/widgets/widgets.dart';

class QuickNoteScreen extends StatefulWidget {
  static const String routeName = "quick_note_screen";
  const QuickNoteScreen({super.key});

  @override
  State<QuickNoteScreen> createState() => _QuickNoteScreenState();
}

class _QuickNoteScreenState extends State<QuickNoteScreen> {
  final QuillController _controller = QuillController.basic();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Quick Note",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings)),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    'Nota rápida',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      // letterSpacing: -0.5,
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      _controller.document = Document();

                      // Mueve el cursor automáticamente al inicio del texto
                      _controller.updateSelection(
                        const TextSelection.collapsed(offset: 0),
                        ChangeSource.local,
                      );
                    },
                    icon: Icon(Icons.replay_outlined),
                  ),

                  IconButton(
                    onPressed: () {
                      final String json = jsonEncode(
                        _controller.document.toDelta().toJson(),
                      );

                      print(json);
                    },
                    icon: Icon(Icons.save),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColor.primary.value.withValues(alpha: .15),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      // El campo de texto que ocupa el espacio restante de la tarjeta
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: QuillEditor.basic(
                            controller: _controller,
                            config: QuillEditorConfig(
                              // readOnly: false,
                              placeholder: 'Empieza a escribir tu idea aquí...',
                              padding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ),

                      const Divider(height: 1, thickness: 0.5),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: QuillToolBar(
                          controller: _controller,
                          color: Colors.grey.shade50,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
