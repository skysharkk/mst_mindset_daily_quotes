import 'package:flutter/material.dart';
import 'package:mst_mindset_daily_quotes/core/constants/app_constants.dart';
import 'package:mst_mindset_daily_quotes/ui/widgets/primary_button.dart';

class QuoteCard extends StatelessWidget {
  const QuoteCard({required this.onSharePressed, super.key});

  final VoidCallback onSharePressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.homeQuoteTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Text(
              AppStrings.dailyQuote,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            Text(
              AppStrings.dailyQuoteAuthor,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: AppStrings.homeShareButton,
              onPressed: onSharePressed,
            ),
          ],
        ),
      ),
    );
  }
}
