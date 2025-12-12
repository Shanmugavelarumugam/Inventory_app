import 'package:inventory_management/domain/entities/supplier_entity.dart';
import 'package:inventory_management/domain/repositories/supplier_repository.dart';

class GetAllSuppliersUseCase {
  final SupplierRepository repository;

  GetAllSuppliersUseCase({required this.repository});

  Future<List<SupplierEntity>> call() async {
    return await repository.getAllSuppliers();
  }
}
