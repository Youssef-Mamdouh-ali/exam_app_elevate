import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.text,
    required this.isMultiple,
    required this.isSelected,
    required this.onTap,
  });

  final String text;
  final bool isMultiple;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.blue10 : AppColors.lightBlue,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              IgnorePointer(
                child: isMultiple
                    ? Checkbox(
                        value: isSelected,
                        onChanged: (_) {},
                        activeColor: AppColors.blueBase,
                      )
                    : Radio<bool>(
                        value: true,
                        groupValue: isSelected,
                        onChanged: (_) {},
                        activeColor: AppColors.blueBase,
                      ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
