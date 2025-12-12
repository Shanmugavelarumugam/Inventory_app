import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int id;
  final String name;
  final String sku;
  final int categoryId;
  final double purchasePrice;
  final double salePrice;
  final double gstPercent;
  final int stock;
  final int minStockLevel;
  final String unit;
  final bool isActive;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.sku,
    required this.categoryId,
    required this.purchasePrice,
    required this.salePrice,
    required this.gstPercent,
    required this.stock,
    required this.minStockLevel,
    required this.unit,
    required this.isActive,
  });

  @override
  List<Object?> get props => [id, name, sku, stock];
}
