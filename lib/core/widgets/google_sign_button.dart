import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

class GoogleSignButton extends StatelessWidget {
  const GoogleSignButton({
    super.key,
    required this.onPressed,
    this.loading = false,
    this.label = 'Continue with Google',
  });

  final VoidCallback? onPressed;
  final bool loading;
  final String label;

  @override
  Widget build(BuildContext context) {
    final bool disabled = onPressed == null || loading;

    return Opacity(
      opacity: onPressed == null && !loading ? 0.5 : 1,
      child: Material(
        color: Colors.transparent,
        shape: const StadiumBorder(
          side: BorderSide(color: AppColors.outline),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: disabled ? null : onPressed,
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: Image(
                      image: AssetImage('assets/images/google_g.png'),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                if (loading)
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.onSurface,
                    ),
                  )
                else
                  Text(
                    label.toUpperCase(),
                    style: AppText.labelLg.copyWith(color: AppColors.onSurface),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
