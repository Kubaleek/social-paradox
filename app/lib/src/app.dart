import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'features/onboarding/onboarding_screen.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  bool _onboardingCompleted = false;

  void _finishOnboarding() {
    setState(() => _onboardingCompleted = true);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Inter',
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D9488)),
        ),
        home: _onboardingCompleted
            ? Scaffold(
                body: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          setState(() => _onboardingCompleted = false);
                        },
                        child: const Text('Pokaż onboarding ponownie'),
                      ),
                    ],
                  ),
                ),
              )
            : OnboardingScreen(
                onFinish: _finishOnboarding,
                onSkipToDemo: _finishOnboarding,
              ),
      ),
    );
  }
}
