import 'package:inventory_management/domain/entities/sale_item_entity.dart';

class SaleEntity {
  final int id;
  final int companyId;
  final String billNo;
  final int customerId;
  final String saleDate;
  final String subtotal;
  final String gstAmount;
  final String discountAmount;
  final String totalAmount;
  final String paymentMode;
  final String paymentStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<SaleItemEntity> items;

  const SaleEntity({
    required this.id,
    required this.companyId,
    required this.billNo,
    required this.customerId,
    required this.saleDate,
    required this.subtotal,
    required this.gstAmount,
    required this.discountAmount,
    required this.totalAmount,
    required this.paymentMode,
    required this.paymentStatus,
    required this.createdAt,

    required this.updatedAt,
    this.items = const [],
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SaleEntity &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          billNo == other.billNo;

  @override
  int get hashCode => id.hashCode ^ billNo.hashCode;
}
