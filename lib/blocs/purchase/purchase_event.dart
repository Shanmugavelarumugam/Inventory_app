part of 'purchase_bloc.dart';

abstract class PurchaseEvent extends Equatable {
  const PurchaseEvent();

  @override
  List<Object> get props => [];
}

class LoadAllPurchasesEvent extends PurchaseEvent {}

class CreatePurchaseEvent extends PurchaseEvent {
  final Map<String, dynamic> data;

  const CreatePurchaseEvent({required this.data});

  @override
  List<Object> get props => [data];
}

class GetPurchaseByIdEvent extends PurchaseEvent {
  final int id;

  const GetPurchaseByIdEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class UpdatePurchaseEvent extends PurchaseEvent {
  final int id;
  final Map<String, dynamic> data;

  const UpdatePurchaseEvent({required this.id, required this.data});

  @override
  List<Object> get props => [id, data];
}

class DeletePurchaseEvent extends PurchaseEvent {
  final int id;

  const DeletePurchaseEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class GetPurchasePdfEvent extends PurchaseEvent {
  final int id;

  const GetPurchasePdfEvent({required this.id});

  @override
  List<Object> get props => [id];
}
