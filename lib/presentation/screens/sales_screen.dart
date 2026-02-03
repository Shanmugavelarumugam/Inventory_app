import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:inventory_management/blocs/sales/sales_bloc.dart';
import 'package:inventory_management/blocs/sales/sales_event.dart';
import 'package:inventory_management/blocs/sales/sales_state.dart';
import 'package:inventory_management/domain/entities/sale_entity.dart';
import 'package:inventory_management/presentation/screens/customer_add_screen.dart';
import 'package:inventory_management/presentation/screens/reports_screen.dart';
import 'package:inventory_management/presentation/screens/sales_add_screen.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:inventory_management/presentation/screens/invoices_screen.dart';
import 'package:inventory_management/presentation/screens/returns_screen.dart';

class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  // Modern blue color palette (matching InventoryScreen)
  final Color primaryBlue = const Color(0xFF4361EE);
  final Color secondaryBlue = const Color(0xFF3A0CA3);
  final Color accentBlue = const Color(0xFF4CC9F0);
  final Color lightBlue = const Color(0xFF4895EF);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF1E293B);
  final Color textSecondary = const Color(0xFF64748B);
  final Color successGreen = const Color(0xFF10B981);
  final Color warningOrange = const Color(0xFFF59E0B);
  final Color errorRed = const Color(0xFFEF4444);

  // Filter states
  String _selectedFilter = 'Today';
  final List<String> _filters = ['Today', 'This Week', 'This Month', 'Custom'];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Keep original logic: Load sales on init
    context.read<SalesBloc>().add(LoadAllSalesEvent());
  }

  // Helper to calculate summary data based on loaded sales
  Map<String, dynamic> _calculateSummary(List<SaleEntity> sales) {
    double todaySales = 0;
    double weekSales = 0;
    int pendingOrders = 0;
    double totalRevenue = 0;

    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final weekStart = now.subtract(Duration(days: now.weekday - 1));

    for (var sale in sales) {
      final amount = double.tryParse(sale.totalAmount) ?? 0.0;
      final date = DateTime.parse(sale.saleDate);
      final status = sale.paymentStatus.toLowerCase();

      totalRevenue += amount;

      if (date.isAfter(todayStart)) {
        todaySales += amount;
      }
      if (date.isAfter(weekStart)) {
        weekSales += amount;
      }
      if (status == 'pending') {
        pendingOrders++;
      }
    }

    final avgOrder = sales.isEmpty ? 0.0 : totalRevenue / sales.length;

    return {
      'today': todaySales,
      'week': weekSales,
      'pending': pendingOrders,
      'avg': avgOrder,
    };
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 380;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar
            _buildAppBar(),

            // Main Content
            Expanded(
              child: BlocListener<SalesBloc, SalesState>(
                listener: (context, state) {
                  if (state is SalePdfLoaded) {
                    _saveAndOpenPdf(state.pdfData);
                  } else if (state is SalesError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: errorRed,
                      ),
                    );
                  }
                },
                child: BlocBuilder<SalesBloc, SalesState>(
                  builder: (context, state) {
                    if (state is SalesLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is SalesError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 48,
                              color: errorRed,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Error: ${state.message}',
                              style: TextStyle(color: textSecondary),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                context.read<SalesBloc>().add(
                                  LoadAllSalesEvent(),
                                );
                              },
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      );
                    } else if (state is SalesLoaded) {
                      final sales = state.sales;
                      final filteredOrders = _getFilteredOrders(sales);
                      final summary = _calculateSummary(sales);

                      return CustomScrollView(
                        physics: const BouncingScrollPhysics(),
                        slivers: [
                          // Search Bar
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: isSmallScreen ? 16 : 20,
                                vertical: 16,
                              ),
                              child: _buildSearchBar(),
                            ),
                          ),

                          // Summary Grid
                          SliverToBoxAdapter(
                            child: _buildSummaryGrid(size, summary),
                          ),

                          // Quick Actions
                          SliverToBoxAdapter(
                            child: _buildQuickActionsSection(isSmallScreen),
                          ),

                          // Recent Orders Header
                          SliverToBoxAdapter(
                            child: _buildListHeader(filteredOrders.length),
                          ),

                          // Recent Orders List
                          SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) => Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isSmallScreen ? 16 : 20,
                                  vertical:
                                      6, // Reduced vertical padding for tighter list
                                ),
                                child: _buildOrderItem(filteredOrders[index]),
                              ),
                              childCount: filteredOrders.length,
                            ),
                          ),

                          // Bottom padding
                          const SliverToBoxAdapter(child: SizedBox(height: 80)),
                        ],
                      );
                    }
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: FloatingActionButton(
          onPressed: _createNewSale,
          backgroundColor: primaryBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.point_of_sale, color: Colors.white),
        ),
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
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back_ios_new, color: textPrimary, size: 20),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sales',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                Text(
                  'Transaction History',
                  style: TextStyle(fontSize: 12, color: textSecondary),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: _showSalesAnalytics,
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.bar_chart, color: primaryBlue, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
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
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search orders, customers...',
          hintStyle: TextStyle(color: textSecondary, fontSize: 14),
          prefixIcon: Icon(Icons.search, color: textSecondary),
          suffixIcon: IconButton(
            icon: Icon(Icons.filter_list, color: primaryBlue),
            onPressed: _showFilterDialog,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
      ),
    );
  }

  Widget _buildSummaryGrid(Size size, Map<String, dynamic> summary) {
    // Exactly matching InventoryScreen's responsive layout
    final crossAxisCount = size.width < 600 ? 2 : 4;
    final childAspectRatio = size.width < 380 ? 2.0 : 2.2;

    final cards = [
      _SummaryCardData(
        title: 'Today\'s Sales',
        value: '₹${summary['today'].toStringAsFixed(0)}',
        icon: Icons.today,
        color: successGreen,
      ),
      _SummaryCardData(
        title: 'This Week',
        value: '₹${summary['week'].toStringAsFixed(0)}',
        icon: Icons.calendar_view_week,
        color: primaryBlue,
      ),
      _SummaryCardData(
        title: 'Pending',
        value: summary['pending'].toString(),
        icon: Icons.pending_actions,
        color: warningOrange,
      ),
      _SummaryCardData(
        title: 'Avg. Order',
        value: '₹${summary['avg'].toStringAsFixed(0)}',
        icon: Icons.analytics,
        color: const Color(0xFF7209B7),
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: size.width < 380 ? 16 : 20,
        vertical: 8, // Reduced top vertical padding
      ),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: childAspectRatio,
        children: cards.map((card) => _buildSummaryCard(card)).toList(),
      ),
    );
  }

  Widget _buildSummaryCard(_SummaryCardData card) {
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: card.color.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(card.icon, color: card.color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      card.value,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    card.title,
                    style: TextStyle(
                      fontSize: 11,
                      color: textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionsSection(bool isSmallScreen) {
    final quickActions = [
      _QuickActionData(
        title: 'New Sale',
        icon: Icons.point_of_sale_outlined,
        color: successGreen,
        onTap: _createNewSale,
      ),
      _QuickActionData(
        title: 'Add Customer',
        icon: Icons.person_add_outlined,
        color: primaryBlue,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CustomerAddScreen()),
          );
        },
      ),
      _QuickActionData(
        title: 'Reports',
        icon: Icons.analytics_outlined,
        color: Colors.purple,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ReportsScreen()),
          );
        },
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isSmallScreen ? 16 : 20,
        vertical: 16,
      ),
      child: Column(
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
          const SizedBox(height: 12),
          Row(
            children: quickActions.map((action) {
              return Expanded(
                child: GestureDetector(
                  onTap: action.onTap,
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.withOpacity(0.1)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: action.color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            action.icon,
                            color: action.color,
                            size: 24,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          action.title,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildListHeader(int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Recent Transactions ($count)',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: textPrimary,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              children: [
                Icon(Icons.filter_list, size: 14, color: textSecondary),
                const SizedBox(width: 4),
                Text(
                  _selectedFilter,
                  style: TextStyle(
                    fontSize: 12,
                    color: textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(SaleEntity order) {
    Color statusColor;
    IconData statusIcon;

    switch (order.paymentStatus.toLowerCase()) {
      case 'completed':
      case 'paid':
        statusColor = successGreen;
        statusIcon = Icons.check_circle_outline;
        break;
      case 'pending':
        statusColor = warningOrange;
        statusIcon = Icons.access_time;
        break;
      case 'cancelled':
        statusColor = errorRed;
        statusIcon = Icons.cancel_outlined;
        break;
      default:
        statusColor = textSecondary;
        statusIcon = Icons.help_outline;
    }

    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _showOrderDetails(order),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(statusIcon, color: statusColor, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          order.billNo,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                          ),
                        ),
                        Text(
                          '₹${order.totalAmount}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Customer #${order.customerId}',
                          style: TextStyle(color: textSecondary, fontSize: 13),
                        ),
                        Text(
                          DateFormat(
                            'dd MMM',
                          ).format(DateTime.parse(order.saleDate)),
                          style: TextStyle(color: textSecondary, fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, color: textSecondary.withOpacity(0.5)),
            ],
          ),
        ),
      ),
    );
  }

  List<SaleEntity> _getFilteredOrders(List<SaleEntity> sales) {
    List<SaleEntity> filtered = List.from(sales);

    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((order) {
        return order.billNo.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            order.customerId.toString().contains(_searchQuery);
      }).toList();
    }

    // Sort by date desc
    filtered.sort(
      (a, b) =>
          DateTime.parse(b.saleDate).compareTo(DateTime.parse(a.saleDate)),
    );

    return filtered;
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Filter Transactions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              ..._filters.map(
                (filter) => ListTile(
                  title: Text(filter),
                  trailing: _selectedFilter == filter
                      ? Icon(Icons.check, color: primaryBlue)
                      : null,
                  onTap: () {
                    setState(() => _selectedFilter = filter);
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _showOrderDetails(SaleEntity order) {
    // Using a bottom sheet for details to suffice "Small & Beautiful"
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  Text(
                    'Order Details',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: textPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildDetailRow('Bill No', order.billNo),
                  _buildDetailRow('Total Amount', '₹${order.totalAmount}'),
                  _buildDetailRow('Status', order.paymentStatus),
                  _buildDetailRow(
                    'Date',
                    DateFormat(
                      'dd MMM yyyy, hh:mm a',
                    ).format(DateTime.parse(order.saleDate)),
                  ),
                  const Divider(height: 32),
                  Text(
                    'Items (${order.items.length})',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...order.items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${item.productName} (x${item.quantity})',
                            style: TextStyle(color: textPrimary),
                          ),
                          Text(
                            '₹${item.subtotal}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: textSecondary)),
          Text(
            value,
            style: TextStyle(color: textPrimary, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard(String title, List<Widget> children) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  void _showSalesAnalytics() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'Sales Analytics',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Placeholder for analytics chart
                    Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.bar_chart,
                              size: 48,
                              color: textSecondary,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Sales Chart',
                              style: TextStyle(color: textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Action methods
  void _handleQuickAction(String action) {
    switch (action) {
      case 'New Sale':
        _createNewSale();
        break;
      case 'Add Customer':
        _addCustomer();
        break;
      case 'Invoices':
        _viewInvoices();
        break;
      case 'Returns':
        _processReturns();
        break;
    }
  }

  void _createNewSale() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SalesAddScreen()),
    );
  }

  void _addCustomer() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CustomerAddScreen()),
    );
  }

  void _viewInvoices() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const InvoicesScreen()),
    );
  }

  void _processReturns() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ReturnsScreen()),
    );
  }

  void _editOrder(SaleEntity order) {
    // For now, we can reuse SalesAddScreen for editing if supported,
    // or just navigate there. Ideally pass the order to edit.
    // Assuming SalesAddScreen accepts an optional argument or we just open it for now.
    // Given the current context, opening SalesAddScreen is the best approximation.
    Navigator.push(
      context,
      MaterialPageRoute(
        // TODO: Pass the order to edit when SalesAddScreen supports it
        builder: (context) => const SalesAddScreen(),
      ),
    );
  }

  void _generateInvoice(SaleEntity order) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Downloading invoice...'),
        behavior: SnackBarBehavior.floating,
      ),
    );
    context.read<SalesBloc>().add(GetSalePdfEvent(order.id));
  }

  Future<void> _saveAndOpenPdf(List<int> bytes) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File(
        '${directory.path}/invoice_${DateTime.now().millisecondsSinceEpoch}.pdf',
      );
      await file.writeAsBytes(bytes, flush: true);
      await OpenFile.open(file.path);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not open PDF: $e'),
          backgroundColor: errorRed,
        ),
      );
    }
  }

  void _completeOrder(SaleEntity order) {
    // Logic to complete order via BLoC would go here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order ${order.billNo} completed'),
        backgroundColor: successGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
    Navigator.pop(context);
  }

  void _cancelOrder(SaleEntity order) {
    // Logic to cancel order via BLoC
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order ${order.billNo} cancelled'),
        backgroundColor: errorRed,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
    Navigator.pop(context);
  }

  String _formatDateShort(DateTime date) {
    return '${date.day}/${date.month}';
  }
}

// Data Classes for internal UI usage
class _SummaryCardData {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  _SummaryCardData({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class _QuickActionData {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  _QuickActionData({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
