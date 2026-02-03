import 'package:inventory_management/domain/entities/sale_item_entity.dart';

class SaleItemModel extends SaleItemEntity {
  const SaleItemModel({
    required super.id,
    required super.saleId,
    required super.productId,
    required super.productName,
    required super.quantity,
    required super.unitPrice,
    required super.subtotal,
    required super.gstAmount,
    required super.totalAmount,
  });

  factory SaleItemModel.fromJson(Map<String, dynamic> json) {
    return SaleItemModel(
      id: json['id'] as int? ?? 0,
      saleId: json['saleId'] as int? ?? 0,
      productId: json['productId'] as int? ?? 0,
      productName: json['Product'] != null
          ? (json['Product']['name'] as String? ?? 'Unknown Product')
          : (json['productName'] as String? ?? 'Unknown Product'),
      quantity: json['quantity'] as int? ?? 0,
      unitPrice: double.tryParse(json['unitPrice'].toString()) ?? 0.0,
      subtotal: double.tryParse(json['subtotal'].toString()) ?? 0.0,
      gstAmount: double.tryParse(json['gstAmount'].toString()) ?? 0.0,
      totalAmount: double.tryParse(json['totalAmount'].toString()) ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'saleId': saleId,
      'productId': productId,
      'productName': productName,
      'quantity': quantity,
      'unitPrice': unitPrice.toString(),
      'subtotal': subtotal.toString(),
      'gstAmount': gstAmount.toString(),
      'totalAmount': totalAmount.toString(),
    };
  }
}
