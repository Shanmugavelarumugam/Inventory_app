import 'package:inventory_management/core/constants/api_endpoints.dart';

class SupplierEndpoints {
  static const String base = '${ApiEndpoints.baseUrl}/suppliers';

  static const String getAllSuppliers = '$base/all';
  static const String getSupplier = '$base/get/';
  static const String addSupplier = '$base/add';
  static const String updateSupplier = '$base/update/';
  static const String deleteSupplier = '$base/delete/';
}
