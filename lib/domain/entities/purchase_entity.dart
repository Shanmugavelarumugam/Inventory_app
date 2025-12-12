import 'package:equatable/equatable.dart';
import 'purchase_item_entity.dart';

class PurchaseEntity extends Equatable {
  final int id;
  final String invoiceNumber;
  final DateTime purchaseDate;
  final int supplierId;
  final String supplierName;
  final double totalAmount;
  final List<PurchaseItemEntity> items;

  const PurchaseEntity({
    required this.id,
    required this.invoiceNumber,
    required this.purchaseDate,
    required this.supplierId,
    required this.supplierName,
    required this.totalAmount,
    required this.items,
  });

  @override
  List<Object?> get props => [id, invoiceNumber];
}
