import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class Hairline extends StatelessWidget {
  const Hairline({super.key});

  @override
  Widget build(BuildContext context) =>
      const SizedBox(height: 1, child: ColoredBox(color: AppColors.outline));
}
