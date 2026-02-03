import 'package:inventory_management/domain/entities/category_entity.dart';
import 'package:inventory_management/domain/entities/product_entity.dart';

class CategoryModel extends CategoryEntity {
  const CategoryModel({
    required super.id,
    required super.companyId,
    required super.name,
    required super.description,
    required super.createdAt,
    required super.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    id: json['id'],
    companyId: json['companyId'],
    name: json['name'],
    description: json['description'],
    createdAt: DateTime.parse(json['createdAt']),
    updatedAt: DateTime.parse(json['updatedAt']),
  );
}

class ProductModel extends ProductEntity {
  final DateTime createdAt;
  final DateTime updatedAt;
  final CategoryModel? category;

  const ProductModel({
    required super.id,

    required super.name,
    required super.sku,
    required super.categoryId,
    required super.purchasePrice,
    required super.salePrice,
    required super.gstPercent,
    required super.stock,
    required super.minStockLevel,
    required super.unit,
    required super.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.category,
    required this.companyId,
  });

  // Re-declare extensions fields
  final int companyId;

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] as int? ?? 0,
    companyId: json['companyId'] as int? ?? 0,
    name: json['name'] as String? ?? '',
    sku: json['sku'] as String? ?? '',
    categoryId: json['categoryId'] as int? ?? 0,
    purchasePrice: json['purchasePrice'] != null
        ? double.parse(json['purchasePrice'].toString())
        : 0.0,
    salePrice: json['salePrice'] != null
        ? double.parse(json['salePrice'].toString())
        : 0.0,
    gstPercent: json['gstPercent'] != null
        ? double.parse(json['gstPercent'].toString())
        : 0.0,
    stock: json['stock'] as int? ?? 0,
    minStockLevel: json['minStockLevel'] as int? ?? 0,
    unit: json['unit'] as String? ?? '',
    isActive: json['isActive'] as bool? ?? true,
    createdAt: json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : DateTime.now(),
    updatedAt: json['updatedAt'] != null
        ? DateTime.parse(json['updatedAt'])
        : DateTime.now(),
    category: json['Category'] != null
        ? CategoryModel.fromJson(json['Category'])
        : null,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'sku': sku,
    'categoryId': categoryId,
    'purchasePrice': purchasePrice,
    'salePrice': salePrice,
    'gstPercent': gstPercent,
    'stock': stock,
    'minStockLevel': minStockLevel,
    'unit': unit,
    'isActive': isActive,
  };
}
