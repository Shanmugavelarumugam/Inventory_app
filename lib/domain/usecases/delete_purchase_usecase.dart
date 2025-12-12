import '../repositories/purchase_repository.dart';

class DeletePurchaseUseCase {
  final PurchaseRepository repository;

  DeletePurchaseUseCase({required this.repository});

  Future<void> call(int id) async {
    return await repository.deletePurchase(id);
  }
}
