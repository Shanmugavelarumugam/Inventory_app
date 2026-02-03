import 'package:inventory_management/domain/entities/customer_entity.dart';
import 'package:inventory_management/domain/repositories/customer_repository.dart';

class UpdateCustomerUseCase {
  final CustomerRepository repository;

  UpdateCustomerUseCase({required this.repository});

  Future<CustomerEntity> call(int id, Map<String, dynamic> data) async {
    return await repository.updateCustomer(id, data);
  }
}
