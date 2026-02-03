import 'package:inventory_management/domain/entities/category_entity.dart';

abstract class CategoryRepository {
  Future<List<CategoryEntity>> getAllCategories();
  Future<CategoryEntity> getCategoryById(int id);
  Future<CategoryEntity> createCategory(Map<String, dynamic> data);
  Future<CategoryEntity> updateCategory(int id, Map<String, dynamic> data);
  Future<void> deleteCategory(int id);
}
