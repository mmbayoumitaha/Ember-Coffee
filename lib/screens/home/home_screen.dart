import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/ember_snack.dart';
import '../../core/widgets/ember_text_field.dart';
import '../../core/widgets/hairline.dart';
import '../../core/widgets/initials_avatar.dart';
import '../../data/models/product.dart';
import '../../providers/auth_provider.dart';
import '../../providers/products_provider.dart';
import 'roast_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _query = TextEditingController();
  bool _searching = false;
  bool _showAll = false;

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _searching = !_searching;
      if (!_searching) _query.clear();
    });
  }

  void _openProduct(Product p) =>
      Navigator.of(context).pushNamed(AppRoutes.product, arguments: p.id);

  void _add(Product p) {
    context.read<ProductsProvider>().add(p.id);
    showEmberSnack(
      context,
      'Added to subscription',
      actionLabel: 'View',
      onAction: () => Navigator.of(context).pushNamed(AppRoutes.subscription),
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductsProvider>();
    final user = context.watch<AuthProvider>().user;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                children: [
                  Text('EMBER', style: AppText.titleLg),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Search roasts',
                    visualDensity: VisualDensity.compact,
                    onPressed: _toggleSearch,
                    icon: Icon(
                      _searching ? Icons.close : Icons.search,
                      size: 20,
                      color:
                          _searching ? AppColors.primary : AppColors.onSurface,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () =>
                        Navigator.of(context).pushNamed(AppRoutes.settings),
                    child: InitialsAvatar(name: user?.name ?? '', size: 32),
                  ),
                ],
              ),
            ),
            const Hairline(),
            Expanded(
              child: _searching
                  ? _buildSearch(products)
                  : _buildBrowse(products),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBrowse(ProductsProvider products) {
    final featured = products.featured;
    final list = _showAll ? products.all : products.others.take(4).toList();

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      children: [
        if (featured != null) ...[
          Text('THIS WEEK', style: AppText.labelMd),
          const SizedBox(height: 12),
          FeaturedRoastCard(
            product: featured,
            onTap: () => _openProduct(featured),
            onAdd: () => _add(featured),
          ),
          const SizedBox(height: 32),
        ],
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('ALL ROASTS', style: AppText.labelMd),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => _showAll = !_showAll),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Text(_showAll ? 'SHOW LESS' : 'SEE ALL',
                    style: AppText.labelSm),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        RoastList(products: list, onTap: _openProduct),
      ],
    );
  }

  Widget _buildSearch(ProductsProvider products) {
    final results = products.search(_query.text);
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      children: [
        EmberTextField(
          controller: _query,
          hint: 'Search by name, origin or tasting note',
          prefixIcon: Icons.search,
          autofocus: true,
          textInputAction: TextInputAction.search,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 24),
        Text(
          '${results.length} ${results.length == 1 ? 'ROAST' : 'ROASTS'}',
          style: AppText.labelMd,
        ),
        const SizedBox(height: 8),
        if (results.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 32),
            child: Center(
              child: Text('NO ROASTS FOUND', style: AppText.labelMd),
            ),
          )
        else
          RoastList(products: results, onTap: _openProduct),
      ],
    );
  }
}
