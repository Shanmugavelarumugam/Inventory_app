import 'package:inventory_management/domain/entities/sale_entity.dart';
import 'package:inventory_management/domain/repositories/sale_repository.dart';

class GetAllSalesUseCase {
  final SaleRepository repository;

  GetAllSalesUseCase(this.repository);

  Future<List<SaleEntity>> call() async {
    return await repository.getAllSales();
  }
}
