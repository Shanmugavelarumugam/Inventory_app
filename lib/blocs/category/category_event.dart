import 'package:equatable/equatable.dart';

abstract class CategoryEvent extends Equatable {
  const CategoryEvent();

  @override
  List<Object> get props => [];
}

class LoadCategoriesEvent extends CategoryEvent {}

class LoadCategoryByIdEvent extends CategoryEvent {
  final int id;

  const LoadCategoryByIdEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class CreateCategoryEvent extends CategoryEvent {
  final Map<String, dynamic> data;

  const CreateCategoryEvent({required this.data});

  @override
  List<Object> get props => [data];
}

class UpdateCategoryEvent extends CategoryEvent {
  final int id;
  final Map<String, dynamic> data;

  const UpdateCategoryEvent({required this.id, required this.data});

  @override
  List<Object> get props => [id, data];
}

class DeleteCategoryEvent extends CategoryEvent {
  final int id;

  const DeleteCategoryEvent({required this.id});

  @override
  List<Object> get props => [id];
}
