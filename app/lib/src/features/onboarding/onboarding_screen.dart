import 'package:material_ui/material_ui.dart';

import 'onboarding_step.dart';
import 'onboarding_step_view.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    required this.onFinish,
    this.onSkipToDemo,
    super.key,
  });

  final VoidCallback onFinish;
  final VoidCallback? onSkipToDemo;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  static const List<OnboardingStep> _steps = [
    OnboardingStep(
      title: 'Czyste powietrze, lepsze skupienie',
      description: 'Niewidoczny wzrost poziomu CO₂ w pokoju po cichu odbiera energię i motywację. Social Paradox czuwa, aby Twoja głowa była zawsze jasna.',
      svgAssetPath: 'assets/images/onboarding/step_1.svg',
      primaryActionLabel: 'Dalej',
      secondaryActionLabel: 'Pomiń do Demo',
    ),
    OnboardingStep(
      title: 'Dyskretna troska bez tabelek',
      description: 'Sensor czuwa w tle i podpowiada tylko wtedy, gdy prosta czynność realnie poprawi Twoje samopoczucie. Zero zbędnych powiadomień.',
      svgAssetPath: 'assets/images/onboarding/step_2.svg',
      primaryActionLabel: 'Dalej',
    ),
    OnboardingStep(
      title: 'Krótko na oścież, zamiast wiecznego uchyłu',
      description: 'Szybkie wietrzenie wymienia 100% powietrza w kilka minut, a ściany i meble zachowują ciepło. Koniec z wyziębianiem pokoju zimą.',
      svgAssetPath: 'assets/images/onboarding/step_3.svg',
      primaryActionLabel: 'Dalej',
    ),
    OnboardingStep(
      title: 'Wszystko gotowe. Zacznijmy oddychać lepiej.',
      description: 'Upewnij się, że sensor wysyła dane do sieci, albo wejdź w tryb symulacji i sprawdź aplikację od razu.',
      svgAssetPath: 'assets/images/onboarding/step_4.svg',
      primaryActionLabel: 'Połącz przez sieć',
      secondaryActionLabel: 'Sprawdź tryb demo',
    ),
  ];

  static const _backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFDDF5F4),
      Color(0xFFF5F7FF),
      Color(0xFFDEFAF2),
      Color(0xFFF9FAFF),
    ],
    stops: [0, 0.42, 0.76, 1],
  );

  static const pageDuration = Duration(milliseconds: 280);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handlePrimaryAction() {
    if (_currentIndex == _steps.length - 1) {
      widget.onFinish();
      return;
    }

    _pageController.nextPage(
      duration: pageDuration,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: _currentIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _currentIndex > 0 && _pageController.hasClients) {
          _pageController.previousPage(
            duration: pageDuration,
            curve: Curves.easeOutCubic,
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: DecoratedBox(
          decoration: const BoxDecoration(gradient: _backgroundGradient),
          child: SafeArea(
            child: PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _steps.length,
              onPageChanged: (index) => setState(() => _currentIndex = index),
              itemBuilder: (context, index) {
                return OnboardingStepView(
                  step: _steps[index],
                  onPrimaryAction: _handlePrimaryAction,
                  onSecondaryAction: index == _steps.length - 1
                      ? () {}
                      : index == 0
                      ? widget.onSkipToDemo
                      : null,
                  onBack: index > 0
                      ? () => _pageController.previousPage(
                          duration: pageDuration,
                          curve: Curves.easeOutCubic,
                        )
                      : null,
                  secondaryActionOutlined: index == _steps.length - 1,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
