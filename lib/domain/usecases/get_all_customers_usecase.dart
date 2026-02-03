import 'package:inventory_management/domain/entities/customer_entity.dart';
import 'package:inventory_management/domain/repositories/customer_repository.dart';

class GetAllCustomersUseCase {
  final CustomerRepository repository;

  GetAllCustomersUseCase({required this.repository});

  Future<List<CustomerEntity>> call() async {
    return await repository.getAllCustomers();
  }
}
