import '../../domain/repositories/purchase_repository.dart';
import '../../domain/entities/purchase_entity.dart';
import '../../domain/entities/purchase_item_entity.dart';
import '../datasources/remote/purchase_remote_datasource.dart';
import '../models/purchase_model.dart';
import '../models/purchase_item_model.dart';

class PurchaseRepositoryImpl implements PurchaseRepository {
  final PurchaseRemoteDataSource remoteDataSource;

  PurchaseRepositoryImpl({required this.remoteDataSource});

  @override
  Future<PurchaseEntity> createPurchase(Map<String, dynamic> data) async {
    final model = await remoteDataSource.createPurchase(data);
    return _mapModelToEntity(model);
  }

  @override
  Future<List<PurchaseEntity>> getAllPurchases() async {
    final models = await remoteDataSource.getAllPurchases();
    return models.map(_mapModelToEntity).toList();
  }

  @override
  Future<PurchaseEntity> getPurchaseById(int id) async {
    final model = await remoteDataSource.getPurchaseById(id);
    return _mapModelToEntity(model);
  }

  @override
  Future<PurchaseEntity> updatePurchase(
    int id,
    Map<String, dynamic> data,
  ) async {
    final model = await remoteDataSource.updatePurchase(id, data);
    return _mapModelToEntity(model);
  }

  @override
  Future<void> deletePurchase(int id) async {
    await remoteDataSource.deletePurchase(id);
  }

  @override
  Future<List<int>> getPurchasePdf(int id) async {
    final response = await remoteDataSource.getPurchasePdf(id);
    return response.bodyBytes;
  }

  @override
  Future<List<PurchaseEntity>> getPurchasesBySupplier(int supplierId) async {
    final models = await remoteDataSource.getPurchasesBySupplier(supplierId);
    return models.map(_mapModelToEntity).toList();
  }

  PurchaseEntity _mapModelToEntity(PurchaseModel model) {
    return PurchaseEntity(
      id: model.id,
      invoiceNumber: model.invoiceNumber,
      purchaseDate: model.purchaseDate,
      supplierId: model.supplierId,
      supplierName: model.supplier.name,
      supplierPhone: model.supplier.phone,
      supplierEmail: model.supplier.email,
      supplierAddress: model.supplier.address,
      supplierGst: model.supplier.gstNumber,
      subtotal: model.subtotal,
      gstAmount: model.gstAmount,
      discountAmount: model.discountAmount,
      totalAmount: model.totalAmount,
      items: model.items.map(_mapItemModelToEntity).toList(),
    );
  }

  PurchaseItemEntity _mapItemModelToEntity(PurchaseItemModel model) {
    return PurchaseItemEntity(
      id: model.id,
      productId: model.productId,
      quantity: model.quantity,
      purchasePrice: model.purchasePrice,
      gstPercent: model.gstPercent,
      productName: model.product.name,
      productSku: model.product.sku,
    );
  }
}
