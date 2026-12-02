
import 'package:evently/presentation/auth/login/login_screen.dart';
import 'package:evently/presentation/auth/register/register_screen.dart';
import 'package:evently/presentation/home/home_screen.dart';
import 'package:evently/presentation/onboarding/onboarding_screen.dart';
import 'package:evently/firebase_options.dart';
import 'package:evently/themes/apptheme.dart';
import 'package:evently/themes/theme_controller.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final themeController = ThemeController();
  await themeController.loadTheme();

  final prefs = await SharedPreferences.getInstance();

  final onboardingCompleted =
      prefs.getBool('onboardingCompleted') ?? false;

  runApp(
    ChangeNotifierProvider<ThemeController>.value(
      value: themeController,
      child: MyApp(
        themeController: themeController,
        onboardingCompleted: onboardingCompleted,
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.themeController,
    required this.onboardingCompleted,
  });

  final ThemeController themeController;
  final bool onboardingCompleted;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Evently',
      debugShowCheckedModeBanner: false,
      theme: Apptheme.lightTheme,
      darkTheme: Apptheme.darkTheme,
      themeMode: context.watch<ThemeController>().themeMode,
      routes: {
        LoginScreen.routeName: (_) => const LoginScreen(),
        RegisterScreen.routeName: (_) => const RegisterScreen(),
        HomeScreen.routeName: (_) => HomeScreen(
          themeController: themeController,
        ),
        OnboardingScreen.routeName: (_) => OnboardingScreen(
          themeController: themeController,
        ),
      },
      initialRoute: onboardingCompleted
          ? LoginScreen.routeName
          : OnboardingScreen.routeName,
    );
  }
}
