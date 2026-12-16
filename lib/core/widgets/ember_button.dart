import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

enum EmberButtonStyle { primary, outline, danger }

class EmberButton extends StatelessWidget {
  const EmberButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = EmberButtonStyle.primary,
    this.loading = false,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final EmberButtonStyle style;
  final bool loading;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final bool primary = style == EmberButtonStyle.primary;
    final Color fg = switch (style) {
      EmberButtonStyle.primary => AppColors.onPrimary,
      EmberButtonStyle.outline => AppColors.onSurface,
      EmberButtonStyle.danger => AppColors.danger,
    };
    final Color border = switch (style) {
      EmberButtonStyle.primary => AppColors.primary,
      EmberButtonStyle.outline => AppColors.outline,
      EmberButtonStyle.danger => AppColors.danger,
    };
    final bool disabled = onPressed == null || loading;

    return Opacity(
      opacity: onPressed == null && !loading ? 0.5 : 1,
      child: Material(
        color: primary ? AppColors.primary : Colors.transparent,
        shape: StadiumBorder(side: BorderSide(color: border)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: disabled ? null : onPressed,
          child: Container(
            constraints: BoxConstraints(minHeight: compact ? 32 : 48),
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 16 : 24,
              vertical: compact ? 4 : 12,
            ),
            alignment: Alignment.center,
            child: loading
                ? SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: fg,
                    ),
                  )
                : Text(
                    label.toUpperCase(),
                    style: (compact ? AppText.labelMd : AppText.labelLg)
                        .copyWith(color: fg),
                  ),
          ),
        ),
      ),
    );
  }
}
