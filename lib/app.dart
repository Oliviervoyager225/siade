import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_theme.dart';
import 'core/routing/app_router.dart';
import 'core/services/api_service.dart';
import 'core/services/mock/mock_user_source.dart';
import 'data/repositories/user_repository.dart';

class SiadeApp extends StatelessWidget {
  const SiadeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ApiService>(create: (_) => ApiService()),
        Provider<MockUserSource>(create: (_) => MockUserSource()),
        ProxyProvider<MockUserSource, UserRepository>(
          update: (_, source, __) => UserRepository(source),
        ),
        // ← Retirez le HomeViewModel d'ici car il sera créé dans HomeScreen
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SIADE',
        theme: AppTheme.light,
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: AppRouter.splash,
      ),
    );
  }
}
