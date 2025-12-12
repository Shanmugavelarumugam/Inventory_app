import 'package:inventory_management/domain/entities/low_stock_entity.dart';

import '../repositories/inventory_repository.dart';

class GetLowStockUseCase {
  final InventoryRepository repository;

  GetLowStockUseCase({required this.repository});

  Future<List<LowStockEntity>> call() async {
    return await repository.getLowStock();
  }
}
