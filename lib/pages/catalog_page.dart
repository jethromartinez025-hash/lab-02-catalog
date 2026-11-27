import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/sample_products.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/product_tile.dart';
import 'product_detail_page.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  static const _wideGrid = 840.0;
  static const _narrowGrid = 600.0;
  static const _maxContentWidth = 1140.0;
  static const _gridGap = 16.0;

  double _horizontalGutter(double width) {
    final minimum = width < _narrowGrid ? 20.0 : 32.0;
    return math.max(minimum, (width - _maxContentWidth) / 2);
  }

  void _openProduct(BuildContext context, Product product) {
    Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => ProductDetailPage(product: product)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final toolbarGutter = _horizontalGutter(MediaQuery.sizeOf(context).width);
    final textScaler = MediaQuery.textScalerOf(context);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: math.max(68, 2 * textScaler.scale(24) + 8),
        titleSpacing: toolbarGutter,
        actionsPadding: EdgeInsets.only(right: toolbarGutter),
        shape: Border(bottom: BorderSide(color: colors.outlineVariant)),
        title: Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Padding(
                padding: const EdgeInsets.all(9),
                child: Icon(
                  Icons.coffee,
                  size: 20,
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text('Timpla Coffee', style: theme.textTheme.titleMedium),
            ),
          ],
        ),
        actions: [
          IconButton.filledTonal(
            style: IconButton.styleFrom(minimumSize: const Size.square(48)),
            tooltip: isDarkMode
                ? 'Switch to light mode'
                : 'Switch to dark mode',
            onPressed: onToggleTheme,
            icon: Icon(
              isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final gutter = _horizontalGutter(width);
            final useList = width < _narrowGrid;
            final contentPadding = EdgeInsets.fromLTRB(gutter, 0, gutter, 24);
            final columns = width < _wideGrid ? 2 : 3;
            final cardWidth =
                (width - 2 * gutter - (columns - 1) * _gridGap) / columns;

            return NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) => [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      gutter,
                      useList ? 24 : 32,
                      gutter,
                      22,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Café menu',
                          style: useList
                              ? theme.textTheme.headlineLarge
                              : theme.textTheme.displaySmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Coffee, cold drinks and pastries',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              body: useList
                  ? ListView.builder(
                      padding: contentPadding,
                      itemCount: sampleProducts.length,
                      itemBuilder: (context, index) {
                        final product = sampleProducts[index];
                        return ProductTile(
                          product: product,
                          onTap: () => _openProduct(context, product),
                        );
                      },
                    )
                  : GridView.builder(
                      padding: contentPadding,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        mainAxisSpacing: _gridGap,
                        crossAxisSpacing: _gridGap,
                        mainAxisExtent: ProductCard.heightFor(
                          context,
                          cardWidth,
                          sampleProducts,
                        ),
                      ),
                      itemCount: sampleProducts.length,
                      itemBuilder: (context, index) {
                        final product = sampleProducts[index];
                        return ProductCard(
                          product: product,
                          onTap: () => _openProduct(context, product),
                        );
                      },
                    ),
            );
          },
        ),
      ),
    );
  }
}
