import 'package:equatable/equatable.dart';

class LowStockModel extends Equatable {
  final int id;
  final String name;
  final int stock;
  final double purchasePrice;
  final double salePrice;
  final double stockValue;

  const LowStockModel({
    required this.id,
    required this.name,
    required this.stock,
    required this.purchasePrice,
    required this.salePrice,
    required this.stockValue,
  });

  factory LowStockModel.fromJson(Map<String, dynamic> json) => LowStockModel(
    id: json['id'],
    name: json['name'],
    stock: json['stock'],
    purchasePrice: double.parse(json['purchasePrice'].toString()),
    salePrice: double.parse(json['salePrice'].toString()),
    stockValue: double.parse(json['stockValue'].toString()),
  );

  @override
  List<Object?> get props => [id, name, stock];
}
