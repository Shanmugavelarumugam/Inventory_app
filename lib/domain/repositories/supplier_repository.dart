import 'package:inventory_management/domain/entities/supplier_entity.dart';

abstract class SupplierRepository {
  Future<List<SupplierEntity>> getAllSuppliers();
  Future<SupplierEntity> getSupplierById(int id);
  Future<SupplierEntity> createSupplier(SupplierEntity supplier);
  Future<SupplierEntity> updateSupplier(int id, SupplierEntity supplier);
  Future<void> deleteSupplier(int id);
}
