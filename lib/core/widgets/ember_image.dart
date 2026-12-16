import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class EmberImage extends StatelessWidget {
  const EmberImage(this.source, {super.key, this.fit = BoxFit.cover});

  final String source;
  final BoxFit fit;

  Widget _placeholder({bool loading = false}) => Container(
        color: AppColors.surface,
        alignment: Alignment.center,
        child: loading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primary,
                ),
              )
            : const Icon(Icons.coffee_outlined,
                color: AppColors.onSurfaceVariant),
      );

  @override
  Widget build(BuildContext context) {
    if (source.startsWith('assets/')) {
      return Image.asset(
        source,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    }
    return Image.network(
      source,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : _placeholder(loading: true),
      errorBuilder: (_, __, ___) => _placeholder(),
    );
  }
}
