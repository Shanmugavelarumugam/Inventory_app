import 'package:equatable/equatable.dart';
import 'package:inventory_management/data/models/product_model.dart';

class PurchaseItemModel extends Equatable {
  final int id;
  final int companyId;
  final int purchaseId;
  final int productId;
  final int quantity;
  final double purchasePrice;
  final double gstPercent;
  final double gstAmount;
  final double lineTotal;
  final DateTime createdAt;
  final DateTime updatedAt;
  final ProductModel product;

  const PurchaseItemModel({
    required this.id,
    required this.companyId,
    required this.purchaseId,
    required this.productId,
    required this.quantity,
    required this.purchasePrice,
    required this.gstPercent,
    required this.gstAmount,
    required this.lineTotal,
    required this.createdAt,
    required this.updatedAt,
    required this.product,
  });

  factory PurchaseItemModel.fromJson(Map<String, dynamic> json) =>
      PurchaseItemModel(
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
        product: ProductModel.fromJson(json['Product']),
      );

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'quantity': quantity,
    'purchasePrice': purchasePrice,
    'gstPercent': gstPercent,
  };

  @override
  List<Object?> get props => [id, productId, purchaseId];
}
