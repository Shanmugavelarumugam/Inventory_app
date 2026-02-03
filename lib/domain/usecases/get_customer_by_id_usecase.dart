import 'package:inventory_management/domain/entities/customer_entity.dart';
import 'package:inventory_management/domain/repositories/customer_repository.dart';

class GetCustomerByIdUseCase {
  final CustomerRepository repository;

  GetCustomerByIdUseCase({required this.repository});

  Future<CustomerEntity> call(int id) async {
    return await repository.getCustomerById(id);
  }
}
