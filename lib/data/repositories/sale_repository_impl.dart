import 'package:inventory_management/data/datasources/remote/sale_remote_datasource.dart';
import 'package:inventory_management/domain/entities/sale_entity.dart';
import 'package:inventory_management/domain/repositories/sale_repository.dart';

class SaleRepositoryImpl implements SaleRepository {
  final SaleRemoteDataSource remoteDataSource;

  SaleRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<SaleEntity>> getAllSales() async {
    return await remoteDataSource.getAllSales();
  }

  @override
  Future<SaleEntity> getSaleById(int id) async {
    return await remoteDataSource.getSaleById(id);
  }

  @override
  Future<SaleEntity> createSale(Map<String, dynamic> saleData) async {
    return await remoteDataSource.createSale(saleData);
  }

  @override
  Future<SaleEntity> updateSale(int id, Map<String, dynamic> saleData) async {
    return await remoteDataSource.updateSale(id, saleData);
  }

  @override
  Future<void> deleteSale(int id) async {
    await remoteDataSource.deleteSale(id);
  }

  @override
  Future<List<SaleEntity>> getSalesByCustomer(int customerId) async {
    return await remoteDataSource.getSalesByCustomer(customerId);
  }

  @override
  Future<List<SaleEntity>> getSalesByDateRange(String from, String to) async {
    return await remoteDataSource.getSalesByDateRange(from, to);
  }

  @override
  Future<List<SaleEntity>> getSalesByMonth(int year, int month) async {
    return await remoteDataSource.getSalesByMonth(year, month);
  }

  @override
  Future<List<SaleEntity>> getSalesByYear(int year) async {
    return await remoteDataSource.getSalesByYear(year);
  }

  @override
  Future<List<int>> getSaleInvoicePdf(int id) async {
    return await remoteDataSource.getSaleInvoicePdf(id);
  }
}
