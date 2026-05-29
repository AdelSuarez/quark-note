import 'package:flutter/material.dart';
import 'package:quark_note/core/const/colors.dart';

class QuickNoteScreen extends StatelessWidget {
  static const String routeName = "quick_note_screen";
  const QuickNoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Quick Note",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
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
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Spacer(),
                  IconButton(onPressed: () {}, icon: Icon(Icons.close)),

                  IconButton(onPressed: () {}, icon: Icon(Icons.save)),
                ],
              ),
            ),

            // El input grande adaptado con la barra de herramientas interna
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
                          child: TextField(
                            maxLines: null,
                            minLines: null,
                            expands: true,
                            keyboardType: TextInputType.multiline,
                            textAlignVertical: TextAlignVertical.top,
                            style: const TextStyle(fontSize: 16.0, height: 1.4),
                            decoration: InputDecoration(
                              hintText: '¿Qué tienes en mente hoy?...',
                              border: InputBorder.none,
                              isDense: true,
                              fillColor: Colors.grey.shade50,
                            ),
                          ),
                        ),
                      ),

                      const Divider(height: 1, thickness: 0.5),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 4.0,
                        ),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.format_bold_rounded,
                                  size: 22,
                                ),
                                onPressed: () {},
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.format_italic_rounded,
                                  size: 22,
                                ),
                                onPressed: () {},
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.format_list_bulleted_rounded,
                                  size: 22,
                                ),
                                onPressed: () {},
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.add_photo_alternate_outlined,
                                  size: 22,
                                ),
                                onPressed: () {},
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.label_outline_rounded,
                                  size: 22,
                                ),
                                onPressed: () {},
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.palette_outlined,
                                  size: 22,
                                ),
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // // 3. Botones de Acción Inferiores Mejorados
            // Padding(
            //   padding: const EdgeInsets.only(
            //     left: 16,
            //     right: 16,
            //     top: 8,
            //     bottom: 16,
            //   ),
            //   child: Row(
            //     children: [
            //       OutlinedButton(
            //         onPressed: () {},
            //         style: OutlinedButton.styleFrom(
            //           padding: const EdgeInsets.symmetric(
            //             vertical: 14,
            //             horizontal: 20,
            //           ),
            //           shape: RoundedRectangleBorder(
            //             borderRadius: BorderRadius.circular(12),
            //           ),
            //         ),
            //         child: Icon(Icons.close, color: AppColor.primary.value),
            //       ),
            //       const SizedBox(width: 12),
            //       // Botón principal de guardar (Expansivo y cómodo)
            //       Expanded(
            //         child: FilledButton.icon(
            //           style: FilledButton.styleFrom(
            //             padding: const EdgeInsets.symmetric(vertical: 14),
            //             shape: RoundedRectangleBorder(
            //               borderRadius: BorderRadius.circular(14),
            //             ),
            //           ),
            //           onPressed: () {
            //             // Lógica para guardar la nota rápida
            //           },
            //           icon: const Icon(Icons.done_rounded),
            //           label: const Text(
            //             'Guardar Nota',
            //             style: TextStyle(
            //               fontWeight: FontWeight.bold,
            //               fontSize: 16,
            //             ),
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
