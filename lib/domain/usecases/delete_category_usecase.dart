import 'package:inventory_management/domain/repositories/category_repository.dart';

class DeleteCategoryUseCase {
  final CategoryRepository repository;

  DeleteCategoryUseCase({required this.repository});

  Future<void> call(int id) async {
    return await repository.deleteCategory(id);
  }
}
