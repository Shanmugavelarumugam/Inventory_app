import 'package:inventory_management/domain/entities/category_entity.dart';
import 'package:inventory_management/domain/repositories/category_repository.dart';

class GetCategoryByIdUseCase {
  final CategoryRepository repository;

  GetCategoryByIdUseCase({required this.repository});

  Future<CategoryEntity> call(int id) async {
    return await repository.getCategoryById(id);
  }
}
