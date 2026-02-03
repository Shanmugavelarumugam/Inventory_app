import 'package:inventory_management/data/datasources/remote/customer_remote_datasource.dart';
import 'package:inventory_management/domain/entities/customer_entity.dart';
import 'package:inventory_management/domain/repositories/customer_repository.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  final CustomerRemoteDataSource remoteDataSource;

  CustomerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CustomerEntity>> getAllCustomers() async {
    final customers = await remoteDataSource.getAllCustomers();
    return customers.map((model) => model.toEntity()).toList();
  }

  @override
  Future<CustomerEntity> getCustomerById(int id) async {
    final customer = await remoteDataSource.getCustomerById(id);
    return customer.toEntity();
  }

  @override
  Future<CustomerEntity> createCustomer(Map<String, dynamic> data) async {
    final customer = await remoteDataSource.createCustomer(data);
    return customer.toEntity();
  }

  @override
  Future<CustomerEntity> updateCustomer(
    int id,
    Map<String, dynamic> data,
  ) async {
    final customer = await remoteDataSource.updateCustomer(id, data);
    return customer.toEntity();
  }

  @override
  Future<void> deleteCustomer(int id) async {
    await remoteDataSource.deleteCustomer(id);
  }
}
