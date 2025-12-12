import 'package:equatable/equatable.dart';

class CategoryModel extends Equatable {
  final int id;
  final int companyId;
  final String name;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CategoryModel({
    required this.id,
    required this.companyId,
    required this.name,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    id: json['id'],
    companyId: json['companyId'],
    name: json['name'],
    description: json['description'],
    createdAt: DateTime.parse(json['createdAt']),
    updatedAt: DateTime.parse(json['updatedAt']),
  );

  @override
  List<Object?> get props => [id, companyId, name];
}

class ProductModel extends Equatable {
  final int id;
  final int companyId;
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
  final DateTime createdAt;
  final DateTime updatedAt;
  final CategoryModel? category;

  const ProductModel({
    required this.id,
    required this.companyId,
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
    required this.createdAt,
    required this.updatedAt,
    this.category,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'],
    companyId: json['companyId'],
    name: json['name'],
    sku: json['sku'],
    categoryId: json['categoryId'],
    purchasePrice: double.parse(json['purchasePrice'].toString()),
    salePrice: double.parse(json['salePrice'].toString()),
    gstPercent: double.parse(json['gstPercent'].toString()),
    stock: json['stock'],
    minStockLevel: json['minStockLevel'],
    unit: json['unit'],
    isActive: json['isActive'],
    createdAt: DateTime.parse(json['createdAt']),
    updatedAt: DateTime.parse(json['updatedAt']),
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

  @override
  List<Object?> get props => [id, name, sku, stock, purchasePrice, salePrice];
}
