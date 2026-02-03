import '../../domain/repositories/inventory_repository.dart';
import '../../domain/entities/low_stock_entity.dart';
import '../../domain/entities/inventory_summary_entity.dart';
import '../datasources/remote/inventory_remote_datasource.dart';
import '../models/low_stock_model.dart';

class InventoryRepositoryImpl implements InventoryRepository {
  final InventoryRemoteDataSource remoteDataSource;

  InventoryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<LowStockEntity>> getLowStock() async {
    final models = await remoteDataSource.getLowStock();
    return models.map(_mapLowStockModelToEntity).toList();
  }

  @override
  Future<InventorySummaryEntity> getInventorySummary() async {
    final model = await remoteDataSource.getInventorySummary();
    return model; // Model now extends Entity, so no mapping needed if done correctly.
    // However, model.items is List<LowStockModel>, entity.items is List<LowStockEntity>.
    // Since LowStockModel extends LowStockEntity, List<LowStockModel> is assignable to List<LowStockEntity> in Dart?
    // Actually, List<Sub> is subtype of List<Super> in Dart.
    // BUT, let's verify if getInventorySummary() was returning just the entity instance or if we need to reconstruct.
    // The previous code was wrapping it:
    // return InventorySummaryEntity(items: model.items.map(...).toList());
  }

  // Not needed if we use models directly, but since we are mocking, this file (InventoryRepositoryImpl)
  // is actually NOT used at runtime if we did DI correctly.
  // BUT the user reported errors in it, so we must fix it to be compilable.
  // Since LowStockModel extends LowStockEntity, no need to map manually.

  LowStockEntity _mapLowStockModelToEntity(LowStockModel model) => model;
}
