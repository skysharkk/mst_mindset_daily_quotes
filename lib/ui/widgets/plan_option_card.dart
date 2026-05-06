import 'package:flutter/material.dart';

class PlanOptionCard extends StatelessWidget {
  const PlanOptionCard({
    required this.title,
    required this.price,
    this.badge,
    this.highlighted = false,
    this.selected = false,
    this.selectedKey,
    this.onTap,
    super.key,
  });

  final String title;
  final String price;
  final String? badge;
  final bool highlighted;
  final bool selected;
  final Key? selectedKey;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: selected ? colorScheme.primary.withValues(alpha: 0.08) : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: selected ? colorScheme.primary : const Color(0xFFE7D9C8),
          width: selected ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                highlighted ? Icons.workspace_premium : Icons.calendar_month,
                color: highlighted
                    ? colorScheme.primary
                    : colorScheme.secondary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge),
                    if (badge != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        badge!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Text(
                price,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: colorScheme.primary),
              ),
              const SizedBox(width: 12),
              if (selected)
                Icon(
                  Icons.check_circle,
                  key: selectedKey,
                  color: colorScheme.primary,
                )
              else
                Icon(
                  Icons.radio_button_unchecked,
                  color: colorScheme.secondary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
