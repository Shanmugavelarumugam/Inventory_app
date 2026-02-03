import 'package:inventory_management/domain/entities/category_entity.dart';
import 'package:inventory_management/domain/repositories/category_repository.dart';

class CreateCategoryUseCase {
  final CategoryRepository repository;

  CreateCategoryUseCase({required this.repository});

  Future<CategoryEntity> call(Map<String, dynamic> data) async {
    return await repository.createCategory(data);
  }
}
