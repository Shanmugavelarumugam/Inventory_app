import 'package:equatable/equatable.dart';
import 'package:inventory_management/data/models/purchase_item_model.dart';
import 'package:inventory_management/data/models/supplier_model.dart';

class PurchaseModel extends Equatable {
  final int id;
  final int companyId;
  final int supplierId;
  final String invoiceNumber;
  final DateTime purchaseDate;
  final double subtotal;
  final double gstAmount;
  final double discountAmount;
  final double totalAmount;
  final DateTime createdAt;
  final DateTime updatedAt;
  final SupplierModel supplier;
  final List<PurchaseItemModel> items;

  const PurchaseModel({
    required this.id,
    required this.companyId,
    required this.supplierId,
    required this.invoiceNumber,
    required this.purchaseDate,
    required this.subtotal,
    required this.gstAmount,
    required this.discountAmount,
    required this.totalAmount,
    required this.createdAt,
    required this.updatedAt,
    required this.supplier,
    required this.items,
  });

  factory PurchaseModel.fromJson(Map<String, dynamic> json) => PurchaseModel(
    id: json['id'],
    companyId: json['companyId'],
    supplierId: json['supplierId'],
    invoiceNumber: json['invoiceNumber'],
    purchaseDate: DateTime.parse(json['purchaseDate']),
    subtotal: double.parse(json['subtotal'].toString()),
    gstAmount: double.parse(json['gstAmount'].toString()),
    discountAmount: double.parse(json['discountAmount'].toString()),
    totalAmount: double.parse(json['totalAmount'].toString()),
    createdAt: DateTime.parse(json['createdAt']),
    updatedAt: DateTime.parse(json['updatedAt']),
    supplier: SupplierModel.fromJson(json['Supplier']),
    items:
        (json['items'] as List<dynamic>?)
            ?.map((x) => PurchaseItemModel.fromJson(x as Map<String, dynamic>))
            .toList() ??
        [],
  );

  Map<String, dynamic> toJson() => {
    'supplierId': supplierId,
    'purchaseDate': purchaseDate.toIso8601String().split('T')[0],
    'discountAmount': discountAmount,
    'items': items.map((item) => item.toJson()).toList(),
  };

  @override
  List<Object?> get props => [id, invoiceNumber, purchaseDate];
}
