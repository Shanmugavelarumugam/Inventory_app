// TODO: Implement UpdateProductUseCase
import 'package:inventory_management/domain/entities/product_entity.dart';

import '../repositories/product_repository.dart';

class UpdateProductUseCase {
  final ProductRepository repository;

  UpdateProductUseCase({required this.repository});

  Future<ProductEntity> call(int id, Map<String, dynamic> params) async {
    return await repository.updateProduct(id, params);
  }
}
