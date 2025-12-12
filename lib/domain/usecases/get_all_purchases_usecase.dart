import 'package:inventory_management/domain/entities/purchase_entity.dart';

import '../repositories/purchase_repository.dart';

class GetAllPurchasesUseCase {
  final PurchaseRepository repository;

  GetAllPurchasesUseCase({required this.repository});

  Future<List<PurchaseEntity>> call() async {
    return await repository.getAllPurchases();
  }
}
