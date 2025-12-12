import 'package:inventory_management/domain/repositories/supplier_repository.dart';

class DeleteSupplierUseCase {
  final SupplierRepository repository;

  DeleteSupplierUseCase({required this.repository});

  Future<void> call(int id) async {
    return await repository.deleteSupplier(id);
  }
}
