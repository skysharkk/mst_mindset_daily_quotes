import 'package:go_router/go_router.dart';
import 'package:mst_mindset_daily_quotes/providers/auth_providers.dart';
import 'package:mst_mindset_daily_quotes/ui/screens/home_screen.dart';
import 'package:mst_mindset_daily_quotes/ui/screens/onboarding_screen.dart';
import 'package:mst_mindset_daily_quotes/ui/screens/paywall_screen.dart';

class AppRouter {
  const AppRouter._();

  static GoRouter initRouter(AuthProviders authProvider) {
    return GoRouter(
      initialLocation: authProvider.onboardingCompleted
          ? authProvider.paywallCompleted
                ? '/home'
                : '/paywall'
          : '/onboarding',
      refreshListenable: authProvider,
      redirect: (context, state) {
        final location = state.matchedLocation;

        if (!authProvider.onboardingCompleted && location != '/onboarding') {
          return '/onboarding';
        }

        if (authProvider.onboardingCompleted &&
            !authProvider.paywallCompleted &&
            location == '/home') {
          return '/paywall';
        }

        if (authProvider.onboardingCompleted &&
            authProvider.paywallCompleted &&
            location != '/home') {
          return '/home';
        }

        return null;
      },
      routes: [
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          path: '/paywall',
          builder: (context, state) => const PaywallScreen(),
        ),
        GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      ],
    );
  }
}
