import '../entities/low_stock_entity.dart';
import '../entities/inventory_summary_entity.dart';

abstract class InventoryRepository {
  Future<List<LowStockEntity>> getLowStock();
  Future<InventorySummaryEntity> getInventorySummary();
}
