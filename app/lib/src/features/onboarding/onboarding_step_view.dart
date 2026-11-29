import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'onboarding_step.dart';

class OnboardingStepView extends StatelessWidget {
  const OnboardingStepView({
    required this.step,
    required this.onPrimaryAction,
    this.onSecondaryAction,
    this.onBack,
    this.secondaryActionOutlined = false,
    super.key,
  });

  final OnboardingStep step;
  final VoidCallback onPrimaryAction;
  final VoidCallback? onSecondaryAction;
  final VoidCallback? onBack;
  final bool secondaryActionOutlined;

  static const _buttonColor = Color(0xFF0D9488);
  static const _titleColor = Color(0xFF151C25);
  static const _bodyColor = Color(0xFF3D4948);
  static const _mutedColor = Color(0xFF6D7A78);

  @override
  Widget build(BuildContext context) {
    final mediaSize = MediaQuery.sizeOf(context);
    final compact = mediaSize.height < 720;
    final horizontalPadding = mediaSize.width < 380 ? 24.0 : 32.0;

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: MediaQuery.textScalerOf(context)
            .clamp(minScaleFactor: 1, maxScaleFactor: 1.15),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          compact ? 30 : 44,
          horizontalPadding,
          compact ? 20 : 28,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final artworkHeight = (constraints.maxHeight * 0.34).clamp(
              190.0,
              340.0,
            );

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SizedBox(
                              height: artworkHeight,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  SvgPicture.asset(
                                    step.svgAssetPath,
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: compact ? 10 : 16),
                            Text(
                              step.title,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: compact ? 23 : 27,
                                fontWeight: FontWeight.w700,
                                height: 1.25,
                                letterSpacing: -0.45,
                                color: _titleColor,
                              ),
                            ),
                            SizedBox(height: compact ? 10 : 14),
                            Text(
                              step.description,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: compact ? 15 : 18,
                                fontWeight: FontWeight.w400,
                                height: 1.52,
                                color: _bodyColor,
                              ),
                            ),
                            SizedBox(height: compact ? 16 : 24),
                          ],
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: onPrimaryAction,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _buttonColor,
                        foregroundColor: Colors.white,
                        minimumSize: Size.fromHeight(compact ? 58 : 68),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            step.primaryActionLabel,
                            style: TextStyle(
                              fontSize: compact ? 16 : 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: compact ? 20 : 22,
                          ),
                        ],
                      ),
                    ),
                    if (step.secondaryActionLabel != null &&
                        onSecondaryAction != null)
                      Padding(
                        padding: EdgeInsets.only(
                          top: secondaryActionOutlined
                              ? (compact ? 12 : 16)
                              : (compact ? 2 : 6),
                        ),
                        child: Center(
                          child: secondaryActionOutlined
                              ? OutlinedButton(
                                  onPressed: onSecondaryAction,
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.black,
                                    backgroundColor: Colors.white,
                                    minimumSize: Size.fromHeight(
                                      compact ? 48 : 54,
                                    ),
                                    side: const BorderSide(
                                      color: Color(0xFFD9E2F0),
                                    ),
                                    shape: const StadiumBorder(),
                                  ),
                                  child: _secondaryLabel(compact),
                                )
                              : TextButton(
                                  onPressed: onSecondaryAction,
                                  style: TextButton.styleFrom(
                                    foregroundColor: _mutedColor,
                                    minimumSize: Size.fromHeight(
                                      compact ? 40 : 46,
                                    ),
                                  ),
                                  child: _secondaryLabel(compact),
                                ),
                        ),
                      ),
                    if (onBack != null)
                      Padding(
                        padding: EdgeInsets.only(top: compact ? 2 : 4),
                        child: TextButton(
                          onPressed: onBack,
                          style: TextButton.styleFrom(
                            foregroundColor: _mutedColor,
                            minimumSize: Size.fromHeight(compact ? 40 : 44),
                          ),
                          child: Text(
                            'Wróć',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: compact ? 13 : 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _secondaryLabel(bool compact) {
    return Text(
      step.secondaryActionLabel!,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: compact ? 13 : 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
