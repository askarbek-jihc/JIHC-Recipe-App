import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/recipe_provider.dart';
import 'screens/splash_screen.dart';
import 'services/local_storage_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const JihcRecipesApp());
}

class JihcRecipesApp extends StatelessWidget {
  const JihcRecipesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          RecipeProvider(localStorageService: LocalStorageService())
            ..initialize(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'JIHC Рецепттері',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFB85C38),
            primary: const Color(0xFFB85C38),
            secondary: const Color(0xFF2E7C78),
            tertiary: const Color(0xFFC39A58),
            surface: Colors.white,
          ),
          scaffoldBackgroundColor: const Color(0xFFF5EFE8),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: false,
            foregroundColor: Color(0xFF241B17),
          ),
          textTheme: const TextTheme(
            headlineMedium: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF241B17),
            ),
            titleLarge: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Color(0xFF241B17),
            ),
            bodyLarge: TextStyle(
              fontSize: 16,
              height: 1.55,
              color: Color(0xFF645852),
            ),
          ),
          cardTheme: CardThemeData(
            color: const Color(0xFFFFFCF8),
            elevation: 0,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(26),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: const Color(0xFFFFFCF8),
            hintStyle: const TextStyle(color: Color(0xFF8C7A72)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 18,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: const BorderSide(color: Color(0xFFE6D9D0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: const BorderSide(color: Color(0xFFE6D9D0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: const BorderSide(
                color: Color(0xFFB85C38),
                width: 1.2,
              ),
            ),
          ),
          snackBarTheme: SnackBarThemeData(
            behavior: SnackBarBehavior.floating,
            backgroundColor: const Color(0xFF2A231F),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            backgroundColor: Colors.white,
            selectedItemColor: Color(0xFFB85C38),
            unselectedItemColor: Color(0xFF8E817A),
            type: BottomNavigationBarType.fixed,
            elevation: 12,
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
