import 'dart:convert';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/core/constants/inventory_endpoints.dart';
import 'package:inventory_management/data/models/sale_model.dart';

class SaleRemoteDataSource {
  final ApiClient apiClient;

  SaleRemoteDataSource({required this.apiClient});

  Future<List<SaleModel>> getAllSales() async {
    final response = await apiClient.get(InventoryEndpoints.getAllSales);
    if (response.statusCode == 200) {
      final List<dynamic> salesJson =
          jsonDecode(response.body) as List<dynamic>;
      return salesJson.map((json) => SaleModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load sales: ${response.statusCode}');
    }
  }

  Future<SaleModel> getSaleById(int id) async {
    final response = await apiClient.get(InventoryEndpoints.getSaleById(id));
    if (response.statusCode == 200) {
      return SaleModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load sale: ${response.statusCode}');
    }
  }

  Future<SaleModel> createSale(Map<String, dynamic> saleData) async {
    final response = await apiClient.post(
      InventoryEndpoints.createSale,
      saleData,
    );
    if (response.statusCode == 201 || response.statusCode == 200) {
      return SaleModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create sale: ${response.statusCode}');
    }
  }

  Future<SaleModel> updateSale(int id, Map<String, dynamic> saleData) async {
    final response = await apiClient.put(
      InventoryEndpoints.updateSale(id),
      saleData,
    );
    if (response.statusCode == 200) {
      return SaleModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to update sale: ${response.statusCode}');
    }
  }

  Future<void> deleteSale(int id) async {
    final response = await apiClient.delete(InventoryEndpoints.deleteSale(id));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete sale: ${response.statusCode}');
    }
  }

  Future<List<SaleModel>> getSalesByCustomer(int customerId) async {
    final response = await apiClient.get(
      InventoryEndpoints.salesByCustomer(customerId),
    );
    if (response.statusCode == 200) {
      final List<dynamic> salesJson =
          jsonDecode(response.body) as List<dynamic>;
      return salesJson.map((json) => SaleModel.fromJson(json)).toList();
    } else {
      throw Exception(
        'Failed to load sales by customer: ${response.statusCode}',
      );
    }
  }

  Future<List<SaleModel>> getSalesByDateRange(String from, String to) async {
    final response = await apiClient.get(
      '${InventoryEndpoints.salesByDateRange}?from=$from&to=$to',
    );
    if (response.statusCode == 200) {
      final List<dynamic> salesJson =
          jsonDecode(response.body) as List<dynamic>;
      return salesJson.map((json) => SaleModel.fromJson(json)).toList();
    } else {
      throw Exception(
        'Failed to load sales by date range: ${response.statusCode}',
      );
    }
  }

  Future<List<SaleModel>> getSalesByMonth(int year, int month) async {
    final response = await apiClient.get(
      InventoryEndpoints.salesByMonth(year, month),
    );
    if (response.statusCode == 200) {
      final List<dynamic> salesJson =
          jsonDecode(response.body) as List<dynamic>;
      return salesJson.map((json) => SaleModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load sales by month: ${response.statusCode}');
    }
  }

  Future<List<SaleModel>> getSalesByYear(int year) async {
    final response = await apiClient.get(InventoryEndpoints.salesByYear(year));
    if (response.statusCode == 200) {
      final List<dynamic> salesJson =
          jsonDecode(response.body) as List<dynamic>;
      return salesJson.map((json) => SaleModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load sales by year: ${response.statusCode}');
    }
  }

  Future<List<int>> getSaleInvoicePdf(int id) async {
    final response = await apiClient.get(
      InventoryEndpoints.getSaleInvoicePdf(id),
    );

    if (response.statusCode == 200) {
      return response.bodyBytes;
    } else {
      throw Exception('Failed to download invoice PDF: ${response.statusCode}');
    }
  }
}
