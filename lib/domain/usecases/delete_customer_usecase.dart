import 'package:inventory_management/domain/repositories/customer_repository.dart';

class DeleteCustomerUseCase {
  final CustomerRepository repository;

  DeleteCustomerUseCase({required this.repository});

  Future<void> call(int id) async {
    return await repository.deleteCustomer(id);
  }
}
