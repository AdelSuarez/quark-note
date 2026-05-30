import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:quark_note/core/const/colors.dart';

class QuillToolBar extends StatelessWidget {
  final QuillController controller;
  final Color? color;
  const QuillToolBar({super.key, required this.controller, this.color});

  @override
  Widget build(BuildContext context) {
    return QuillSimpleToolbar(
      controller: controller,

      config: QuillSimpleToolbarConfig(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        showFontFamily: false,
        showFontSize: false,
        multiRowsDisplay: false,
        showColorButton: false,
        showAlignmentButtons: false,
        showBackgroundColorButton: false,
        showSearchButton: false,
        showLink: false,
        showHeaderStyle: false,

        buttonOptions: QuillSimpleToolbarButtonOptions(
          base: QuillToolbarBaseButtonOptions(
            iconTheme: QuillIconTheme(
              iconButtonSelectedData: IconButtonData(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    AppColor.primary.value,
                  ),
                  foregroundColor: WidgetStatePropertyAll(
                    AppColor.background.value,
                  ),
                ),
              ),

              iconButtonUnselectedData: IconButtonData(),
            ),
          ),
        ),
      ),
    );
  }
}
