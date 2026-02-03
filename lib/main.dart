import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_management/blocs/auth/auth_bloc.dart';
import 'package:inventory_management/blocs/supplier/supplier_bloc.dart';
import 'package:inventory_management/blocs/product/product_bloc.dart';
import 'package:inventory_management/blocs/inventory/inventory_bloc.dart';
import 'package:inventory_management/blocs/category/category_bloc.dart';
import 'package:inventory_management/blocs/customer/customer_bloc.dart';
import 'package:inventory_management/blocs/sales/sales_bloc.dart';
import 'package:inventory_management/blocs/purchase/purchase_bloc.dart';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/domain/entities/product_entity.dart';

import 'package:inventory_management/presentation/screens/login_screen.dart';
import 'package:inventory_management/presentation/screens/product_add_screen.dart';
import 'package:inventory_management/presentation/screens/product_edit_screen.dart';
import 'package:inventory_management/presentation/widgets/bottom_nav_bar.dart';
import 'package:inventory_management/presentation/screens/purchase_add_screen.dart';
import 'package:inventory_management/presentation/screens/purchase_edit_screen.dart';
import 'package:inventory_management/presentation/screens/purchase_details_screen.dart';
import 'package:inventory_management/domain/entities/purchase_entity.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();

  // Initialize auth token if user is logged in
  final authRepository = di.getIt<AuthBloc>().authRepository;
  final apiClient = di.getIt<ApiClient>();
  final token = await authRepository.getToken();
  if (token.isNotEmpty) {
    apiClient.setAuthToken(token);
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (context) => di.getIt<AuthBloc>()),
        BlocProvider<SupplierBloc>(
          create: (context) => di.getIt<SupplierBloc>(),
        ),
        BlocProvider<ProductBloc>(create: (context) => di.getIt<ProductBloc>()),
        BlocProvider<InventoryBloc>(
          create: (context) => di.getIt<InventoryBloc>(),
        ),
        BlocProvider<CategoryBloc>(
          create: (context) => di.getIt<CategoryBloc>(),
        ),
        BlocProvider<CustomerBloc>(
          create: (context) => di.getIt<CustomerBloc>(),
        ),
        BlocProvider<SalesBloc>(create: (context) => di.getIt<SalesBloc>()),
        BlocProvider<PurchaseBloc>(
          create: (context) => di.getIt<PurchaseBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'ERP App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        home: const AuthWrapper(),
        routes: {
          '/add-product': (context) => const ProductAddScreen(),
          '/edit-product': (context) => ProductEditScreen(
            product:
                ModalRoute.of(context)!.settings.arguments as ProductEntity,
          ),
          '/add-purchase': (context) => const PurchaseAddScreen(),
          '/edit-purchase': (context) => PurchaseEditScreen(
            purchase:
                ModalRoute.of(context)!.settings.arguments as PurchaseEntity,
          ),
          '/purchase-details': (context) => const PurchaseDetailsScreen(),
        },
      ),
    );
  }
}

// Wrapper widget to check auth status and show appropriate screen
class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  @override
  void initState() {
    super.initState();
    // Check authentication status on app start
    context.read<AuthBloc>().add(CheckAuthStatusEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthLoading || state is AuthInitial) {
          // Show loading while checking auth status
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is AuthAuthenticated) {
          // User is logged in, show main app with bottom nav
          return const MainApp();
        }

        // User is not logged in, show login screen
        return const MainApp();
      },
    );
  }
}
