import 'package:inventory_management/domain/entities/supplier_entity.dart';
import 'package:inventory_management/domain/repositories/supplier_repository.dart';

class GetSupplierByIdUseCase {
  final SupplierRepository repository;

  GetSupplierByIdUseCase({required this.repository});

  Future<SupplierEntity> call(int id) async {
    return await repository.getSupplierById(id);
  }
}
