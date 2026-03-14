import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/payroll_provider.dart';
import 'presentation/providers/hr_provider.dart';
import 'presentation/providers/role_provider.dart';
import 'presentation/providers/dependency_injection.dart';
import 'presentation/routes/app_router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection
  DependencyInjection.initialize();
  
  runApp(const HRManagementApp());
}

class HRManagementApp extends StatelessWidget {
  const HRManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => DependencyInjection.authProvider,
        ),
        ChangeNotifierProvider(
          create: (context) => DependencyInjection.payrollProvider,
        ),
        ChangeNotifierProvider(
          create: (context) => DependencyInjection.hrProvider,
        ),
        ChangeNotifierProvider(
          create: (context) => DependencyInjection.roleProvider,
        ),
      ],
      child: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          return MaterialApp.router(
            title: 'HR Management System',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.light,
              ),
              useMaterial3: true,
              appBarTheme: const AppBarTheme(
                centerTitle: true,
                elevation: 2,
              ),
              cardTheme: const CardThemeData(
                elevation: 4,
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            routerConfig: AppRouter.getRouter(authProvider),
          );
        },
      ),
    );
  }
}
