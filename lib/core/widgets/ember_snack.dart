import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

void showEmberSnack(
  BuildContext context,
  String message, {
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.surface,
        elevation: 0,
        margin: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.outline),
        ),
        content: Text(
          message.toUpperCase(),
          style: AppText.labelMd.copyWith(color: AppColors.onSurface),
        ),
        action: actionLabel == null
            ? null
            : SnackBarAction(
                label: actionLabel.toUpperCase(),
                textColor: AppColors.primary,
                onPressed: onAction ?? () {},
              ),
      ),
    );
}
