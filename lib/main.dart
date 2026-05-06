import 'package:flutter/material.dart';
import 'package:mst_mindset_daily_quotes/core/constants/app_constants.dart';
import 'package:mst_mindset_daily_quotes/core/router/app_router.dart';
import 'package:mst_mindset_daily_quotes/core/theme/app_theme.dart';
import 'package:mst_mindset_daily_quotes/data/services/storage_service.dart';
import 'package:mst_mindset_daily_quotes/providers/auth_providers.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  runApp(MyApp(storageService: StorageService(preferences)));
}

class MyApp extends StatelessWidget {
  const MyApp({required this.storageService, super.key});

  final StorageService storageService;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProviders(storageService),
      child: Consumer<AuthProviders>(
        builder: (context, authProvider, _) {
          return MaterialApp.router(
            title: AppStrings.appTitle,
            theme: AppTheme.initTheme(),
            routerConfig: AppRouter.initRouter(authProvider),
          );
        },
      ),
    );
  }
}
