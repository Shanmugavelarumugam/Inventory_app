import 'package:inventory_management/domain/entities/supplier_entity.dart';

class SupplierModel extends SupplierEntity {
  const SupplierModel({
    required super.id,
    required super.companyId,
    required super.name,
    required super.phone,
    required super.email,
    required super.address,
    required super.gstNumber,
    required super.createdAt,
    required super.updatedAt,
  });

  factory SupplierModel.fromJson(Map<String, dynamic> json) {
    return SupplierModel(
      id: json['id'] as int,
      companyId: json['companyId'] as int,
      name: json['name'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      address: json['address'] as String,
      gstNumber: json['gstNumber'] as String,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyId': companyId,
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'gstNumber': gstNumber,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  SupplierEntity toEntity() {
    return SupplierEntity(
      id: id,
      companyId: companyId,
      name: name,
      phone: phone,
      email: email,
      address: address,
      gstNumber: gstNumber,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  // For creating new supplier
  Map<String, dynamic> toCreateJson() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'gstNumber': gstNumber,
    };
  }

  // For updating supplier
  Map<String, dynamic> toUpdateJson() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'gstNumber': gstNumber,
    };
  }
}
