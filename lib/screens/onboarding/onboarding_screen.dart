import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../core/constants/images.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/ember_button.dart';
import '../../core/widgets/ember_image.dart';
import '../../providers/settings_provider.dart';

class _Slide {
  const _Slide(this.title, this.body, this.image);
  final String title;
  final String body;
  final String image;
}

const List<_Slide> _slides = [
  _Slide(
    'SMALL BATCH',
    'Single-origin lots roasted in micro-batches each Monday for peak sweetness and clarity.',
    EmberImages.onboardingBeans,
  ),
  _Slide(
    'PRECISION POUR',
    'Every bag ships with roast curves, water ratios, and grind guidance tailored to your brew method.',
    EmberImages.onboardingPour,
  ),
  _Slide(
    'ROASTED FRESH',
    'Set your cadence once. Pause, swap origins, or adjust bag count anytime with zero friction.',
    EmberImages.onboardingCup,
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _slides.length - 1;

  Future<void> _finish() async {
    await context.read<SettingsProvider>().markOnboardingSeen();
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  void _next() {
    if (_isLast) {
      _finish();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '0${_index + 1}',
                    style: AppText.labelMd.copyWith(
                      color: AppColors.primary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _finish,
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text('SKIP', style: AppText.labelMd),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _slides.length,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemBuilder: (_, i) => _SlideView(slide: _slides[i]),
                ),
              ),
              const SizedBox(height: 32),
              EmberButton(
                label: _isLast ? 'START BREWING' : 'NEXT',
                onPressed: _next,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  for (var i = 0; i < _slides.length; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _controller.animateToPage(
                          i,
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOut,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 120),
                            height: 4,
                            color: i == _index
                                ? AppColors.primary
                                : AppColors.outline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlideView extends StatelessWidget {
  const _SlideView({required this.slide});

  final _Slide slide;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Center(
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.outline),
                ),
                child: EmberImage(slide.image),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(slide.title, style: AppText.headlineLg),
        const SizedBox(height: 12),
        Text(slide.body, style: AppText.bodyMd),
      ],
    );
  }
}
