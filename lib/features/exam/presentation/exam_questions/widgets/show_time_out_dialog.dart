import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:exam_app_elevate/core/constants/app_image.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

class ShowTimeOutDialog extends StatelessWidget {
  const ShowTimeOutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Image.asset(AppImage.timeFinal, width: 64, height: 100),
                  const SizedBox(width: 12),
                  Text(
                    AppStrings.timeOut,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.error),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(AppStrings.viewScore),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
