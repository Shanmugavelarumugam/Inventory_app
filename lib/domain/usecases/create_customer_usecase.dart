import 'package:inventory_management/domain/entities/customer_entity.dart';
import 'package:inventory_management/domain/repositories/customer_repository.dart';

class CreateCustomerUseCase {
  final CustomerRepository repository;

  CreateCustomerUseCase({required this.repository});

  Future<CustomerEntity> call(Map<String, dynamic> data) async {
    return await repository.createCustomer(data);
  }
}
