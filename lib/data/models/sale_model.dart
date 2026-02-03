import 'package:inventory_management/data/models/sale_item_model.dart';
import 'package:inventory_management/domain/entities/sale_entity.dart';

class SaleModel extends SaleEntity {
  const SaleModel({
    required super.id,
    required super.companyId,
    required super.billNo,
    required super.customerId,
    required super.saleDate,
    required super.subtotal,
    required super.gstAmount,
    required super.discountAmount,
    required super.totalAmount,
    required super.paymentMode,
    required super.paymentStatus,

    required super.createdAt,
    required super.updatedAt,
    super.items,
  });

  factory SaleModel.fromJson(Map<String, dynamic> json) {
    return SaleModel(
      id: json['id'] as int? ?? 0,
      companyId: json['companyId'] as int? ?? 0,
      billNo: json['billNo'] as String? ?? '',
      customerId: json['customerId'] as int? ?? 0,
      saleDate: json['saleDate'] as String? ?? '',
      subtotal: json['subtotal'] as String? ?? '0.00',
      gstAmount: json['gstAmount'] as String? ?? '0.00',
      discountAmount: json['discountAmount'] as String? ?? '0.00',
      totalAmount: json['totalAmount'] as String? ?? '0.00',
      paymentMode: json['paymentMode'] as String? ?? 'cash',
      paymentStatus: json['paymentStatus'] as String? ?? 'pending',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : DateTime.now(),

      items:
          (json['SaleItems'] as List<dynamic>?)
              ?.map((e) => SaleItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyId': companyId,
      'billNo': billNo,
      'customerId': customerId,
      'saleDate': saleDate,
      'subtotal': subtotal,
      'gstAmount': gstAmount,
      'discountAmount': discountAmount,
      'totalAmount': totalAmount,
      'paymentMode': paymentMode,
      'paymentStatus': paymentStatus,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),

      'SaleItems': items.map((e) => (e as SaleItemModel).toJson()).toList(),
    };
  }
}
