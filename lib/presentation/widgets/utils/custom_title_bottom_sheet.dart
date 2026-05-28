import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomTitleBottomSheet extends StatelessWidget {
  final String title;
  const CustomTitleBottomSheet({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48, // Altura estándar de un botón para que no se corte
      child: Stack(
        alignment: Alignment.center, // Todo lo que pongas se centra por defecto
        children: [
          // El Título (Quedará en el centro exacto)
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          // El Botón (Lo forzamos a la derecha)
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.close),
            ),
          ),
        ],
      ),
    );
  }
}
