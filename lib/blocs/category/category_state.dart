import 'package:equatable/equatable.dart';
import 'package:inventory_management/domain/entities/category_entity.dart';

abstract class CategoryState extends Equatable {
  const CategoryState();

  @override
  List<Object> get props => [];
}

class CategoryInitial extends CategoryState {}

class CategoryLoading extends CategoryState {}

class CategoriesLoaded extends CategoryState {
  final List<CategoryEntity> categories;

  const CategoriesLoaded({required this.categories});

  @override
  List<Object> get props => [categories];
}

class CategoryLoaded extends CategoryState {
  final CategoryEntity category;

  const CategoryLoaded({required this.category});

  @override
  List<Object> get props => [category];
}

class CategoryCreated extends CategoryState {
  final CategoryEntity category;

  const CategoryCreated({required this.category});

  @override
  List<Object> get props => [category];
}

class CategoryUpdated extends CategoryState {
  final CategoryEntity category;

  const CategoryUpdated({required this.category});

  @override
  List<Object> get props => [category];
}

class CategoryDeleted extends CategoryState {}

class CategoryError extends CategoryState {
  final String message;

  const CategoryError({required this.message});

  @override
  List<Object> get props => [message];
}
