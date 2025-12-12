import '../entities/purchase_entity.dart';

abstract class PurchaseRepository {
  Future<PurchaseEntity> createPurchase(Map<String, dynamic> data);
  Future<List<PurchaseEntity>> getAllPurchases();
  Future<PurchaseEntity> getPurchaseById(int id);
  Future<PurchaseEntity> updatePurchase(int id, Map<String, dynamic> data);
  Future<void> deletePurchase(int id);
  Future<List<int>> getPurchasePdf(int id);
  Future<List<PurchaseEntity>> getPurchasesBySupplier(int supplierId);
}
