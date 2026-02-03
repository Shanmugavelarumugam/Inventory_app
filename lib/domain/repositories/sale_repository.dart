import 'package:inventory_management/domain/entities/sale_entity.dart';

abstract class SaleRepository {
  Future<List<SaleEntity>> getAllSales();
  Future<SaleEntity> getSaleById(int id);
  Future<SaleEntity> createSale(Map<String, dynamic> saleData);
  Future<SaleEntity> updateSale(int id, Map<String, dynamic> saleData);
  Future<void> deleteSale(int id);
  Future<List<SaleEntity>> getSalesByCustomer(int customerId);
  Future<List<SaleEntity>> getSalesByDateRange(String from, String to);
  Future<List<SaleEntity>> getSalesByMonth(int year, int month);
  Future<List<SaleEntity>> getSalesByYear(int year);
  Future<List<int>> getSaleInvoicePdf(int id);
}
