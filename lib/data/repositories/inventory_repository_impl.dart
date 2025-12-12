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
    return InventorySummaryEntity(
      items: model.items.map(_mapLowStockModelToEntity).toList(),
    );
  }

  LowStockEntity _mapLowStockModelToEntity(LowStockModel model) {
    return LowStockEntity(
      id: model.id,
      name: model.name,
      stock: model.stock,
      purchasePrice: model.purchasePrice,
      salePrice: model.salePrice,
      stockValue: model.stockValue,
    );
  }
}
