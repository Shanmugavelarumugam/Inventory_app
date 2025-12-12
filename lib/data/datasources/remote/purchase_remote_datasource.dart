import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:inventory_management/core/constants/inventory_endpoints.dart';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/data/models/purchase_model.dart';

class PurchaseRemoteDataSource {
  final ApiClient apiClient;

  PurchaseRemoteDataSource({required this.apiClient});

  Future<PurchaseModel> createPurchase(Map<String, dynamic> data) async {
    try {
      final response = await apiClient.post(
        InventoryEndpoints.createPurchase,
        data,
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return PurchaseModel.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 400) {
        throw Exception('Invalid purchase data');
      } else {
        throw Exception('Failed to create purchase: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to create purchase: $e');
    }
  }

  Future<List<PurchaseModel>> getAllPurchases() async {
    try {
      final response = await apiClient.get(InventoryEndpoints.getAllPurchases);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => PurchaseModel.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load purchases: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load purchases: $e');
    }
  }

  Future<PurchaseModel> getPurchaseById(int id) async {
    try {
      final response = await apiClient.get(
        InventoryEndpoints.getPurchaseById(id),
      );

      if (response.statusCode == 200) {
        return PurchaseModel.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('Purchase not found');
      } else {
        throw Exception('Failed to load purchase: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load purchase: $e');
    }
  }

  Future<PurchaseModel> updatePurchase(
    int id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await apiClient.put(
        InventoryEndpoints.updatePurchase(id),
        data,
      );

      if (response.statusCode == 200) {
        return PurchaseModel.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('Purchase not found');
      } else if (response.statusCode == 400) {
        throw Exception('Invalid purchase data');
      } else {
        throw Exception('Failed to update purchase: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to update purchase: $e');
    }
  }

  Future<void> deletePurchase(int id) async {
    try {
      final response = await apiClient.delete(
        InventoryEndpoints.deletePurchase(id),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete purchase: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to delete purchase: $e');
    }
  }

  Future<http.Response> getPurchasePdf(int id) async {
    try {
      final response = await apiClient.get(InventoryEndpoints.purchasePdf(id));

      if (response.statusCode == 200) {
        return response;
      } else {
        throw Exception('Failed to get purchase PDF: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to get purchase PDF: $e');
    }
  }

  Future<List<PurchaseModel>> getPurchasesBySupplier(int supplierId) async {
    try {
      final response = await apiClient.get(
        InventoryEndpoints.purchasesBySupplier(supplierId),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => PurchaseModel.fromJson(item)).toList();
      } else {
        throw Exception(
          'Failed to load purchases by supplier: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Failed to load purchases by supplier: $e');
    }
  }
}
