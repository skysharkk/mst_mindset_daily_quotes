import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mst_mindset_daily_quotes/core/constants/app_constants.dart';
import 'package:mst_mindset_daily_quotes/providers/auth_providers.dart';
import 'package:mst_mindset_daily_quotes/ui/widgets/plan_option_card.dart';
import 'package:mst_mindset_daily_quotes/ui/widgets/primary_button.dart';
import 'package:provider/provider.dart';

enum SubscriptionPlan { monthly, yearly }

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  var _selectedPlan = SubscriptionPlan.yearly;

  Future<void> _continue(BuildContext context) async {
    await context.read<AuthProviders>().completePaywall();
    if (context.mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.paywallTitle,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 24),
              PlanOptionCard(
                title: AppStrings.monthlyPlanTitle,
                price: AppValues.monthlyPrice,
                selected: _selectedPlan == SubscriptionPlan.monthly,
                selectedKey: const ValueKey('selected-monthly-plan'),
                onTap: () {
                  setState(() {
                    _selectedPlan = SubscriptionPlan.monthly;
                  });
                },
              ),
              const SizedBox(height: 12),
              PlanOptionCard(
                title: AppStrings.yearlyPlanTitle,
                price: AppValues.yearlyPrice,
                badge: AppValues.yearlyDiscountLabel,
                highlighted: true,
                selected: _selectedPlan == SubscriptionPlan.yearly,
                selectedKey: const ValueKey('selected-yearly-plan'),
                onTap: () {
                  setState(() {
                    _selectedPlan = SubscriptionPlan.yearly;
                  });
                },
              ),
              const Spacer(),
              PrimaryButton(
                label: AppStrings.paywallContinueButton,
                onPressed: () => _continue(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
