import 'package:inventory_management/domain/entities/purchase_entity.dart';

import '../repositories/purchase_repository.dart';

class UpdatePurchaseUseCase {
  final PurchaseRepository repository;

  UpdatePurchaseUseCase({required this.repository});

  Future<PurchaseEntity> call(int id, Map<String, dynamic> params) async {
    return await repository.updatePurchase(id, params);
  }
}
