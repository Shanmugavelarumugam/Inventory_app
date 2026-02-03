import 'package:inventory_management/domain/entities/category_entity.dart';
import 'package:inventory_management/domain/repositories/category_repository.dart';

class UpdateCategoryUseCase {
  final CategoryRepository repository;

  UpdateCategoryUseCase({required this.repository});

  Future<CategoryEntity> call(int id, Map<String, dynamic> data) async {
    return await repository.updateCategory(id, data);
  }
}
