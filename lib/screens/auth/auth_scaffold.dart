import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/round_icon_button.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.child,
    required this.footerLabel,
    required this.footerAction,
    required this.onFooterTap,
    this.showBack = true,
    this.banner,
  });

  final String title;
  final Widget child;
  final String footerLabel;
  final String footerAction;
  final VoidCallback onFooterTap;
  final bool showBack;
  final Widget? banner;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: ConstrainedBox(
              constraints:
                  BoxConstraints(minHeight: constraints.maxHeight - 48),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: showBack
                          ? RoundIconButton(
                              icon: Icons.arrow_back,
                              tooltip: 'Back',
                              onTap: () => Navigator.of(context).maybePop(),
                            )
                          : const SizedBox(height: 40),
                    ),
                    const SizedBox(height: 32),
                    Text(title, style: AppText.headlineLg),
                    if (banner != null) ...[
                      const SizedBox(height: 16),
                      banner!,
                    ],
                    const SizedBox(height: 32),
                    child,
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(top: 24),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(footerLabel, style: AppText.labelSm),
                          const SizedBox(width: 8),
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: onFooterTap,
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Text(
                                footerAction,
                                style: AppText.labelSm
                                    .copyWith(color: AppColors.primary),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DemoModeBanner extends StatelessWidget {
  const DemoModeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline,
              size: 16, color: AppColors.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Demo mode: Firebase is not configured, so any valid email '
              'and password will sign you in locally.',
              style: AppText.bodySm,
            ),
          ),
        ],
      ),
    );
  }
}

class FormError extends StatelessWidget {
  const FormError(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Text(
      message,
      style: AppText.bodySm.copyWith(color: AppColors.danger),
    );
  }
}
