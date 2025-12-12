import 'dart:convert';
import 'package:inventory_management/core/constants/supplier_endpoints.dart';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/data/models/supplier_model.dart';

abstract class SupplierRemoteDataSource {
  Future<List<SupplierModel>> getAllSuppliers();
  Future<SupplierModel> getSupplierById(int id);
  Future<SupplierModel> createSupplier(SupplierModel supplier);
  Future<SupplierModel> updateSupplier(int id, SupplierModel supplier);
  Future<void> deleteSupplier(int id);
}

class SupplierRemoteDataSourceImpl implements SupplierRemoteDataSource {
  final ApiClient apiClient;

  SupplierRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<SupplierModel>> getAllSuppliers() async {
    try {
      final response = await apiClient.get(
        SupplierEndpoints.getAllSuppliers.replaceFirst(apiClient.baseUrl, ''),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => SupplierModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load suppliers: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load suppliers: $e');
    }
  }

  @override
  Future<SupplierModel> getSupplierById(int id) async {
    try {
      final response = await apiClient.get(
        '${SupplierEndpoints.getSupplier}$id'.replaceFirst(
          apiClient.baseUrl,
          '',
        ),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return SupplierModel.fromJson(json);
      } else if (response.statusCode == 404) {
        throw Exception('Supplier not found');
      } else {
        throw Exception('Failed to load supplier: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load supplier: $e');
    }
  }

  @override
  Future<SupplierModel> createSupplier(SupplierModel supplier) async {
    try {
      final response = await apiClient.post(
        SupplierEndpoints.addSupplier.replaceFirst(apiClient.baseUrl, ''),
        supplier.toCreateJson(),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return SupplierModel.fromJson(json);
      } else if (response.statusCode == 400) {
        throw Exception('Invalid supplier data');
      } else if (response.statusCode == 401) {
        throw Exception('Unauthorized');
      } else {
        throw Exception('Failed to create supplier: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to create supplier: $e');
    }
  }

  @override
  Future<SupplierModel> updateSupplier(int id, SupplierModel supplier) async {
    try {
      final endpoint = '${SupplierEndpoints.updateSupplier}$id'.replaceFirst(
        apiClient.baseUrl,
        '',
      );
      final requestBody = supplier.toUpdateJson();

      print("🔵 [API] UPDATE Supplier Request:");
      print("   Endpoint: ${apiClient.baseUrl}$endpoint");
      print("   ID: $id");
      print("   Body: $requestBody");

      final response = await apiClient.put(endpoint, requestBody);

      print("🔵 [API] UPDATE Response:");
      print("   Status Code: ${response.statusCode}");
      print("   Body: ${response.body}");

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return SupplierModel.fromJson(json);
      } else if (response.statusCode == 404) {
        throw Exception('Supplier not found');
      } else if (response.statusCode == 400) {
        throw Exception('Invalid supplier data');
      } else {
        throw Exception('Failed to update supplier: ${response.statusCode}');
      }
    } catch (e) {
      print("❌ [API] UPDATE Error: $e");
      throw Exception('Failed to update supplier: $e');
    }
  }

  @override
  Future<void> deleteSupplier(int id) async {
    try {
      final endpoint = '${SupplierEndpoints.deleteSupplier}$id'.replaceFirst(
        apiClient.baseUrl,
        '',
      );

      print("🔵 [API] DELETE Supplier Request:");
      print("   Endpoint: ${apiClient.baseUrl}$endpoint");
      print("   ID: $id");

      final response = await apiClient.delete(endpoint);

      print("🔵 [API] DELETE Response:");
      print("   Status Code: ${response.statusCode}");
      print("   Body: ${response.body}");

      if (response.statusCode != 200) {
        throw Exception('Failed to delete supplier: ${response.statusCode}');
      }
    } catch (e) {
      print("❌ [API] DELETE Error: $e");
      throw Exception('Failed to delete supplier: $e');
    }
  }
}
