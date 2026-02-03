import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_management/blocs/product/product_bloc.dart';
import 'package:inventory_management/blocs/category/category_bloc.dart';
import 'package:inventory_management/blocs/category/category_event.dart';
import 'package:inventory_management/blocs/category/category_state.dart';
import 'package:inventory_management/blocs/sales/sales_bloc.dart';
import 'package:inventory_management/blocs/sales/sales_event.dart';
import 'package:inventory_management/blocs/sales/sales_state.dart';
import 'package:inventory_management/blocs/customer/customer_bloc.dart';
import 'package:inventory_management/blocs/customer/customer_event.dart';
import 'package:inventory_management/blocs/customer/customer_state.dart';
import 'package:inventory_management/blocs/inventory/inventory_bloc.dart';
import 'package:inventory_management/presentation/screens/customers_screen.dart';
import 'package:inventory_management/presentation/screens/suppliers_screen.dart';
import 'package:inventory_management/presentation/screens/inventory_screen.dart';
import 'package:inventory_management/presentation/screens/products_screen.dart';
import 'package:inventory_management/presentation/screens/categories_screen.dart';
import 'package:inventory_management/presentation/screens/sales_screen.dart';
import 'package:inventory_management/presentation/screens/purchases_screen.dart';
import 'package:inventory_management/presentation/screens/reports_screen.dart';
import 'package:inventory_management/presentation/screens/product_add_screen.dart';
import 'package:inventory_management/presentation/screens/customer_add_screen.dart';
import 'package:inventory_management/presentation/screens/settings_screen.dart';
import 'package:inventory_management/presentation/screens/help_support_screen.dart';
import 'package:inventory_management/blocs/auth/auth_bloc.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Modern blue color palette
  final Color primaryBlue = const Color(0xFF4361EE);
  final Color secondaryBlue = const Color(0xFF3A0CA3);
  final Color accentBlue = const Color(0xFF4CC9F0);
  final Color lightBlue = const Color(0xFF4895EF);
  final Color darkBlue = const Color(0xFF1E40AF);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF1E293B);
  final Color textSecondary = const Color(0xFF64748B);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    context.read<ProductBloc>().add(LoadAllProductsEvent());
    context.read<CategoryBloc>().add(LoadCategoriesEvent());
    context.read<SalesBloc>().add(LoadAllSalesEvent());
    context.read<CustomerBloc>().add(LoadCustomersEvent());
    context.read<InventoryBloc>().add(LoadLowStockEvent());
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 380;
    final isLargeScreen = size.width > 420;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar
            _buildAppBar(),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 16 : 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome Section
                    _buildWelcomeSection(size),
                    const SizedBox(height: 24),

                    // Summary Grid
                    _buildSummaryGrid(size),
                    const SizedBox(height: 24),

                    // Quick Actions
                    _buildQuickActionsSection(size),
                    const SizedBox(height: 24),

                    // Charts Section
                    _buildChartsSection(size),
                    const SizedBox(height: 24),

                    // Recent Alerts
                    _buildRecentAlerts(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProductAddScreen()),
          );
        },
        backgroundColor: primaryBlue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: surfaceColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Menu Button
          GestureDetector(
            onTap: () => _showMenuDrawer(),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.menu, color: primaryBlue, size: 24),
            ),
          ),

          const SizedBox(width: 16),

          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dashboard',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                Text(
                  'StockMaster Pro',
                  style: TextStyle(fontSize: 12, color: textSecondary),
                ),
              ],
            ),
          ),

          // Notifications
          IconButton(
            onPressed: () {},
            icon: Badge(
              label: const Text('3'),
              backgroundColor: Colors.red,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.notifications_outlined,
                  color: textSecondary,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection(Size size) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primaryBlue, secondaryBlue],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryBlue.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning! 👋',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Here\'s your business overview',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.trending_up_rounded,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Stats Row
          BlocBuilder<SalesBloc, SalesState>(
            builder: (context, salesState) {
              double totalRevenue = 0;
              int todaySales = 0;

              if (salesState is SalesLoaded) {
                final today = DateTime.now();
                for (var sale in salesState.sales) {
                  totalRevenue += double.tryParse(sale.totalAmount) ?? 0;
                  final saleDate = DateTime.parse(sale.saleDate);
                  if (saleDate.year == today.year &&
                      saleDate.month == today.month &&
                      saleDate.day == today.day) {
                    todaySales++;
                  }
                }
              }

              return BlocBuilder<CustomerBloc, CustomerState>(
                builder: (context, customerState) {
                  int newCustomers = 0;
                  if (customerState is CustomersLoaded) {
                    final today = DateTime.now();
                    newCustomers = customerState.customers.where((customer) {
                      final createdDate = customer.createdAt;
                      return createdDate.year == today.year &&
                          createdDate.month == today.month &&
                          createdDate.day == today.day;
                    }).length;
                  }

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatCard(
                        '₹${totalRevenue.toStringAsFixed(0)}',
                        'Revenue',
                        Icons.attach_money,
                      ),
                      _buildStatCard(
                        todaySales.toString(),
                        'Sales',
                        Icons.shopping_cart,
                      ),
                      _buildStatCard(
                        newCustomers.toString(),
                        'Customers',
                        Icons.people,
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 16),
            const SizedBox(width: 4),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildSummaryGrid(Size size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Overview',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 16),

        // Large Revenue Card

        // 2x2 Grid of Metrics
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.3,
          children: [
            // Total Products
            BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                String value = '0';
                if (state is ProductsLoaded) {
                  value = state.products.length.toString();
                }
                return _buildMetricCard(
                  title: 'Total Products',
                  value: value,
                  icon: Icons.inventory_2_outlined,
                  color: const Color(0xFFFF6B6B),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductsScreen(),
                    ),
                  ),
                );
              },
            ),

            // Product Categories
            BlocBuilder<CategoryBloc, CategoryState>(
              builder: (context, state) {
                String value = '0';
                if (state is CategoriesLoaded) {
                  value = state.categories.length.toString();
                }
                return _buildMetricCard(
                  title: 'Product Category',
                  value: value,
                  icon: Icons.category_outlined,
                  color: const Color(0xFFFF9F43),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CategoriesScreen(),
                    ),
                  ),
                );
              },
            ),

            // Total Sales
            BlocBuilder<SalesBloc, SalesState>(
              builder: (context, state) {
                String value = '0';
                if (state is SalesLoaded) {
                  value = state.sales.length.toString();
                }
                return _buildMetricCard(
                  title: 'Total Sold',
                  value: value,
                  icon: Icons.shopping_cart_outlined,
                  color: const Color(0xFFFF6B6B),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SalesScreen()),
                  ),
                );
              },
            ),

            // Monthly Income
            BlocBuilder<SalesBloc, SalesState>(
              builder: (context, state) {
                double monthlyIncome = 0;
                if (state is SalesLoaded) {
                  final now = DateTime.now();
                  for (var sale in state.sales) {
                    final saleDate = DateTime.parse(sale.saleDate);
                    if (saleDate.year == now.year &&
                        saleDate.month == now.month) {
                      monthlyIncome += double.tryParse(sale.totalAmount) ?? 0;
                    }
                  }
                }
                return _buildMetricCard(
                  title: 'Monthly income',
                  value: '${(monthlyIncome / 1000).toStringAsFixed(1)}k',
                  icon: Icons.attach_money,
                  color: const Color(0xFFFF9F43),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SalesScreen()),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header: Icon and Title
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 18),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 13,
                      color: textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            const Spacer(),

            // Body: Value and Pill
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.arrow_drop_up, color: Colors.green, size: 14),
                      Text(
                        '15%',
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            Divider(height: 1, color: Colors.grey.shade200),
            const SizedBox(height: 8),

            // Footer: Update Text
            Text(
              'Update: ${DateTime.now().day} ${_getMonthName(DateTime.now().month)} ${DateTime.now().year}',
              style: TextStyle(
                fontSize: 10,
                color: textSecondary.withOpacity(0.7),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }

  Widget _buildQuickActionsSection(Size size) {
    final itemWidth = (size.width - 48) / 4;

    final quickActions = [
      QuickAction(
        title: 'New Sale',
        icon: Icons.point_of_sale_outlined,
        color: Colors.green,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SalesScreen()),
        ),
      ),
      QuickAction(
        title: 'Add Customer',
        icon: Icons.person_add_outlined,
        color: Colors.purple,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CustomerAddScreen()),
        ),
      ),
      QuickAction(
        title: 'Reports',
        icon: Icons.analytics_outlined,
        color: Colors.orange,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ReportsScreen()),
        ),
      ),
      QuickAction(
        title: 'Inventory',
        icon: Icons.inventory_2_outlined,
        color: primaryBlue,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const InventoryScreen()),
        ),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: quickActions.map((action) {
              return _buildQuickAction(action);
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickAction(QuickAction action) {
    return GestureDetector(
      onTap: action.onTap,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  action.color.withOpacity(0.1),
                  action.color.withOpacity(0.2),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(action.icon, color: action.color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            action.title,
            style: TextStyle(
              fontSize: 11,
              color: textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartsSection(Size size) {
    final isSmallScreen = size.width < 380;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Analytics',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 16),

        if (isSmallScreen) ...[
          // For small screens, show charts in column
          Column(
            children: [
              _buildChartCard(
                title: 'Sales Trend',
                icon: Icons.trending_up_outlined,
                chart: _buildSalesChart(),
              ),
              const SizedBox(height: 16),
              _buildChartCard(
                title: 'Stock Status',
                icon: Icons.pie_chart,
                chart: _buildStockChart(),
              ),
            ],
          ),
        ] else ...[
          // For larger screens, show charts in row
          Row(
            children: [
              Expanded(
                child: _buildChartCard(
                  title: 'Sales Trend',
                  icon: Icons.trending_up_outlined,
                  chart: _buildSalesChart(),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildChartCard(
                  title: 'Stock Status',
                  icon: Icons.pie_chart,
                  chart: _buildStockChart(),
                ),
              ),
            ],
          ),
        ],

        const SizedBox(height: 16),
        _buildChartCard(
          title: 'Top Products',
          icon: Icons.star_outline,
          chart: _buildProductsChart(size),
        ),
      ],
    );
  }

  Widget _buildChartCard({
    required String title,
    required IconData icon,
    required Widget chart,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: primaryBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: primaryBlue),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(height: 120, child: chart),
        ],
      ),
    );
  }

  Widget _buildSalesChart() {
    return CustomPaint(
      size: const Size(double.infinity, 100),
      painter: _SalesChartPainter(),
    );
  }

  Widget _buildStockChart() {
    return Row(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: SweepGradient(
              colors: [Colors.green, Colors.orange, Colors.red],
              stops: const [0.6, 0.8, 1.0],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLegendItem('Available (60%)', Colors.green),
              const SizedBox(height: 6),
              _buildLegendItem('Low Stock (20%)', Colors.orange),
              const SizedBox(height: 6),
              _buildLegendItem('Out of Stock (20%)', Colors.red),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProductsChart(Size size) {
    final isSmallScreen = size.width < 380;
    final barWidth = isSmallScreen ? 40.0 : 50.0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildProductBar('iPhone', 85, barWidth),
        _buildProductBar('MacBook', 70, barWidth),
        _buildProductBar('AirPods', 60, barWidth),
        _buildProductBar('iPad', 45, barWidth),
        _buildProductBar('Watch', 35, barWidth),
      ],
    );
  }

  Widget _buildProductBar(String label, double height, double width) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [primaryBlue, lightBlue],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem(String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 10,
              color: textSecondary,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildRecentAlerts() {
    final alerts = [
      AlertItem(
        title: 'Low Stock Alert',
        description: 'iPhone 13 Pro - Only 2 left',
        time: '2 hours ago',
        type: AlertType.warning,
      ),
      AlertItem(
        title: 'New Order',
        description: 'Order #1234 - ₹299.99',
        time: '1 hour ago',
        type: AlertType.info,
      ),
      AlertItem(
        title: 'Stock Expiry',
        description: 'Battery packs expiring soon',
        time: '30 mins ago',
        type: AlertType.error,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Alerts',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: textPrimary,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'View All',
                style: TextStyle(
                  color: primaryBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...alerts.map((alert) => _buildAlertItem(alert)).toList(),
      ],
    );
  }

  Widget _buildAlertItem(AlertItem alert) {
    Color alertColor;
    IconData alertIcon;

    switch (alert.type) {
      case AlertType.warning:
        alertColor = Colors.orange;
        alertIcon = Icons.warning_amber_rounded;
        break;
      case AlertType.error:
        alertColor = Colors.red;
        alertIcon = Icons.error_outline_rounded;
        break;
      case AlertType.info:
        alertColor = primaryBlue;
        alertIcon = Icons.info_outline_rounded;
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: alertColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(alertIcon, color: alertColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  alert.description,
                  style: TextStyle(fontSize: 12, color: textSecondary),
                ),
              ],
            ),
          ),
          Text(
            alert.time,
            style: TextStyle(
              fontSize: 10,
              color: textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _showMenuDrawer() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildMenuDrawer(),
    );
  }

  Widget _buildMenuDrawer() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 20),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Menu Items
            _buildMenuTile(
              Icons.inventory_2_outlined,
              'Inventory',
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const InventoryScreen(),
                ),
              ),
            ),
            _buildMenuTile(
              Icons.shopping_bag_outlined,
              'Products',
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProductsScreen()),
              ),
            ),
            _buildMenuTile(
              Icons.category_outlined,
              'Categories',
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CategoriesScreen(),
                ),
              ),
            ),
            _buildMenuTile(
              Icons.shopping_cart_outlined,
              'Sales',
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SalesScreen()),
              ),
            ),
            _buildMenuTile(
              Icons.shopping_basket_outlined,
              'Purchases',
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PurchasesScreen(),
                ),
              ),
            ),
            _buildMenuTile(
              Icons.people_outlined,
              'Customers',
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CustomersScreen(),
                ),
              ),
            ),
            _buildMenuTile(
              Icons.support,
              'Suppliers',
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SuppliersScreen(),
                ),
              ),
            ),
            _buildMenuTile(
              Icons.analytics_outlined,
              'Reports',
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ReportsScreen()),
              ),
            ),
            _buildMenuTile(
              Icons.settings_outlined,
              'Settings',
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              ),
            ),

            const SizedBox(height: 16),
            Divider(color: Colors.grey.shade300),

            _buildMenuTile(
              Icons.help_outline,
              'Help & Support',
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HelpSupportScreen(),
                ),
              ),
            ),
            _buildMenuTile(Icons.logout_outlined, 'Logout', () {
              context.read<AuthBloc>().add(LogoutEvent());
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => const InventoryScreen(),
                ),
                (route) => false,
              );
            }),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: primaryBlue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: primaryBlue, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: textPrimary,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}

// Custom Painter for Sales Chart
class _SalesChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF4361EE)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    final points = [
      Offset(0, size.height * 0.7),
      Offset(size.width * 0.25, size.height * 0.4),
      Offset(size.width * 0.5, size.height * 0.6),
      Offset(size.width * 0.75, size.height * 0.3),
      Offset(size.width, size.height * 0.5),
    ];

    final path = Path();
    path.moveTo(points[0].dx, points[0].dy);

    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }

    canvas.drawPath(path, paint);

    // Draw points
    final pointPaint = Paint()
      ..color = const Color(0xFF4361EE)
      ..style = PaintingStyle.fill;

    for (final point in points) {
      canvas.drawCircle(point, 3, pointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Mini Chart Painter for Revenue Card
class _MiniChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    final points = [
      Offset(0, size.height * 0.6),
      Offset(size.width * 0.2, size.height * 0.4),
      Offset(size.width * 0.4, size.height * 0.7),
      Offset(size.width * 0.6, size.height * 0.3),
      Offset(size.width * 0.8, size.height * 0.5),
      Offset(size.width, size.height * 0.2),
    ];

    final path = Path();
    path.moveTo(points[0].dx, points[0].dy);

    for (int i = 1; i < points.length; i++) {
      final p0 = points[i - 1];
      final p1 = points[i];
      final cp1 = Offset(p0.dx + (p1.dx - p0.dx) / 2, p0.dy);
      final cp2 = Offset(p0.dx + (p1.dx - p0.dx) / 2, p1.dy);
      path.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, p1.dx, p1.dy);
    }

    canvas.drawPath(path, paint);

    // Draw dot at peak
    final dotPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(points[3], 4, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Data Models
class QuickAction {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  QuickAction({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}

class AlertItem {
  final String title;
  final String description;
  final String time;
  final AlertType type;

  AlertItem({
    required this.title,
    required this.description,
    required this.time,
    required this.type,
  });
}

enum AlertType { warning, error, info }
