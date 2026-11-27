import 'package:material_ui/material_ui.dart';

import '../models/product.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      product.imagePath,
      semanticLabel: 'Photo of ${product.name}',
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
    );
  }
}
