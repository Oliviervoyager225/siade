import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siade/ui/home/home_viewmodel.dart';

import 'core/routing/app_router.dart';
import 'core/services/api_service.dart';
import 'core/services/mock/mock_user_source.dart';
import 'data/repositories/user_repository.dart';
import 'ui/themes/app_theme.dart';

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
        ChangeNotifierProvider<HomeViewModel>(
          create: (ctx) => HomeViewModel(ctx.read<UserRepository>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SIADE',
        theme: AppTheme.light,
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: AppRouter.splash, // ← splash en premier
      ),
    );
  }
}
