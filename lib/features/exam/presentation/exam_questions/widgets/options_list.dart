import 'package:flutter/material.dart';

import 'option_tile.dart';

class OptionsList extends StatelessWidget {
  const OptionsList({
    super.key,
    required this.options,
    required this.isMultiple,
    required this.onSelect,
    this.selected = const {},
  });

  final List<String> options;
  final bool isMultiple;
  final Set<int> selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: options.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) => OptionTile(
        text: options[i],
        isMultiple: isMultiple,
        isSelected: selected.contains(i),
        onTap: () => onSelect(i),
      ),
    );
  }
}