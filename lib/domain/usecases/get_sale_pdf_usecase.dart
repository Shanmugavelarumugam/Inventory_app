import 'package:inventory_management/domain/repositories/sale_repository.dart';

class GetSalePdfUseCase {
  final SaleRepository repository;

  GetSalePdfUseCase(this.repository);

  Future<List<int>> call(int id) async {
    return await repository.getSaleInvoicePdf(id);
  }
}
