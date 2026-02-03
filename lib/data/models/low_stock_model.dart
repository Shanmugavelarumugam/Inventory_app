import 'package:inventory_management/domain/entities/low_stock_entity.dart';

class LowStockModel extends LowStockEntity {
  const LowStockModel({
    required super.id,
    required super.name,
    required super.stock,
    required super.purchasePrice,
    required super.salePrice,
    required super.stockValue,
  });

  factory LowStockModel.fromJson(Map<String, dynamic> json) => LowStockModel(
    id: json['id'],
    name: json['name'],
    stock: json['stock'],
    purchasePrice: double.parse(json['purchasePrice'].toString()),
    salePrice: double.parse(json['salePrice'].toString()),
    stockValue: double.parse(json['stockValue'].toString()),
  );
}
