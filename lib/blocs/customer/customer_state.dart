import 'package:inventory_management/domain/entities/customer_entity.dart';

abstract class CustomerState {}

class CustomerInitial extends CustomerState {}

class CustomerLoading extends CustomerState {}

class CustomersLoaded extends CustomerState {
  final List<CustomerEntity> customers;

  CustomersLoaded(this.customers);
}

class CustomerLoaded extends CustomerState {
  final CustomerEntity customer;

  CustomerLoaded(this.customer);
}

class CustomerCreated extends CustomerState {
  final CustomerEntity customer;

  CustomerCreated(this.customer);
}

class CustomerUpdated extends CustomerState {
  final CustomerEntity customer;

  CustomerUpdated(this.customer);
}

class CustomerDeleted extends CustomerState {}

class CustomerError extends CustomerState {
  final String message;

  CustomerError(this.message);
}
