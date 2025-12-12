// TODO: Implement GetProductByIdUseCase
import 'package:inventory_management/domain/entities/product_entity.dart';

import '../repositories/product_repository.dart';

class GetProductByIdUseCase {
  final ProductRepository repository;

  GetProductByIdUseCase({required this.repository});

  Future<ProductEntity> call(int id) async {
    return await repository.getProductById(id);
  }
}
