import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:inventory_management/blocs/auth/auth_bloc.dart';
import 'package:inventory_management/blocs/supplier/supplier_bloc.dart';
import 'package:inventory_management/blocs/inventory/inventory_bloc.dart';
import 'package:inventory_management/blocs/product/product_bloc.dart';
import 'package:inventory_management/blocs/purchase/purchase_bloc.dart';
import 'package:inventory_management/blocs/category/category_bloc.dart';
import 'package:inventory_management/blocs/customer/customer_bloc.dart';
import 'package:inventory_management/blocs/sales/sales_bloc.dart';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/data/datasources/remote/auth_remote_datasource.dart';
import 'package:inventory_management/data/datasources/remote/supplier_remote_datasource.dart';
import 'package:inventory_management/data/datasources/remote/inventory_remote_datasource.dart';
import 'package:inventory_management/data/datasources/remote/product_remote_datasource.dart';
import 'package:inventory_management/data/datasources/remote/purchase_remote_datasource.dart';
import 'package:inventory_management/data/datasources/remote/category_remote_datasource.dart';
import 'package:inventory_management/data/datasources/remote/customer_remote_datasource.dart';
import 'package:inventory_management/data/datasources/remote/sale_remote_datasource.dart';

import 'package:inventory_management/domain/repositories/auth_repository.dart';
import 'package:inventory_management/domain/repositories/supplier_repository.dart';
import 'package:inventory_management/domain/repositories/inventory_repository.dart';
import 'package:inventory_management/domain/repositories/product_repository.dart';
import 'package:inventory_management/domain/repositories/purchase_repository.dart';
import 'package:inventory_management/domain/repositories/category_repository.dart';
import 'package:inventory_management/domain/repositories/customer_repository.dart';
import 'package:inventory_management/domain/repositories/sale_repository.dart';
import 'package:inventory_management/domain/usecases/get_all_categories_usecase.dart';
import 'package:inventory_management/domain/usecases/get_category_by_id_usecase.dart';
import 'package:inventory_management/domain/usecases/create_category_usecase.dart';
import 'package:inventory_management/domain/usecases/update_category_usecase.dart';
import 'package:inventory_management/domain/usecases/delete_category_usecase.dart';
import 'package:inventory_management/domain/usecases/get_all_customers_usecase.dart';
import 'package:inventory_management/domain/usecases/get_customer_by_id_usecase.dart';
import 'package:inventory_management/domain/usecases/create_customer_usecase.dart';
import 'package:inventory_management/domain/usecases/update_customer_usecase.dart';
import 'package:inventory_management/domain/usecases/delete_customer_usecase.dart';
import 'package:inventory_management/domain/usecases/login_usecase.dart';
import 'package:inventory_management/domain/usecases/get_all_suppliers_usecase.dart';
import 'package:inventory_management/domain/usecases/get_supplier_by_id_usecase.dart';
import 'package:inventory_management/domain/usecases/create_supplier_usecase.dart';
import 'package:inventory_management/domain/usecases/update_supplier_usecase.dart';
import 'package:inventory_management/domain/usecases/delete_supplier_usecase.dart';
import 'package:inventory_management/domain/usecases/get_low_stock_usecase.dart';
import 'package:inventory_management/domain/usecases/get_inventory_summary_usecase.dart';
import 'package:inventory_management/domain/usecases/create_product_usecase.dart';
import 'package:inventory_management/domain/usecases/get_product_by_id_usecase.dart';
import 'package:inventory_management/domain/usecases/get_all_products_usecase.dart';
import 'package:inventory_management/domain/usecases/update_product_usecase.dart';
import 'package:inventory_management/domain/usecases/delete_product_usecase.dart';
import 'package:inventory_management/domain/usecases/create_purchase_usecase.dart';
import 'package:inventory_management/domain/usecases/get_all_purchases_usecase.dart';
import 'package:inventory_management/domain/usecases/get_purchase_by_id_usecase.dart';
import 'package:inventory_management/domain/usecases/update_purchase_usecase.dart';
import 'package:inventory_management/domain/usecases/delete_purchase_usecase.dart';
import 'package:inventory_management/domain/usecases/get_purchase_pdf_usecase.dart';
import 'package:inventory_management/domain/usecases/get_all_sales_usecase.dart';
import 'package:inventory_management/domain/usecases/get_sale_pdf_usecase.dart';

import 'package:inventory_management/data/repositories/mock/mock_repositories.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  // ========================
  // External Dependencies
  // ========================
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton(() => sharedPreferences);

  // ========================
  // Core Services
  // ========================
  getIt.registerLazySingleton(
    () => ApiClient(baseUrl: 'http://192.168.1.6:4000'),
  );

  // ========================
  // Data Sources
  // ========================
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(apiClient: getIt()),
  );

  getIt.registerLazySingleton<SupplierRemoteDataSource>(
    () => SupplierRemoteDataSourceImpl(apiClient: getIt()),
  );

  getIt.registerLazySingleton<InventoryRemoteDataSource>(
    () => InventoryRemoteDataSource(apiClient: getIt()),
  );

  getIt.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSource(apiClient: getIt()),
  );

  getIt.registerLazySingleton<PurchaseRemoteDataSource>(
    () => PurchaseRemoteDataSource(apiClient: getIt()),
  );

  getIt.registerLazySingleton<CategoryRemoteDataSource>(
    () => CategoryRemoteDataSource(apiClient: getIt()),
  );

  getIt.registerLazySingleton<CustomerRemoteDataSource>(
    () => CustomerRemoteDataSource(apiClient: getIt()),
  );

  getIt.registerLazySingleton<SaleRemoteDataSource>(
    () => SaleRemoteDataSource(apiClient: getIt()),
  );

  // ========================
  // Repositories
  // ========================
  getIt.registerLazySingleton<AuthRepository>(() => MockAuthRepositoryImpl());

  getIt.registerLazySingleton<SupplierRepository>(
    () => MockSupplierRepositoryImpl(),
  );

  getIt.registerLazySingleton<InventoryRepository>(
    () => MockInventoryRepositoryImpl(),
  );

  getIt.registerLazySingleton<ProductRepository>(
    () => MockProductRepositoryImpl(),
  );

  getIt.registerLazySingleton<PurchaseRepository>(
    () => MockPurchaseRepositoryImpl(),
  );

  getIt.registerLazySingleton<CategoryRepository>(
    () => MockCategoryRepositoryImpl(),
  );

  getIt.registerLazySingleton<CustomerRepository>(
    () => MockCustomerRepositoryImpl(),
  );

  getIt.registerLazySingleton<SaleRepository>(() => MockSaleRepositoryImpl());

  // ========================
  // Use Cases
  // ========================
  // Auth Use Cases
  getIt.registerLazySingleton(() => LoginUseCase(repository: getIt()));

  // Supplier Use Cases
  getIt.registerLazySingleton(
    () => GetAllSuppliersUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => GetSupplierByIdUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(() => CreateSupplierUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => UpdateSupplierUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => DeleteSupplierUseCase(repository: getIt()));

  // Inventory Use Cases
  getIt.registerLazySingleton(() => GetLowStockUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => GetInventorySummaryUseCase(repository: getIt()),
  );

  // Product Use Cases
  getIt.registerLazySingleton(() => CreateProductUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => GetProductByIdUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => GetAllProductsUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => UpdateProductUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => DeleteProductUseCase(repository: getIt()));

  // Purchase Use Cases
  getIt.registerLazySingleton(() => CreatePurchaseUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => GetAllPurchasesUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => GetPurchaseByIdUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(() => UpdatePurchaseUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => DeletePurchaseUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => GetPurchasePdfUseCase(repository: getIt()));

  // Category Use Cases
  getIt.registerLazySingleton(
    () => GetAllCategoriesUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => GetCategoryByIdUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(() => CreateCategoryUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => UpdateCategoryUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => DeleteCategoryUseCase(repository: getIt()));

  // Customer Use Cases
  getIt.registerLazySingleton(
    () => GetAllCustomersUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => GetCustomerByIdUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(() => CreateCustomerUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => UpdateCustomerUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => DeleteCustomerUseCase(repository: getIt()));

  // Sales Use Cases
  getIt.registerLazySingleton(() => GetAllSalesUseCase(getIt()));
  getIt.registerLazySingleton(() => GetSalePdfUseCase(getIt()));

  // ========================
  // Blocs
  // ========================
  getIt.registerFactory(
    () => AuthBloc(loginUseCase: getIt(), authRepository: getIt()),
  );

  getIt.registerFactory(
    () => SupplierBloc(
      getAllSuppliersUseCase: getIt(),
      getSupplierByIdUseCase: getIt(),
      createSupplierUseCase: getIt(),
      updateSupplierUseCase: getIt(),
      deleteSupplierUseCase: getIt(),
    ),
  );

  getIt.registerFactory(
    () => InventoryBloc(
      getLowStockUseCase: getIt(),
      getInventorySummaryUseCase: getIt(),
    ),
  );

  getIt.registerFactory(
    () => ProductBloc(
      getAllProductsUseCase: getIt(),
      createProductUseCase: getIt(),
      updateProductUseCase: getIt(),
      deleteProductUseCase: getIt(),
    ),
  );

  getIt.registerFactory(
    () => PurchaseBloc(
      getAllPurchasesUseCase: getIt(),
      createPurchaseUseCase: getIt(),
      getPurchaseByIdUseCase: getIt(),
      updatePurchaseUseCase: getIt(),
      deletePurchaseUseCase: getIt(),
      getPurchasePdfUseCase: getIt(),
    ),
  );

  getIt.registerFactory(
    () => CategoryBloc(
      getAllCategoriesUseCase: getIt(),
      getCategoryByIdUseCase: getIt(),
      createCategoryUseCase: getIt(),
      updateCategoryUseCase: getIt(),
      deleteCategoryUseCase: getIt(),
    ),
  );

  getIt.registerFactory(
    () => CustomerBloc(
      getAllCustomersUseCase: getIt(),
      getCustomerByIdUseCase: getIt(),
      createCustomerUseCase: getIt(),
      updateCustomerUseCase: getIt(),
      deleteCustomerUseCase: getIt(),
    ),
  );

  getIt.registerFactory(
    () => SalesBloc(
      getAllSalesUseCase: getIt(),
      saleRepository: getIt(),
      getSalePdfUseCase: getIt(),
    ),
  );
}
