import 'package:inventory_management/data/datasources/remote/supplier_remote_datasource.dart';
import 'package:inventory_management/data/models/supplier_model.dart';
import 'package:inventory_management/domain/entities/supplier_entity.dart';
import 'package:inventory_management/domain/repositories/supplier_repository.dart';

class SupplierRepositoryImpl implements SupplierRepository {
  final SupplierRemoteDataSource remoteDataSource;

  SupplierRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SupplierEntity>> getAllSuppliers() async {
    print("📌 [Repository] Fetching ALL suppliers...");
    final suppliers = await remoteDataSource.getAllSuppliers();
    print("✅ [Repository] Received ${suppliers.length} suppliers from API");

    // Log each supplier's ID and name for debugging
    for (var supplier in suppliers) {
      print("   - ID: ${supplier.id}, Name: ${supplier.name}");
    }

    return suppliers.map((model) => model.toEntity()).toList();
  }

  @override
  Future<SupplierEntity> getSupplierById(int id) async {
    print("📌 [Repository] Fetching supplier by ID: $id");
    final supplier = await remoteDataSource.getSupplierById(id);
    print("✅ [Repository] Supplier fetched: ${supplier.name}");

    return supplier.toEntity();
  }

  @override
  Future<SupplierEntity> createSupplier(SupplierEntity supplier) async {
    print("📌 [Repository] Creating supplier: ${supplier.name}");

    final supplierModel = SupplierModel(
      id: supplier.id,
      companyId: supplier.companyId,
      name: supplier.name,
      phone: supplier.phone,
      email: supplier.email,
      address: supplier.address,
      gstNumber: supplier.gstNumber,
      createdAt: supplier.createdAt,
      updatedAt: supplier.updatedAt,
    );

    final createdSupplier = await remoteDataSource.createSupplier(
      supplierModel,
    );

    print("✅ [Repository] Supplier created: ${createdSupplier.name}");

    return createdSupplier.toEntity();
  }

  @override
  Future<SupplierEntity> updateSupplier(int id, SupplierEntity supplier) async {
    print("📌 [Repository] Updating supplier ID: $id | Name: ${supplier.name}");

    final supplierModel = SupplierModel(
      id: supplier.id,
      companyId: supplier.companyId,
      name: supplier.name,
      phone: supplier.phone,
      email: supplier.email,
      address: supplier.address,
      gstNumber: supplier.gstNumber,
      createdAt: supplier.createdAt,
      updatedAt: supplier.updatedAt,
    );

    final updatedSupplier = await remoteDataSource.updateSupplier(
      id,
      supplierModel,
    );

    print("✅ [Repository] Supplier updated: ${updatedSupplier.name}");

    return updatedSupplier.toEntity();
  }

  @override
  Future<void> deleteSupplier(int id) async {
    print("📌 [Repository] Deleting supplier ID: $id");
    await remoteDataSource.deleteSupplier(id);
    print("🗑️ [Repository] Supplier deleted successfully!");
  }
}
