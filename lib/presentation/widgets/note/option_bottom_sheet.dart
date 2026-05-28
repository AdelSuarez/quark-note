import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quark_note/core/const/colors.dart';
import 'package:quark_note/presentation/widgets/utils/custom_bottom_sheet.dart';

class Optionbottomsheet extends StatefulWidget {
  const Optionbottomsheet({super.key});

  @override
  State<Optionbottomsheet> createState() => _OptionbottomsheetState();
}

class _OptionbottomsheetState extends State<Optionbottomsheet> {
  bool _isActive = false;

  void _onActive() {
    setState(() {
      _isActive = !_isActive;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title: 'Opciones',
      description: 'Selecciona una acción para continuar.',
      child: Column(
        children: [
          Selection(
            icon: Icons.folder_open_rounded,
            title: 'Crear Carpeta',
            isActive: _isActive,
            onPressed: _onActive,
          ),

          const SizedBox(height: 12),

          Selection(
            icon: Icons.description_outlined,
            title: 'Crear Nota',
            isActive: _isActive,
            onPressed: _onActive,
          ),
          const SizedBox(height: 32),

          Row(
            children: [
              OutlinedButton(
                onPressed: () => context.pop(),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 20,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Icon(Icons.close),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: FilledButton.icon(
                  onPressed: _isActive ? () {} : null,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    iconAlignment: IconAlignment.end,
                  ),

                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text(
                    'Continuar',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ),
            ],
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
