import 'package:flutter/foundation.dart';

@immutable
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.imagePath,
    required this.description,
  });

  final String id;
  final String name;
  final double price;
  final String category;
  final String imagePath;
  final String description;

  String get formattedPrice => '₱${price.toStringAsFixed(2)}';
}
