import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quark_note/core/const/colors.dart';
import 'package:quark_note/core/const/option.dart';
import 'package:quark_note/presentation/screens/note/create_note_screen.dart';
import 'package:quark_note/presentation/widgets/utils/custom_bottom_sheet.dart';
import 'package:quark_note/presentation/widgets/utils/custom_text_form_field.dart';

class Optionbottomsheet extends StatefulWidget {
  const Optionbottomsheet({super.key});

  @override
  State<Optionbottomsheet> createState() => _OptionbottomsheetState();
}

class _OptionbottomsheetState extends State<Optionbottomsheet> {
  String _isOption = '';
  bool _isActiveCreateFolder = false;

  void _onSelectOption(String option) {
    setState(() {
      _isOption = option;
    });
  }

  void _onActiveCreateFolder() {
    setState(() {
      _isActiveCreateFolder = !_isActiveCreateFolder;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isActiveCreateFolder) {
      return CustomBottomSheet(
        title: 'Crear Carpeta',
        description: 'Ingresa el nombre de la carpeta que deseas crear.',
        child: Column(
          children: [
            CustomTextFormField(hint: "Nombre de la carpeta"),
            const SizedBox(height: 32),
            ButtonsOption(
              iconBtnPrimary: Icons.create_new_folder_outlined,
              textBtnPrimary: 'Crear',
              onPressedBtnPrimary: null,
              iconBtnSecundary: Icons.arrow_back_rounded,
              onPressedBtnSecundary: _onActiveCreateFolder,
            ),
          ],
        ),
      );
    }

    return CustomBottomSheet(
      title: 'Opciones',
      description: 'Selecciona una acción para continuar.',
      child: Column(
        children: [
          Selection(
            icon: OptionNotes.newFolder.icon,
            title: OptionNotes.newFolder.title,
            isActive: OptionNotes.newFolder.option == _isOption,
            onPressed: () => _onSelectOption(OptionNotes.newFolder.option),
          ),

          const SizedBox(height: 12),

          Selection(
            icon: OptionNotes.newNote.icon,
            title: OptionNotes.newNote.title,
            isActive: OptionNotes.newNote.option == _isOption,
            onPressed: () => _onSelectOption(OptionNotes.newNote.option),
          ),
          const SizedBox(height: 32),
          ButtonsOption(
            iconBtnPrimary: Icons.arrow_forward_rounded,
            textBtnPrimary: 'Continuar',
            onPressedBtnPrimary: _isOption.isNotEmpty
                ? () {
                    if (_isOption == OptionNotes.newFolder.option) {
                      _onActiveCreateFolder();
                    } else {
                      context.pushNamed(CreateNoteScreen.routeName);
                      context.pop();
                    }
                  }
                : null,
            iconBtnSecundary: Icons.close,
            onPressedBtnSecundary: () => context.pop(),
          ),
        ],
      ),
    );
  }
}

class Selection extends StatelessWidget {
  final bool isActive;
  final String title;
  final VoidCallback onPressed;
  final IconData icon;
  const Selection({
    super.key,
    required this.title,
    required this.icon,
    required this.isActive,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: isActive ? AppColor.background.value : Colors.grey.shade50,
          border: Border.all(
            color: isActive
                ? AppColor.primary.value.withValues(alpha: .4)
                : Colors.grey.shade200,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(
              icon,
              color: isActive ? AppColor.primary.value : Colors.grey.shade700,
              size: 24,
            ),
            const SizedBox(width: 14),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: isActive ? AppColor.primary.value : Colors.grey.shade800,
              ),
            ),
            const Spacer(),
            if (isActive) Icon(Icons.check_circle, size: 22),
          ],
        ),
      ),
    );
  }
}

class ButtonsOption extends StatelessWidget {
  final VoidCallback? onPressedBtnPrimary;
  final VoidCallback onPressedBtnSecundary;
  final String textBtnPrimary;
  final IconData iconBtnPrimary;
  final IconData iconBtnSecundary;

  const ButtonsOption({
    super.key,
    required this.textBtnPrimary,
    required this.onPressedBtnPrimary,
    required this.iconBtnPrimary,
    required this.iconBtnSecundary,
    required this.onPressedBtnSecundary,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        OutlinedButton(
          onPressed: onPressedBtnSecundary,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Icon(iconBtnSecundary),
        ),
        const SizedBox(width: 12),

        Expanded(
          child: FilledButton.icon(
            onPressed: onPressedBtnPrimary,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              iconAlignment: IconAlignment.end,
            ),

            icon: Icon(iconBtnPrimary),
            label: Text(
              textBtnPrimary,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }
}
