import 'package:inventory_management/data/datasources/mock/mock_data.dart';
import 'package:inventory_management/domain/entities/user_entity.dart';
import 'package:inventory_management/domain/entities/category_entity.dart';
import 'package:inventory_management/domain/entities/customer_entity.dart';
import 'package:inventory_management/domain/entities/low_stock_entity.dart';
import 'package:inventory_management/domain/entities/inventory_summary_entity.dart';
import 'package:inventory_management/domain/entities/product_entity.dart';
import 'package:inventory_management/domain/entities/purchase_entity.dart';
import 'package:inventory_management/domain/entities/sale_entity.dart';
import 'package:inventory_management/domain/entities/supplier_entity.dart';
import 'package:inventory_management/domain/repositories/auth_repository.dart';
import 'package:inventory_management/domain/repositories/category_repository.dart';
import 'package:inventory_management/domain/repositories/customer_repository.dart';
import 'package:inventory_management/domain/repositories/inventory_repository.dart';
import 'package:inventory_management/domain/repositories/product_repository.dart';
import 'package:inventory_management/domain/repositories/purchase_repository.dart';
import 'package:inventory_management/domain/repositories/sale_repository.dart';
import 'package:inventory_management/domain/repositories/supplier_repository.dart';
// CategoryModel is in product_model.dart
import 'package:inventory_management/data/models/product_model.dart';
import 'package:inventory_management/data/models/customer_model.dart';
import 'package:inventory_management/data/models/supplier_model.dart';

class MockAuthRepositoryImpl implements AuthRepository {
  @override
  Future<UserEntity> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.users.first as UserEntity;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
  }

  @override
  Future<String> getToken() async {
    return 'mock_token';
  }

  @override
  Future<void> saveToken(String token) async {}

  @override
  Future<void> clearToken() async {}

  @override
  Future<bool> isLoggedIn() async {
    return true;
  }
}

class MockCategoryRepositoryImpl implements CategoryRepository {
  @override
  Future<List<CategoryEntity>> getAllCategories() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.categories.map((e) => e as CategoryEntity).toList();
  }

  @override
  Future<CategoryEntity> getCategoryById(int id) async {
    return MockData.categories.firstWhere((e) => e.id == id) as CategoryEntity;
  }

  @override
  Future<CategoryEntity> createCategory(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final newCategory = CategoryModel(
      id: MockData.categories.length + 1,
      companyId: 1,
      name: data['name'],
      description: data['description'] ?? '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    MockData.categories.add(newCategory);
    return newCategory as CategoryEntity;
  }

  @override
  Future<CategoryEntity> updateCategory(
    int id,
    Map<String, dynamic> data,
  ) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.categories.firstWhere((e) => e.id == id) as CategoryEntity;
  }

  @override
  Future<void> deleteCategory(int id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    MockData.categories.removeWhere((element) => element.id == id);
  }
}

class MockCustomerRepositoryImpl implements CustomerRepository {
  @override
  Future<List<CustomerEntity>> getAllCustomers() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.customers.map((e) => e as CustomerEntity).toList();
  }

  @override
  Future<CustomerEntity> getCustomerById(int id) async {
    return MockData.customers.firstWhere((e) => e.id == id) as CustomerEntity;
  }

  @override
  Future<CustomerEntity> createCustomer(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final newCustomer = CustomerModel(
      id: MockData.customers.length + 1,
      companyId: 1,
      name: data['name'],
      phone: data['phone'],
      email: data['email'],
      address: data['address'],
      gstNumber: data['gstNumber'],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    MockData.customers.add(newCustomer);
    return newCustomer as CustomerEntity;
  }

  @override
  Future<CustomerEntity> updateCustomer(
    int id,
    Map<String, dynamic> data,
  ) async {
    return MockData.customers.firstWhere((e) => e.id == id) as CustomerEntity;
  }

  @override
  Future<void> deleteCustomer(int id) async {
    MockData.customers.removeWhere((e) => e.id == id);
  }
}

class MockInventoryRepositoryImpl implements InventoryRepository {
  @override
  Future<List<LowStockEntity>> getLowStock() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.lowStockItems
        .map(
          (e) => LowStockEntity(
            id: e.id,
            name: e.name,
            stock: e.stock,
            purchasePrice: e.purchasePrice,
            salePrice: e.salePrice,
            stockValue: e.stockValue,
          ),
        )
        .toList();
  }

  @override
  Future<InventorySummaryEntity> getInventorySummary() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final summary = MockData.inventorySummary;
    return InventorySummaryEntity(
      items: summary.items
          .map(
            (e) => LowStockEntity(
              id: e.id,
              name: e.name,
              stock: e.stock,
              purchasePrice: e.purchasePrice,
              salePrice: e.salePrice,
              stockValue: e.stockValue,
            ),
          )
          .toList(),
    );
  }
}

class MockProductRepositoryImpl implements ProductRepository {
  @override
  Future<ProductEntity> createProduct(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final newProduct = ProductModel(
      id: MockData.products.length + 1,
      companyId: 1,
      name: data['name'],
      sku: data['sku'],
      categoryId: data['categoryId'],
      purchasePrice: double.parse(data['purchasePrice'].toString()),
      salePrice: double.parse(data['salePrice'].toString()),
      gstPercent: double.parse(data['gstPercent'].toString()),
      stock: int.parse(data['stock'].toString()),
      minStockLevel: int.parse(data['minStockLevel'].toString()),
      unit: data['unit'],
      isActive: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    MockData.products.add(newProduct);
    return newProduct as ProductEntity;
  }

  @override
  Future<ProductEntity> getProductById(int id) async {
    return MockData.products.firstWhere((e) => e.id == id) as ProductEntity;
  }

  @override
  Future<List<ProductEntity>> getAllProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.products.map((e) => e as ProductEntity).toList();
  }

  @override
  Future<ProductEntity> updateProduct(int id, Map<String, dynamic> data) async {
    return MockData.products.firstWhere((e) => e.id == id) as ProductEntity;
  }

  @override
  Future<void> deleteProduct(int id) async {
    MockData.products.removeWhere((e) => e.id == id);
  }
}

class MockPurchaseRepositoryImpl implements PurchaseRepository {
  @override
  Future<PurchaseEntity> createPurchase(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.purchases.first as PurchaseEntity;
  }

  @override
  Future<List<PurchaseEntity>> getAllPurchases() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.purchases.map((e) => e as PurchaseEntity).toList();
  }

  @override
  Future<PurchaseEntity> getPurchaseById(int id) async {
    return MockData.purchases.firstWhere((e) => e.id == id) as PurchaseEntity;
  }

  @override
  Future<PurchaseEntity> updatePurchase(
    int id,
    Map<String, dynamic> data,
  ) async {
    return MockData.purchases.firstWhere((e) => e.id == id) as PurchaseEntity;
  }

  @override
  Future<void> deletePurchase(int id) async {
    MockData.purchases.removeWhere((e) => e.id == id);
  }

  @override
  Future<List<int>> getPurchasePdf(int id) async {
    await Future.delayed(const Duration(seconds: 1));
    return [0, 1, 2, 3];
  }

  @override
  Future<List<PurchaseEntity>> getPurchasesBySupplier(int supplierId) async {
    return MockData.purchases
        .where((e) => e.supplierId == supplierId)
        .map((e) => e as PurchaseEntity)
        .toList();
  }
}

class MockSaleRepositoryImpl implements SaleRepository {
  @override
  Future<List<SaleEntity>> getAllSales() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.sales.map((e) => e as SaleEntity).toList();
  }

  @override
  Future<SaleEntity> getSaleById(int id) async {
    return MockData.sales.firstWhere((e) => e.id == id) as SaleEntity;
  }

  @override
  Future<SaleEntity> createSale(Map<String, dynamic> saleData) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.sales.first as SaleEntity;
  }

  @override
  Future<SaleEntity> updateSale(int id, Map<String, dynamic> saleData) async {
    return MockData.sales.firstWhere((e) => e.id == id) as SaleEntity;
  }

  @override
  Future<void> deleteSale(int id) async {
    MockData.sales.removeWhere((e) => e.id == id);
  }

  @override
  Future<List<SaleEntity>> getSalesByCustomer(int customerId) async {
    return MockData.sales
        .where((e) => e.customerId == customerId)
        .map((e) => e as SaleEntity)
        .toList();
  }

  @override
  Future<List<SaleEntity>> getSalesByDateRange(String from, String to) async {
    return MockData.sales.map((e) => e as SaleEntity).toList();
  }

  @override
  Future<List<SaleEntity>> getSalesByMonth(int year, int month) async {
    return MockData.sales.map((e) => e as SaleEntity).toList();
  }

  @override
  Future<List<SaleEntity>> getSalesByYear(int year) async {
    return MockData.sales.map((e) => e as SaleEntity).toList();
  }

  @override
  Future<List<int>> getSaleInvoicePdf(int id) async {
    await Future.delayed(const Duration(seconds: 1));
    return [0, 1, 2, 3];
  }
}

class MockSupplierRepositoryImpl implements SupplierRepository {
  @override
  Future<List<SupplierEntity>> getAllSuppliers() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.suppliers.map((e) => e as SupplierEntity).toList();
  }

  @override
  Future<SupplierEntity> getSupplierById(int id) async {
    return MockData.suppliers.firstWhere((e) => e.id == id) as SupplierEntity;
  }

  @override
  Future<SupplierEntity> createSupplier(SupplierEntity supplier) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final newSupplier = SupplierModel(
      id: MockData.suppliers.length + 1,
      companyId: 1,
      name: supplier.name,
      phone: supplier.phone,
      email: supplier.email,
      address: supplier.address,
      gstNumber: supplier.gstNumber,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    MockData.suppliers.add(newSupplier);
    return newSupplier as SupplierEntity;
  }

  @override
  Future<SupplierEntity> updateSupplier(int id, SupplierEntity supplier) async {
    return supplier;
  }

  @override
  Future<void> deleteSupplier(int id) async {
    MockData.suppliers.removeWhere((e) => e.id == id);
  }
}
