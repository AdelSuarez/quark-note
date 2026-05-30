import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:quark_note/presentation/widgets/widgets.dart';

class CreateNoteScreen extends StatefulWidget {
  static const String routeName = 'create-note-screen';
  const CreateNoteScreen({super.key});

  @override
  State<CreateNoteScreen> createState() => _CreateNoteScreenState();
}

class _CreateNoteScreenState extends State<CreateNoteScreen> {
  final QuillController _controller = QuillController.basic();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: QuillEditor.basic(
                  controller: _controller,
                  config: QuillEditorConfig(
                    // readOnly: false,
                    placeholder: '¿Qué tienes en mente?',
                    padding: EdgeInsets.zero,
                  ),
                ),
              ),
            ),

            const Divider(height: 1, thickness: 0.5),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: QuillToolBar(controller: _controller),
            ),
          ],
        ),
      ),
    );
  }
}
