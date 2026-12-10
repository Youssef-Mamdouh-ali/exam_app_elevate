import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:exam_app_elevate/core/constants/app_image.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

class ExamAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ExamAppBar({super.key, required this.time, required this.isLow});

  final String time;
  final bool isLow;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title:const Text(AppStrings.exam),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Row(
            children: [
              Image.asset(AppImage.time, width: 24),
              const SizedBox(width: 6),
              Text(
                time,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: isLow ? AppColors.error : Colors.green,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}