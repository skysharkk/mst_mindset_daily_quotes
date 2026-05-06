import 'package:flutter_test/flutter_test.dart';
import 'package:mst_mindset_daily_quotes/core/constants/app_constants.dart';

void main() {
  test('exports core app strings and values from the plan', () {
    expect(AppStrings.appTitle, 'Mindset');
    expect(AppStrings.onboardingFirstTitle, 'Начни день правильно');
    expect(AppStrings.paywallTitle, 'Получи полный доступ');
    expect(AppStrings.homeCategories, ['Успех', 'Здоровье', 'Любовь']);

    expect(AppValues.monthlyPrice, r'$4.99');
    expect(AppValues.yearlyPrice, r'$29.99');
    expect(AppValues.yearlyDiscountLabel, 'Скидка 50%');
    expect(AppValues.hasSubscriptionStorageKey, 'has_subscription');
  });
}
