import 'package:inventory_management/domain/entities/supplier_entity.dart';
import 'package:inventory_management/domain/repositories/supplier_repository.dart';

class CreateSupplierUseCase {
  final SupplierRepository repository;

  CreateSupplierUseCase({required this.repository});

  Future<SupplierEntity> call({
    required String name,
    required String phone,
    required String email,
    required String address,
    required String gstNumber,
  }) async {
    // Create a new supplier entity with default values
    final supplier = SupplierEntity(
      id: 0, // Will be set by server
      companyId: 0, // Will be set by server
      name: name,
      phone: phone,
      email: email,
      address: address,
      gstNumber: gstNumber,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return await repository.createSupplier(supplier);
  }
}
