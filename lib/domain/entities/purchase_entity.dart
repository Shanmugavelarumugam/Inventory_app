import 'package:equatable/equatable.dart';
import 'purchase_item_entity.dart';

class PurchaseEntity extends Equatable {
  final int id;
  final String invoiceNumber;
  final DateTime purchaseDate;
  final int supplierId;
  final String supplierName;
  final String supplierPhone;
  final String supplierEmail;
  final String supplierAddress;
  final String supplierGst;
  final double subtotal;
  final double gstAmount;
  final double discountAmount;
  final double totalAmount;
  final List<PurchaseItemEntity> items;

  const PurchaseEntity({
    required this.id,
    required this.invoiceNumber,
    required this.purchaseDate,
    required this.supplierId,
    required this.supplierName,
    required this.supplierPhone,
    required this.supplierEmail,
    required this.supplierAddress,
    required this.supplierGst,
    required this.subtotal,
    required this.gstAmount,
    required this.discountAmount,
    required this.totalAmount,
    required this.items,
  });

  @override
  List<Object?> get props => [id, invoiceNumber, totalAmount];
}
