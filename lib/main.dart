import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:tutedude_assignment_10/firebase_options.dart';
import 'providers/quiz_provider.dart';
import 'providers/auth_provider.dart';
import 'router/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(seedColor: Colors.indigo);
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: Builder(
        builder: (context) {
          context.watch<AuthProvider>(); // Watch for auth changes
          final router = AppRouter.createRouter(context);

          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Quiz App',
            theme: ThemeData(
              colorScheme: colorScheme,
              useMaterial3: true,
              appBarTheme: AppBarTheme(
                centerTitle: true,
                backgroundColor: colorScheme.surface,
                foregroundColor: colorScheme.onSurface,
              ),
              filledButtonTheme: FilledButtonThemeData(
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  textStyle: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
            routerConfig: router,
          );
        },
      ),
    );
  }
}
