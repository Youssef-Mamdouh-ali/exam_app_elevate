import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

class BackExamButton extends StatelessWidget {
  const BackExamButton({super.key, required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      child: const Text(AppStrings.back),
    );
  }
}
