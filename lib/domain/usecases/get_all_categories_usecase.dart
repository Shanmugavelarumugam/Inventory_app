import 'package:inventory_management/domain/entities/category_entity.dart';
import 'package:inventory_management/domain/repositories/category_repository.dart';

class GetAllCategoriesUseCase {
  final CategoryRepository repository;

  GetAllCategoriesUseCase({required this.repository});

  Future<List<CategoryEntity>> call() async {
    return await repository.getAllCategories();
  }
}
