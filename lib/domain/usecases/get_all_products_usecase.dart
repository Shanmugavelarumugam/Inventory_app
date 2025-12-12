import 'package:inventory_management/domain/entities/product_entity.dart';

import '../repositories/product_repository.dart';

class GetAllProductsUseCase {
  final ProductRepository repository;

  GetAllProductsUseCase({required this.repository});

  Future<List<ProductEntity>> call() async {
    return await repository.getAllProducts();
  }
}
