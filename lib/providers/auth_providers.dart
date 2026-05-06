import 'package:flutter/foundation.dart';
import 'package:mst_mindset_daily_quotes/data/services/storage_service.dart';

class AuthProviders extends ChangeNotifier {
  final StorageService _storageService;
  bool onboardingCompleted;
  bool paywallCompleted;

  AuthProviders(this._storageService)
    : onboardingCompleted = _storageService.isOnboardingCompleted(),
      paywallCompleted = _storageService.isSubscribed();

  Future<void> completeOnboarding() async {
    await _storageService.setOnboardingCompleted(true);
    onboardingCompleted = true;
    notifyListeners();
  }

  Future<void> completePaywall() async {
    await _storageService.setSubscribed(true);
    paywallCompleted = true;
    notifyListeners();
  }
}
