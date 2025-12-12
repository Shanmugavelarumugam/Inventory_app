import '../../domain/repositories/product_repository.dart';
import '../../domain/entities/product_entity.dart';
import '../datasources/remote/product_remote_datasource.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<ProductEntity> createProduct(Map<String, dynamic> data) async {
    final model = await remoteDataSource.createProduct(data);
    return _mapModelToEntity(model);
  }

  @override
  Future<ProductEntity> getProductById(int id) async {
    final model = await remoteDataSource.getProductById(id);
    return _mapModelToEntity(model);
  }

  @override
  Future<List<ProductEntity>> getAllProducts() async {
    final models = await remoteDataSource.getAllProducts();
    return models.map(_mapModelToEntity).toList();
  }

  @override
  Future<ProductEntity> updateProduct(int id, Map<String, dynamic> data) async {
    final model = await remoteDataSource.updateProduct(id, data);
    return _mapModelToEntity(model);
  }

  @override
  Future<void> deleteProduct(int id) async {
    await remoteDataSource.deleteProduct(id);
  }

  ProductEntity _mapModelToEntity(ProductModel model) {
    return ProductEntity(
      id: model.id,
      name: model.name,
      sku: model.sku,
      categoryId: model.categoryId,
      purchasePrice: model.purchasePrice,
      salePrice: model.salePrice,
      gstPercent: model.gstPercent,
      stock: model.stock,
      minStockLevel: model.minStockLevel,
      unit: model.unit,
      isActive: model.isActive,
    );
  }
}
