import 'package:flutter/material.dart';
import 'package:quark_note/core/const/colors.dart';

class Folder extends StatelessWidget {
  final String title;
  final int items;
  const Folder({super.key, required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColor.background.value,
        border: Border.all(
          color: AppColor.primary.value.withValues(alpha: .5),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.folder),
          Spacer(),
          Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          Text('$items notas'),
        ],
      ),
    );
  }
}
