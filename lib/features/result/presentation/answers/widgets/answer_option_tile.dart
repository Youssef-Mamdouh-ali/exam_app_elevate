import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

enum AnswerOptionStatus {
  correctSelected,
  wrongSelected,
  correctMissed,
  neutral,
}

class AnswerOptionTile extends StatelessWidget {
  const AnswerOptionTile({
    super.key,
    required this.text,
    required this.isMultiple,
    required this.status,
  });

  final String text;
  final bool isMultiple;
  final AnswerOptionStatus status;

  bool get _isSelected =>
      status == AnswerOptionStatus.correctSelected ||
          status == AnswerOptionStatus.wrongSelected;

  Color get _background => switch (status) {
    AnswerOptionStatus.correctSelected ||
    AnswerOptionStatus.correctMissed => AppColors.lightGreen,
    AnswerOptionStatus.wrongSelected => AppColors.lightRed,
    AnswerOptionStatus.neutral => AppColors.lightBlue,
  };

  Color get _accent => switch (status) {
    AnswerOptionStatus.correctSelected ||
    AnswerOptionStatus.correctMissed => AppColors.success,
    AnswerOptionStatus.wrongSelected => AppColors.error,
    AnswerOptionStatus.neutral => AppColors.blueBase,
  };

  @override
  Widget build(BuildContext context) {
    final fill = WidgetStatePropertyAll(_accent);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: _background,
        borderRadius: BorderRadius.circular(10),
        border: status == AnswerOptionStatus.neutral
            ? null
            : Border.all(color: _accent),
      ),
      child: Row(
        children: [
          IgnorePointer(
            child: isMultiple
                ? Checkbox(
              value: _isSelected,
              onChanged: (_) {},
              activeColor: _accent,
              side: BorderSide(color: _accent),
            )
                : Radio<bool>(
              value: true,
              groupValue: _isSelected,
              onChanged: (_) {},
              fillColor: fill,
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}