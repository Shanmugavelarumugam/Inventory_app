import '../repositories/purchase_repository.dart';

class GetPurchasePdfUseCase {
  final PurchaseRepository repository;

  GetPurchasePdfUseCase({required this.repository});

  Future<List<int>> call(int id) async {
    return await repository.getPurchasePdf(id);
  }
}
