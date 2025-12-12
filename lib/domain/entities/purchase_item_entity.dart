import 'package:equatable/equatable.dart';

class PurchaseItemEntity extends Equatable {
  final int id;
  final int productId;
  final int quantity;
  final double purchasePrice;
  final double gstPercent;
  final String productName;

  const PurchaseItemEntity({
    required this.id,
    required this.productId,
    required this.quantity,
    required this.purchasePrice,
    required this.gstPercent,
    required this.productName,
  });

  @override
  List<Object?> get props => [id, productId];
}
