import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/ember_button.dart';
import '../../core/widgets/ember_image.dart';
import '../../core/widgets/ember_snack.dart';
import '../../core/widgets/ember_tag.dart';
import '../../core/widgets/hairline.dart';
import '../../core/widgets/round_icon_button.dart';
import '../../data/models/product.dart';
import '../../providers/products_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductsProvider>();
    final Product? product = provider.byId(productId);

    if (product == null) {
      return Scaffold(
        body: Center(child: Text('ROAST NOT FOUND', style: AppText.labelMd)),
      );
    }

    final isFav = provider.isFavorite(product.id);

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Stack(
                    children: [
                      AspectRatio(
                        aspectRatio: 1,
                        child: EmberImage(product.imageUrl),
                      ),
                      Positioned.fill(
                        child: SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  RoundIconButton(
                                    icon: Icons.arrow_back,
                                    tooltip: 'Back',
                                    onTap: () => Navigator.of(context).pop(),
                                  ),
                                  RoundIconButton(
                                    icon: isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFav
                                        ? AppColors.primary
                                        : AppColors.onSurface,
                                    tooltip: 'Favorite',
                                    onTap: () => context
                                        .read<ProductsProvider>()
                                        .toggleFavorite(product.id),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Hairline(),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EmberTag('${product.roast} roast'),
                        const SizedBox(height: 12),
                        Text(product.name.toUpperCase(),
                            style: AppText.headlineLg),
                        const SizedBox(height: 12),
                        Text(product.elevationLine, style: AppText.bodySm),
                        const SizedBox(height: 12),
                        Text(
                          '${product.priceLabel} · ${product.weight} Whole Bean',
                          style: AppText.titleMd.copyWith(
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(product.description, style: AppText.bodyMd),
                        const SizedBox(height: 24),
                        const Hairline(),
                        _SpecRow('ROAST LEVEL', product.roast),
                        const Hairline(),
                        _SpecRow('PROCESS', product.process),
                        const Hairline(),
                        _SpecRow('NOTES', product.notes.join(', ')),
                        const Hairline(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Hairline(),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
              child: EmberButton(
                label: 'ADD TO SUBSCRIPTION',
                onPressed: () {
                  context.read<ProductsProvider>().add(product.id);
                  showEmberSnack(
                    context,
                    'Added to subscription',
                    actionLabel: 'View',
                    onAction: () => Navigator.of(context)
                        .pushNamed(AppRoutes.subscription),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  const _SpecRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppText.labelMd),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: AppText.bodyMd.copyWith(color: AppColors.onSurface),
            ),
          ),
        ],
      ),
    );
  }
}
