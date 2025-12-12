import 'package:inventory_management/domain/entities/inventory_summary_entity.dart';

import '../repositories/inventory_repository.dart';

class GetInventorySummaryUseCase {
  final InventoryRepository repository;

  GetInventorySummaryUseCase({required this.repository});

  Future<InventorySummaryEntity> call() async {
    return await repository.getInventorySummary();
  }
}
