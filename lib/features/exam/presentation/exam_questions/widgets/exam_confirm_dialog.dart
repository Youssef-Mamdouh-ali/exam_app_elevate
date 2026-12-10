import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';


import 'package:flutter/material.dart';

class ExamConfirmDialog extends StatelessWidget {
  final String title;
  final String message;
  final bool isDestructive;

  const ExamConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    this.isDestructive = false,
  });

  static Future<bool?> show(
      BuildContext context, {
        required String title,
        required String message,
        bool isDestructive = false,
      }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => ExamConfirmDialog(
        title: title,
        message: message,
        isDestructive: isDestructive,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accent = isDestructive ? AppColors.error : AppColors.blueBase;

    return AlertDialog(
      backgroundColor: AppColors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      contentPadding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      title: Text(
        title,
        style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: textTheme.bodyMedium?.copyWith(color: AppColors.grey),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(44),
                    foregroundColor: AppColors.blueBase,
                    side: const BorderSide(color: AppColors.blueBase),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text(AppStrings.cancel),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(44),
                    backgroundColor: accent,
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text(AppStrings.confirm),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}