import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:inventory_management/blocs/auth/auth_bloc.dart';
import 'package:inventory_management/blocs/supplier/supplier_bloc.dart';
import 'package:inventory_management/blocs/inventory/inventory_bloc.dart';
import 'package:inventory_management/blocs/product/product_bloc.dart';
import 'package:inventory_management/blocs/purchase/purchase_bloc.dart';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/data/datasources/remote/auth_remote_datasource.dart';
import 'package:inventory_management/data/datasources/remote/supplier_remote_datasource.dart';
import 'package:inventory_management/data/datasources/remote/inventory_remote_datasource.dart';
import 'package:inventory_management/data/datasources/remote/product_remote_datasource.dart';
import 'package:inventory_management/data/datasources/remote/purchase_remote_datasource.dart';
import 'package:inventory_management/data/repositories/auth_repository_impl.dart';
import 'package:inventory_management/data/repositories/supplier_repository_impl.dart';
import 'package:inventory_management/data/repositories/inventory_repository_impl.dart';
import 'package:inventory_management/data/repositories/product_repository_impl.dart';
import 'package:inventory_management/data/repositories/purchase_repository_impl.dart';
import 'package:inventory_management/domain/repositories/auth_repository.dart';
import 'package:inventory_management/domain/repositories/supplier_repository.dart';
import 'package:inventory_management/domain/repositories/inventory_repository.dart';
import 'package:inventory_management/domain/repositories/product_repository.dart';
import 'package:inventory_management/domain/repositories/purchase_repository.dart';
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

  // ========================
  // Repositories
  // ========================
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: getIt(),
      preferences: getIt(),
      apiClient: getIt(),
    ),
  );

  getIt.registerLazySingleton<SupplierRepository>(
    () => SupplierRepositoryImpl(remoteDataSource: getIt()),
  );

  getIt.registerLazySingleton<InventoryRepository>(
    () => InventoryRepositoryImpl(remoteDataSource: getIt()),
  );

  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(remoteDataSource: getIt()),
  );

  getIt.registerLazySingleton<PurchaseRepository>(
    () => PurchaseRepositoryImpl(remoteDataSource: getIt()),
  );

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
}
