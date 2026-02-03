import 'package:inventory_management/data/datasources/remote/category_remote_datasource.dart';
import 'package:inventory_management/data/models/product_model.dart';
import 'package:inventory_management/domain/entities/category_entity.dart';
import 'package:inventory_management/domain/repositories/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource remoteDataSource;

  CategoryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CategoryEntity>> getAllCategories() async {
    final categories = await remoteDataSource.getAllCategories();
    return categories.map((model) => _mapModelToEntity(model)).toList();
  }

  @override
  Future<CategoryEntity> getCategoryById(int id) async {
    final category = await remoteDataSource.getCategoryById(id);
    return _mapModelToEntity(category);
  }

  @override
  Future<CategoryEntity> createCategory(Map<String, dynamic> data) async {
    final category = await remoteDataSource.createCategory(data);
    return _mapModelToEntity(category);
  }

  @override
  Future<CategoryEntity> updateCategory(
    int id,
    Map<String, dynamic> data,
  ) async {
    final category = await remoteDataSource.updateCategory(id, data);
    return _mapModelToEntity(category);
  }

  @override
  Future<void> deleteCategory(int id) async {
    await remoteDataSource.deleteCategory(id);
  }

  CategoryEntity _mapModelToEntity(CategoryModel model) {
    return CategoryEntity(
      id: model.id,
      companyId: model.companyId,
      name: model.name,
      description: model.description,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }
}
