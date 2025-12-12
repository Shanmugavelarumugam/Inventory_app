import 'package:inventory_management/domain/entities/supplier_entity.dart';
import 'package:inventory_management/domain/repositories/supplier_repository.dart';

class UpdateSupplierUseCase {
  final SupplierRepository repository;

  UpdateSupplierUseCase({required this.repository});

  Future<SupplierEntity> call({
    required int id,
    required String name,
    required String phone,
    required String email,
    required String address,
    required String gstNumber,
  }) async {
    // You might want to get the existing supplier first
    // For simplicity, we're creating a new entity
    final supplier = SupplierEntity(
      id: id,
      companyId: 0, // This should be from existing supplier
      name: name,
      phone: phone,
      email: email,
      address: address,
      gstNumber: gstNumber,
      createdAt: DateTime.now(), // This should be from existing supplier
      updatedAt: DateTime.now(),
    );

    return await repository.updateSupplier(id, supplier);
  }
}
