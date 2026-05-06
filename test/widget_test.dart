import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mst_mindset_daily_quotes/core/constants/app_constants.dart';
import 'package:mst_mindset_daily_quotes/data/services/storage_service.dart';
import 'package:mst_mindset_daily_quotes/main.dart';
import 'package:mst_mindset_daily_quotes/ui/screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('app follows onboarding, paywall, and home flow', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(MyApp(storageService: StorageService(preferences)));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.onboardingFirstTitle), findsOneWidget);

    await tester.tap(find.text(AppStrings.onboardingNextButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.onboardingStartButton));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.paywallTitle), findsOneWidget);

    await tester.tap(find.text(AppStrings.paywallContinueButton));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.homeQuoteTitle), findsOneWidget);
    expect(find.text(AppStrings.dailyQuote), findsOneWidget);
    expect(find.text(AppStrings.homeCategories.first), findsOneWidget);
  });

  testWidgets('paywall lets user select monthly or yearly plan', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      AppValues.onboardingCompletedStorageKey: true,
    });
    final preferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(MyApp(storageService: StorageService(preferences)));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('selected-yearly-plan')), findsOneWidget);
    expect(find.byKey(const ValueKey('selected-monthly-plan')), findsNothing);

    await tester.tap(find.text(AppStrings.monthlyPlanTitle));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('selected-monthly-plan')), findsOneWidget);
    expect(find.byKey(const ValueKey('selected-yearly-plan')), findsNothing);
  });

  testWidgets('home share button uses injected share action', (
    WidgetTester tester,
  ) async {
    var shareCalled = false;

    await tester.pumpWidget(
      TestApp(child: HomeScreen(onShareQuote: () async => shareCalled = true)),
    );

    await tester.tap(find.text(AppStrings.homeShareButton));
    await tester.pump();

    expect(shareCalled, isTrue);
  });
}

class TestApp extends StatelessWidget {
  const TestApp({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: child);
  }
}
