import 'package:flutter/material.dart';
import 'package:quark_note/core/const/colors.dart';

class Note extends StatelessWidget {
  final String? title;
  final String description;
  final bool? isQuickNote;
  final String? folder;
  const Note({
    super.key,
    this.title,
    required this.description,
    this.isQuickNote = false,
    this.folder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.background.value,
        border: Border.all(color: AppColor.primary.value.withValues(alpha: .3)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null && title!.isNotEmpty) ...[
            Text(
              title!,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 5),
          ],

          Text(
            // 'Tempor incididunt enim tempor pariatur.Magna sit pariatur est dolore qui do in pariatur proident ex magna et non.Tempor incididunt enim tempor pariatur.Magna sit pariatur Tempor incididunt enim tempor pariatur.Magna sit pariatur',
            description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),

          if (isQuickNote! || folder != null && folder!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                if (folder != null && folder!.isNotEmpty)
                  Text(
                    folder!,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                Spacer(),
                if (isQuickNote!) Icon(Icons.flash_on_rounded),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
