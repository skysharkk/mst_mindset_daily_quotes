import 'package:flutter/material.dart';

class MindsetCategoryChip extends StatelessWidget {
  const MindsetCategoryChip({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      avatar: const Icon(Icons.auto_awesome, size: 18),
      side: BorderSide(color: Theme.of(context).colorScheme.primary),
    );
  }
}
