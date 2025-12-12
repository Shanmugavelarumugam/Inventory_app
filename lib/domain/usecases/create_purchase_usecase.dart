import 'package:inventory_management/domain/entities/purchase_entity.dart';

import '../repositories/purchase_repository.dart';

class CreatePurchaseUseCase {
  final PurchaseRepository repository;

  CreatePurchaseUseCase({required this.repository});

  Future<PurchaseEntity> call(Map<String, dynamic> params) async {
    return await repository.createPurchase(params);
  }
}
