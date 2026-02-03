import 'package:inventory_management/domain/entities/customer_entity.dart';

abstract class CustomerRepository {
  Future<List<CustomerEntity>> getAllCustomers();
  Future<CustomerEntity> getCustomerById(int id);
  Future<CustomerEntity> createCustomer(Map<String, dynamic> data);
  Future<CustomerEntity> updateCustomer(int id, Map<String, dynamic> data);
  Future<void> deleteCustomer(int id);
}
