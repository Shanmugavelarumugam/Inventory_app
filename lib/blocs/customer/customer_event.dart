abstract class CustomerEvent {}

class LoadCustomersEvent extends CustomerEvent {}

class LoadCustomerByIdEvent extends CustomerEvent {
  final int id;

  LoadCustomerByIdEvent(this.id);
}

class CreateCustomerEvent extends CustomerEvent {
  final Map<String, dynamic> data;

  CreateCustomerEvent(this.data);
}

class UpdateCustomerEvent extends CustomerEvent {
  final int id;
  final Map<String, dynamic> data;

  UpdateCustomerEvent({required this.id, required this.data});
}

class DeleteCustomerEvent extends CustomerEvent {
  final int id;

  DeleteCustomerEvent(this.id);
}
