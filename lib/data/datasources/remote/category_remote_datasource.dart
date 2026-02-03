import 'dart:convert';
import 'package:inventory_management/core/constants/inventory_endpoints.dart';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/data/models/product_model.dart';

class CategoryRemoteDataSource {
  final ApiClient apiClient;

  CategoryRemoteDataSource({required this.apiClient});

  Future<List<CategoryModel>> getAllCategories() async {
    try {
      print('🔍 Fetching all categories...');
      final response = await apiClient.get(InventoryEndpoints.getAllCategories);

      print('📥 Get Categories - Status Code: ${response.statusCode}');

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        print('📦 Number of categories: ${data.length}');
        return data.map((item) => CategoryModel.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load categories: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error loading categories: $e');
      throw Exception('Failed to load categories: $e');
    }
  }

  Future<CategoryModel> getCategoryById(int id) async {
    try {
      final response = await apiClient.get(
        InventoryEndpoints.getCategoryById(id),
      );

      if (response.statusCode == 200) {
        return CategoryModel.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('Category not found');
      } else {
        throw Exception('Failed to load category: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load category: $e');
    }
  }

  Future<CategoryModel> createCategory(Map<String, dynamic> data) async {
    try {
      print('🚀 Creating category with data: $data');
      print('📍 Endpoint: ${InventoryEndpoints.createCategory}');

      final response = await apiClient.post(
        InventoryEndpoints.createCategory,
        data,
      );

      print('📥 Response Status Code: ${response.statusCode}');
      print('📥 Response Body: ${response.body}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        return CategoryModel.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 400) {
        throw Exception('Invalid category data: ${response.body}');
      } else {
        throw Exception(
          'Failed to create category: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      print('❌ Error creating category: $e');
      throw Exception('Failed to create category: $e');
    }
  }

  Future<CategoryModel> updateCategory(
    int id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await apiClient.put(
        InventoryEndpoints.updateCategory(id),
        data,
      );

      if (response.statusCode == 200) {
        return CategoryModel.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('Category not found');
      } else if (response.statusCode == 400) {
        throw Exception('Invalid category data');
      } else {
        throw Exception('Failed to update category: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to update category: $e');
    }
  }

  Future<void> deleteCategory(int id) async {
    try {
      final response = await apiClient.delete(
        InventoryEndpoints.deleteCategory(id),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        return;
      } else if (response.statusCode == 404) {
        throw Exception('Category not found');
      } else {
        throw Exception('Failed to delete category: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to delete category: $e');
    }
  }
}
