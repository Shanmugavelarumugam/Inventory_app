import 'package:inventory_management/domain/entities/purchase_entity.dart';

import '../repositories/purchase_repository.dart';

class GetPurchaseByIdUseCase {
  final PurchaseRepository repository;

  GetPurchaseByIdUseCase({required this.repository});

  Future<PurchaseEntity> call(int id) async {
    return await repository.getPurchaseById(id);
  }
}
