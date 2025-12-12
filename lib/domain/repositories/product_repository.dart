import '../entities/product_entity.dart';

abstract class ProductRepository {
  Future<ProductEntity> createProduct(Map<String, dynamic> data);
  Future<ProductEntity> getProductById(int id);
  Future<List<ProductEntity>> getAllProducts();
  Future<ProductEntity> updateProduct(int id, Map<String, dynamic> data);
  Future<void> deleteProduct(int id);
}
