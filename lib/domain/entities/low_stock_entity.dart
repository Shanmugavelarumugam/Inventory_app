import 'package:equatable/equatable.dart';

class LowStockEntity extends Equatable {
  final int id;
  final String name;
  final int stock;
  final double purchasePrice;
  final double salePrice;
  final double stockValue;

  const LowStockEntity({
    required this.id,
    required this.name,
    required this.stock,
    required this.purchasePrice,
    required this.salePrice,
    required this.stockValue,
  });

  @override
  List<Object?> get props => [id, name, stock];
}
