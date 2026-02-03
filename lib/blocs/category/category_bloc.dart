import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_management/blocs/category/category_event.dart';
import 'package:inventory_management/blocs/category/category_state.dart';
import 'package:inventory_management/domain/usecases/create_category_usecase.dart';
import 'package:inventory_management/domain/usecases/delete_category_usecase.dart';
import 'package:inventory_management/domain/usecases/get_all_categories_usecase.dart';
import 'package:inventory_management/domain/usecases/get_category_by_id_usecase.dart';
import 'package:inventory_management/domain/usecases/update_category_usecase.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final GetAllCategoriesUseCase getAllCategoriesUseCase;
  final GetCategoryByIdUseCase getCategoryByIdUseCase;
  final CreateCategoryUseCase createCategoryUseCase;
  final UpdateCategoryUseCase updateCategoryUseCase;
  final DeleteCategoryUseCase deleteCategoryUseCase;

  CategoryBloc({
    required this.getAllCategoriesUseCase,
    required this.getCategoryByIdUseCase,
    required this.createCategoryUseCase,
    required this.updateCategoryUseCase,
    required this.deleteCategoryUseCase,
  }) : super(CategoryInitial()) {
    on<LoadCategoriesEvent>(_onLoadCategories);
    on<LoadCategoryByIdEvent>(_onLoadCategoryById);
    on<CreateCategoryEvent>(_onCreateCategory);
    on<UpdateCategoryEvent>(_onUpdateCategory);
    on<DeleteCategoryEvent>(_onDeleteCategory);
  }

  Future<void> _onLoadCategories(
    LoadCategoriesEvent event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    try {
      final categories = await getAllCategoriesUseCase();
      emit(CategoriesLoaded(categories: categories));
    } catch (e) {
      emit(CategoryError(message: e.toString()));
    }
  }

  Future<void> _onLoadCategoryById(
    LoadCategoryByIdEvent event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    try {
      final category = await getCategoryByIdUseCase(event.id);
      emit(CategoryLoaded(category: category));
    } catch (e) {
      emit(CategoryError(message: e.toString()));
    }
  }

  Future<void> _onCreateCategory(
    CreateCategoryEvent event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    try {
      final category = await createCategoryUseCase(event.data);
      emit(CategoryCreated(category: category));
      // Reload categories after creation
      add(LoadCategoriesEvent());
    } catch (e) {
      emit(CategoryError(message: e.toString()));
    }
  }

  Future<void> _onUpdateCategory(
    UpdateCategoryEvent event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    try {
      final category = await updateCategoryUseCase(event.id, event.data);
      emit(CategoryUpdated(category: category));
      // Reload categories after update
      add(LoadCategoriesEvent());
    } catch (e) {
      emit(CategoryError(message: e.toString()));
    }
  }

  Future<void> _onDeleteCategory(
    DeleteCategoryEvent event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    try {
      await deleteCategoryUseCase(event.id);
      emit(CategoryDeleted());
      // Reload categories after deletion
      add(LoadCategoriesEvent());
    } catch (e) {
      emit(CategoryError(message: e.toString()));
    }
  }
}
