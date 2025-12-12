import 'package:inventory_management/domain/entities/product_entity.dart';

import '../repositories/product_repository.dart';

class CreateProductUseCase {
  final ProductRepository repository;

  CreateProductUseCase({required this.repository});

  Future<ProductEntity> call(Map<String, dynamic> params) async {
    return await repository.createProduct(params);
  }
}
