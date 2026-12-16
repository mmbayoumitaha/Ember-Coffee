import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/utils/format.dart';
import '../../core/widgets/ember_button.dart';
import '../../core/widgets/ember_image.dart';
import '../../core/widgets/ember_snack.dart';
import '../../core/widgets/hairline.dart';
import '../../core/widgets/round_icon_button.dart';
import '../../providers/products_provider.dart';
import '../../providers/settings_provider.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductsProvider>();
    final items = provider.basket;
    final autoRenew = context.watch<SettingsProvider>().autoRenew;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.arrow_back,
                    tooltip: 'Back',
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 16),
                  Text('SUBSCRIPTION', style: AppText.headlineMd),
                ],
              ),
            ),
            const Hairline(),
            Expanded(
              child: items.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('NOTHING HERE YET', style: AppText.headlineMd),
                            const SizedBox(height: 8),
                            Text(
                              'Add a roast to start your subscription.',
                              style: AppText.bodyMd,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),
                            EmberButton(
                              label: 'BROWSE ROASTS',
                              onPressed: () => Navigator.of(context)
                                  .popUntil(
                                      (r) => r.settings.name == AppRoutes.home),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const Hairline(),
                      itemBuilder: (context, i) {
                        final item = items[i];
                        return Padding(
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
                                child: EmberImage(item.product.imageUrl),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.product.name.toUpperCase(),
                                      style: AppText.titleLg,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${item.product.weight} · ${item.product.priceLabel}',
                                      style: AppText.bodySm,
                                    ),
                                  ],
                                ),
                              ),
                              _QtyStepper(
                                quantity: item.quantity,
                                onChanged: (q) => context
                                    .read<ProductsProvider>()
                                    .setQuantity(item.product.id, q),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
            if (items.isNotEmpty) ...[
              const Hairline(),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('PER DELIVERY', style: AppText.labelMd),
                        Text(
                          Fmt.price(provider.basketTotal),
                          style: AppText.titleMd,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('AUTO RENEW', style: AppText.labelMd),
                        Text(autoRenew ? 'ON' : 'OFF',
                            style: AppText.labelMd
                                .copyWith(color: AppColors.primary)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    EmberButton(
                      label: 'CONFIRM SUBSCRIPTION',
                      onPressed: () => showEmberSnack(
                          context, 'Subscription saved on this device'),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _QtyStepper extends StatelessWidget {
  const _QtyStepper({required this.quantity, required this.onChanged});

  final int quantity;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget btn(IconData icon, VoidCallback onTap) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.outline),
            ),
            child: Icon(icon, size: 16, color: AppColors.onSurface),
          ),
        );

    return Row(
      children: [
        btn(quantity == 1 ? Icons.delete_outline : Icons.remove,
            () => onChanged(quantity - 1)),
        SizedBox(
          width: 28,
          child: Text('$quantity',
              textAlign: TextAlign.center, style: AppText.titleMd),
        ),
        btn(Icons.add, () => onChanged(quantity + 1)),
      ],
    );
  }
}
