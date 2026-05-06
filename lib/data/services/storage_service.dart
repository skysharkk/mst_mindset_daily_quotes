import 'package:shared_preferences/shared_preferences.dart';
import 'package:mst_mindset_daily_quotes/core/constants/app_constants.dart';

class StorageService {
  final SharedPreferences _sharedPreferences;

  StorageService(this._sharedPreferences);

  bool isOnboardingCompleted() =>
      _sharedPreferences.getBool(AppValues.onboardingCompletedStorageKey) ??
      false;

  Future<bool> setOnboardingCompleted(bool value) => _sharedPreferences.setBool(
    AppValues.onboardingCompletedStorageKey,
    value,
  );

  bool isSubscribed() =>
      _sharedPreferences.getBool(AppValues.hasSubscriptionStorageKey) ?? false;

  Future<bool> setSubscribed(bool value) =>
      _sharedPreferences.setBool(AppValues.hasSubscriptionStorageKey, value);

  Future<bool> clear() => _sharedPreferences.clear();
}
