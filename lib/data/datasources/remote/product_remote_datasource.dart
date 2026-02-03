import 'dart:convert';
import 'package:inventory_management/core/constants/inventory_endpoints.dart';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/data/models/product_model.dart';

class ProductRemoteDataSource {
  final ApiClient apiClient;

  ProductRemoteDataSource({required this.apiClient});

  Future<ProductModel> createProduct(Map<String, dynamic> data) async {
    try {
      print('🚀 Creating product with data: $data');
      print('📍 Endpoint: ${InventoryEndpoints.createProduct}');

      final response = await apiClient.post(
        InventoryEndpoints.createProduct,
        data,
      );

      print('📥 Response Status Code: ${response.statusCode}');
      print('📥 Response Body: ${response.body}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        return ProductModel.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 400) {
        throw Exception('Invalid product data: ${response.body}');
      } else {
        throw Exception(
          'Failed to create product: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      print('❌ Error creating product: $e');
      throw Exception('Failed to create product: $e');
    }
  }

  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await apiClient.get(
        InventoryEndpoints.getProductById(id),
      );

      if (response.statusCode == 200) {
        return ProductModel.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('Product not found');
      } else {
        throw Exception('Failed to load product: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load product: $e');
    }
  }

  Future<List<ProductModel>> getAllProducts() async {
    try {
      print('🔍 Fetching all products...');
      final response = await apiClient.get(InventoryEndpoints.getAllProducts);

      print('📥 Get Products - Status Code: ${response.statusCode}');
      print('📥 Get Products - Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        print('📦 Number of products: ${data.length}');

        if (data.isNotEmpty) {
          print('📦 First product data: ${data[0]}');
        }

        return data.map((item) => ProductModel.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error loading products: $e');
      throw Exception('Failed to load products: $e');
    }
  }

  Future<ProductModel> updateProduct(int id, Map<String, dynamic> data) async {
    try {
      final response = await apiClient.put(
        InventoryEndpoints.updateProduct(id),
        data,
      );

      if (response.statusCode == 200) {
        return ProductModel.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('Product not found');
      } else if (response.statusCode == 400) {
        throw Exception('Invalid product data');
      } else {
        throw Exception('Failed to update product: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      final response = await apiClient.delete(
        InventoryEndpoints.deleteProduct(id),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete product: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }
}
