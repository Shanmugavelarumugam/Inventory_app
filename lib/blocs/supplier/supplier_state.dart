part of 'supplier_bloc.dart';

abstract class SupplierState extends Equatable {
  const SupplierState();

  @override
  List<Object> get props => [];
}

class SupplierInitial extends SupplierState {}

class SupplierLoading extends SupplierState {}

class SuppliersLoaded extends SupplierState {
  final List<SupplierEntity> suppliers;

  const SuppliersLoaded({required this.suppliers});

  @override
  List<Object> get props => [suppliers];
}

class SupplierLoaded extends SupplierState {
  final SupplierEntity supplier;

  const SupplierLoaded({required this.supplier});

  @override
  List<Object> get props => [supplier];
}

class SupplierOperationSuccess extends SupplierState {
  final String message;

  const SupplierOperationSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

class SupplierError extends SupplierState {
  final String message;

  const SupplierError({required this.message});

  @override
  List<Object> get props => [message];
}
