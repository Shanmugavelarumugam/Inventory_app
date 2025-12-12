part of 'product_bloc.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object> get props => [];
}

class LoadAllProductsEvent extends ProductEvent {}

class CreateProductEvent extends ProductEvent {
  final Map<String, dynamic> data;

  const CreateProductEvent({required this.data});

  @override
  List<Object> get props => [data];
}

class UpdateProductEvent extends ProductEvent {
  final int id;
  final Map<String, dynamic> data;

  const UpdateProductEvent({required this.id, required this.data});

  @override
  List<Object> get props => [id, data];
}

class DeleteProductEvent extends ProductEvent {
  final int id;

  const DeleteProductEvent({required this.id});

  @override
  List<Object> get props => [id];
}
