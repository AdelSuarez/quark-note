import 'package:flutter/material.dart';
import 'package:quark_note/core/const/colors.dart';
import 'package:quark_note/core/const/destinations.dart';

class BottomNav extends StatelessWidget {
  final int index;
  final Function(int) onDestinationSelected;

  const BottomNav({
    super.key,
    required this.index,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: AppColor.primary.value.withValues(
              alpha: .7,
            ), // Color del borde
            width: 1.0, // Grosor del borde
          ),
        ),
      ),
      child: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: onDestinationSelected,
        destinations: Destinations.values
            .map(
              (destination) => NavigationDestination(
                icon: Icon(destination.icon),
                label: destination.destinationText,
              ),
            )
            .toList(),
      ),
    );
  }
}
