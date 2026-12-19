import 'package:exam_app_elevate/features/exam/domain/entities/answer_entity.dart';
import 'package:flutter/material.dart';

import 'option_tile.dart';

class OptionsList extends StatelessWidget {
  const OptionsList({
    super.key,
    required this.answers,
    required this.isMultiple,
    required this.onSelect,
    this.selectedKeys = const [],
  });

  final List<AnswerEntity> answers;
  final bool isMultiple;
  final List<String> selectedKeys;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: answers.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        final answer = answers[i];
        return OptionTile(
          text: answer.answer,
          isMultiple: isMultiple,
          isSelected: selectedKeys.contains(answer.key),
          onTap: () => onSelect(answer.key),
        );
      },
    );
  }
}
