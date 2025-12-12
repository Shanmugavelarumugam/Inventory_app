part of 'supplier_bloc.dart';

abstract class SupplierEvent extends Equatable {
  const SupplierEvent();

  @override
  List<Object> get props => [];
}

class LoadAllSuppliersEvent extends SupplierEvent {}

class LoadSupplierByIdEvent extends SupplierEvent {
  final int id;

  const LoadSupplierByIdEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class CreateSupplierEvent extends SupplierEvent {
  final String name;
  final String phone;
  final String email;
  final String address;
  final String gstNumber;

  const CreateSupplierEvent({
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.gstNumber,
  });

  @override
  List<Object> get props => [name, phone, email, address, gstNumber];
}

class UpdateSupplierEvent extends SupplierEvent {
  final int id;
  final String name;
  final String phone;
  final String email;
  final String address;
  final String gstNumber;

  const UpdateSupplierEvent({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.gstNumber,
  });

  @override
  List<Object> get props => [id, name, phone, email, address, gstNumber];
}

class DeleteSupplierEvent extends SupplierEvent {
  final int id;

  const DeleteSupplierEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class ClearSupplierEvent extends SupplierEvent {}
