import 'package:inventory_management/domain/entities/purchase_item_entity.dart';
import 'package:inventory_management/data/models/product_model.dart';

class PurchaseItemModel extends PurchaseItemEntity {
  final int companyId;
  final int purchaseId;
  final double gstAmount;
  final double lineTotal;
  final DateTime createdAt;
  final DateTime updatedAt;
  final ProductModel product;

  PurchaseItemModel({
    required super.id,
    required this.companyId,
    required this.purchaseId,
    required super.productId,
    required super.quantity,
    required super.purchasePrice,
    required super.gstPercent,
    required this.gstAmount,
    required this.lineTotal,
    required this.createdAt,
    required this.updatedAt,
    required this.product,
  }) : super(productName: product.name, productSku: product.sku);

  factory PurchaseItemModel.fromJson(Map<String, dynamic> json) {
    final product = ProductModel.fromJson(json['Product']);
    return PurchaseItemModel(
      id: json['id'],
      companyId: json['companyId'],
      purchaseId: json['purchaseId'],
      productId: json['productId'],
      quantity: json['quantity'],
      purchasePrice: double.parse(json['purchasePrice'].toString()),
      gstPercent: double.parse(json['gstPercent'].toString()),
      gstAmount: double.parse(json['gstAmount'].toString()),
      lineTotal: double.parse(json['lineTotal'].toString()),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      product: product,
    );
  }

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'quantity': quantity,
    'purchasePrice': purchasePrice,
    'gstPercent': gstPercent,
  };
}
