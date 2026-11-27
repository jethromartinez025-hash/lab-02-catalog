import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import 'product_image.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  static const imageAspectRatio = 2.0;
  static const _contentPadding = 14.0;
  static const _textGap = 3.0;

  static double heightFor(
    BuildContext context,
    double width,
    List<Product> products,
  ) {
    final theme = Theme.of(context);
    final painter = TextPainter(
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    );
    final textWidth = width - 2 * _contentPadding;
    final titleStyle = _titleStyle(theme);
    final priceStyle = theme.textTheme.bodyMedium;
    var maxTextHeight = 0.0;

    double measure(String text, TextStyle? style) {
      painter.text = TextSpan(text: text, style: style);
      painter.layout(maxWidth: textWidth);
      return painter.height;
    }

    for (final product in products) {
      final titleHeight = measure(product.name, titleStyle);
      final priceHeight = measure(product.formattedPrice, priceStyle);
      maxTextHeight = math.max(maxTextHeight, titleHeight + priceHeight);
    }
    painter.dispose();

    return width / imageAspectRatio +
        2 * _contentPadding +
        _textGap +
        maxTextHeight.ceilToDouble();
  }

  static TextStyle? _titleStyle(ThemeData theme) =>
      theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surfaceContainerLow,
      shadowColor: colors.shadow,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Ink(
              color: colors.surfaceContainerHigh,
              child: AspectRatio(
                aspectRatio: imageAspectRatio,
                child: ProductImage(product: product),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(_contentPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: _titleStyle(theme)),
                  const SizedBox(height: _textGap),
                  Text(
                    product.formattedPrice,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
