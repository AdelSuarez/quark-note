import 'package:flutter/material.dart';

class CustomBottomSheet extends StatelessWidget {
  final Widget child;
  final String title;
  final String? description;
  const CustomBottomSheet({
    super.key,
    required this.child,
    required this.title,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        // margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          bottom: 24,
          top: 10,
        ),
        // width: double.infinity,
        // // Si usas isScrollControlled: true en el showModal, esto se estira.
        // decoration: BoxDecoration(
        //   borderRadius: const BorderRadius.vertical(top: Radius.circular(50)),
        //   color: Colors.white,
        // ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Barra de arrastre (Indicador visual de Material 3)
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22, // Un poco más grande para mejor jerarquía
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            if (description != null && description!.isNotEmpty)
              Text(
                description!,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
            const SizedBox(height: 24),
            child,
          ],
        ),
      ),
    );
  }
}
