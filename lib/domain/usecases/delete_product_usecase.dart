import '../repositories/product_repository.dart';

class DeleteProductUseCase {
  final ProductRepository repository;

  DeleteProductUseCase({required this.repository});

  Future<void> call(int id) async {
    return await repository.deleteProduct(id);
  }
}
