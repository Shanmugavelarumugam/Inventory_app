import 'dart:convert';
import 'package:inventory_management/core/constants/inventory_endpoints.dart';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/data/models/low_stock_model.dart';
import 'package:inventory_management/data/models/inventory_summary_model.dart';

class InventoryRemoteDataSource {
  final ApiClient apiClient;

  InventoryRemoteDataSource({required this.apiClient});

  Future<List<LowStockModel>> getLowStock() async {
    try {
      final response = await apiClient.get(InventoryEndpoints.lowStock);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => LowStockModel.fromJson(item)).toList();
      } else {
        throw Exception(
          'Failed to load low stock items: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Failed to load low stock items: $e');
    }
  }

  Future<InventorySummaryModel> getInventorySummary() async {
    try {
      final response = await apiClient.get(InventoryEndpoints.summary);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return InventorySummaryModel.fromJson(data);
      } else {
        throw Exception(
          'Failed to load inventory summary: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Failed to load inventory summary: $e');
    }
  }
}
