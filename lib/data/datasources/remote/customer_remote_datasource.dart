import 'dart:convert';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/core/constants/inventory_endpoints.dart';
import 'package:inventory_management/data/models/customer_model.dart';

class CustomerRemoteDataSource {
  final ApiClient apiClient;

  CustomerRemoteDataSource({required this.apiClient});

  Future<List<CustomerModel>> getAllCustomers() async {
    try {
      print('🔍 Fetching all customers...');
      final response = await apiClient.get(InventoryEndpoints.getAllCustomers);

      print('📥 Get Customers - Status Code: ${response.statusCode}');
      print(
        '📦 Number of customers: ${(jsonDecode(response.body) as List).length}',
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => CustomerModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load customers: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error fetching customers: $e');
      rethrow;
    }
  }

  Future<CustomerModel> getCustomerById(int id) async {
    try {
      print('🔍 Fetching customer with ID: $id');
      final response = await apiClient.get(
        InventoryEndpoints.getCustomerById(id),
      );

      print('📥 Get Customer - Status Code: ${response.statusCode}');

      if (response.statusCode == 200) {
        return CustomerModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load customer: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error fetching customer: $e');
      rethrow;
    }
  }

  Future<CustomerModel> createCustomer(Map<String, dynamic> data) async {
    try {
      print('🚀 Creating customer with data: $data');
      print('📍 Endpoint: ${InventoryEndpoints.createCustomer}');

      final response = await apiClient.post(
        InventoryEndpoints.createCustomer,
        data,
      );

      print('📥 Response Status Code: ${response.statusCode}');
      print('📥 Response Body: ${response.body}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        return CustomerModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to create customer: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error creating customer: $e');
      rethrow;
    }
  }

  Future<CustomerModel> updateCustomer(
    int id,
    Map<String, dynamic> data,
  ) async {
    try {
      print('🔄 Updating customer $id with data: $data');
      final response = await apiClient.put(
        InventoryEndpoints.updateCustomer(id),
        data,
      );

      print('📥 Update Customer - Status Code: ${response.statusCode}');

      if (response.statusCode == 200) {
        return CustomerModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to update customer: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error updating customer: $e');
      rethrow;
    }
  }

  Future<void> deleteCustomer(int id) async {
    try {
      print('🗑️ Deleting customer with ID: $id');
      final response = await apiClient.delete(
        InventoryEndpoints.deleteCustomer(id),
      );

      print('📥 Delete Customer - Status Code: ${response.statusCode}');

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Failed to delete customer: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error deleting customer: $e');
      rethrow;
    }
  }
}
