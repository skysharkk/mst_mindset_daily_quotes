import 'package:flutter/material.dart';
import 'package:mst_mindset_daily_quotes/core/constants/app_constants.dart';
import 'package:mst_mindset_daily_quotes/ui/widgets/category_chip.dart';
import 'package:mst_mindset_daily_quotes/ui/widgets/quote_card.dart';
import 'package:share_plus/share_plus.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({this.onShareQuote, super.key});

  final Future<void> Function()? onShareQuote;

  Future<void> _shareQuote() async {
    if (onShareQuote != null) {
      await onShareQuote!();
      return;
    }

    await SharePlus.instance.share(
      ShareParams(
        text: '${AppStrings.dailyQuote}\n- ${AppStrings.dailyQuoteAuthor}',
        subject: AppStrings.homeQuoteTitle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            QuoteCard(onSharePressed: _shareQuote),
            const SizedBox(height: 24),
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: AppStrings.homeCategories.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  return MindsetCategoryChip(
                    label: AppStrings.homeCategories[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
