import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class EmberSwitch extends StatelessWidget {
  const EmberSwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      toggled: value,
      child: GestureDetector(
        onTap: () => onChanged(!value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          width: 44,
          height: 24,
          padding: const EdgeInsets.all(3),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          decoration: BoxDecoration(
            color: value ? AppColors.primary : AppColors.surface,
            border: Border.all(
              color: value ? AppColors.primary : AppColors.outline,
            ),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: value ? AppColors.onPrimary : AppColors.onSurfaceVariant,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
