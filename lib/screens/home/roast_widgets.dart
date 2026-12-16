import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/ember_button.dart';
import '../../core/widgets/ember_image.dart';
import '../../core/widgets/ember_tag.dart';
import '../../core/widgets/hairline.dart';
import '../../data/models/product.dart';

class FeaturedRoastCard extends StatelessWidget {
  const FeaturedRoastCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAdd,
  });

  final Product product;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Stack(
              children: [
                AspectRatio(
                  aspectRatio: 4 / 3,
                  child: EmberImage(product.imageUrl),
                ),
                const Positioned(
                  top: 12,
                  left: 12,
                  child: EmberTag('ROAST OF THE WEEK'),
                ),
              ],
            ),
          ),
          const Hairline(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: onTap,
                  child: Text(product.name.toUpperCase(),
                      style: AppText.headlineMd),
                ),
                const SizedBox(height: 4),
                Text(product.originLine, style: AppText.bodySm),
                const SizedBox(height: 12),
                const Hairline(),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      product.priceLabel,
                      style: AppText.titleMd.copyWith(
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    EmberButton(label: 'ADD', compact: true, onPressed: onAdd),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RoastTile extends StatelessWidget {
  const RoastTile({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outline),
              ),
              child: EmberImage(product.imageUrl),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name.toUpperCase(),
                    style: AppText.titleLg,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.tastingLine,
                    style: AppText.bodySm,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Text(
              product.priceLabel,
              style: AppText.titleMd.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RoastList extends StatelessWidget {
  const RoastList({super.key, required this.products, required this.onTap});

  final List<Product> products;
  final ValueChanged<Product> onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Hairline(),
        for (var i = 0; i < products.length; i++) ...[
          if (i > 0) const Hairline(),
          RoastTile(product: products[i], onTap: () => onTap(products[i])),
        ],
        const Hairline(),
      ],
    );
  }
}
