import 'package:flutter/material.dart';

class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  // Modern color palette
  final Color primaryColor = const Color(0xFF4361EE);
  final Color secondaryColor = const Color(0xFF3A0CA3);
  final Color accentColor = const Color(0xFF7209B7);
  final Color backgroundColor = const Color(0xFFF8F9FA);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF212529);
  final Color textSecondary = const Color(0xFF6C757D);
  final Color successColor = const Color(0xFF4CAF50);
  final Color warningColor = const Color(0xFFFF9800);
  final Color errorColor = const Color(0xFFF44336);

  // Sample data
  final List<SalesSummary> summaryCards = [
    SalesSummary(
      title: 'Today\'s Sales',
      value: '\$2,847',
      icon: Icons.today_outlined,
      color: Colors.green,
      trend: '+12%',
    ),
    SalesSummary(
      title: 'This Week',
      value: '\$15,672',
      icon: Icons.calendar_today_outlined,
      color: Colors.blue,
      trend: '+8%',
    ),
    SalesSummary(
      title: 'Pending Orders',
      value: '18',
      icon: Icons.pending_actions_outlined,
      color: Colors.orange,
      trend: '-2%',
    ),
    SalesSummary(
      title: 'Avg. Order',
      value: '\$245',
      icon: Icons.trending_up_outlined,
      color: Colors.purple,
      trend: '+5%',
    ),
  ];

  final List<SaleOrder> recentOrders = [
    SaleOrder(
      id: 'INV-0012',
      customer: 'Tech Solutions Inc.',
      amount: 1250.00,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      status: OrderStatus.completed,
      items: 3,
    ),
    SaleOrder(
      id: 'INV-0011',
      customer: 'Mobile World',
      amount: 899.99,
      date: DateTime.now().subtract(const Duration(hours: 5)),
      status: OrderStatus.pending,
      items: 2,
    ),
    SaleOrder(
      id: 'INV-0010',
      customer: 'Gadget Store',
      amount: 3450.00,
      date: DateTime.now().subtract(const Duration(days: 1)),
      status: OrderStatus.completed,
      items: 5,
    ),
    SaleOrder(
      id: 'INV-0009',
      customer: 'Electro Hub',
      amount: 567.50,
      date: DateTime.now().subtract(const Duration(days: 1)),
      status: OrderStatus.cancelled,
      items: 1,
    ),
    SaleOrder(
      id: 'INV-0008',
      customer: 'Smart Devices',
      amount: 2345.75,
      date: DateTime.now().subtract(const Duration(days: 2)),
      status: OrderStatus.completed,
      items: 4,
    ),
  ];

  final List<QuickSaleAction> quickActions = [
    QuickSaleAction(
      title: 'New Sale',
      icon: Icons.point_of_sale_outlined,
      color: Colors.green,
    ),
    QuickSaleAction(
      title: 'Add Customer',
      icon: Icons.person_add_outlined,
      color: Colors.blue,
    ),
    QuickSaleAction(
      title: 'Invoices',
      icon: Icons.receipt_long_outlined,
      color: Colors.orange,
    ),
    QuickSaleAction(
      title: 'Returns',
      icon: Icons.assignment_return_outlined,
      color: Colors.purple,
    ),
    QuickSaleAction(
      title: 'Reports',
      icon: Icons.analytics_outlined,
      color: Colors.red,
    ),
  ];

  String _selectedFilter = 'Today';
  final List<String> _filters = ['Today', 'This Week', 'This Month', 'Custom'];
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 360;
    final bool isMediumScreen = screenWidth < 400;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: _buildAppBar(),
      body: _buildBody(isSmallScreen, isMediumScreen, screenWidth),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        'Sales Dashboard',
        style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 20,
          color: Colors.black87,
        ),
      ),
      backgroundColor: surfaceColor,
      elevation: 0,
      shadowColor: Colors.black12,
      actions: [
        IconButton(
          icon: Icon(Icons.notifications_outlined, color: textPrimary),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(Icons.bar_chart_outlined, color: textPrimary),
          onPressed: _showSalesAnalytics,
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildBody(
    bool isSmallScreen,
    bool isMediumScreen,
    double screenWidth,
  ) {
    final filteredOrders = _getFilteredOrders();

    return CustomScrollView(
      slivers: [
        // Search Bar
        SliverToBoxAdapter(child: _buildSearchBar()),

        // Summary Cards
        SliverToBoxAdapter(
          child: _buildSummaryCards(isSmallScreen, isMediumScreen, screenWidth),
        ),

        // Quick Actions
        SliverToBoxAdapter(child: _buildQuickActions(isSmallScreen)),

        // Recent Orders Header
        SliverToBoxAdapter(
          child: _buildRecentOrdersHeader(filteredOrders.length),
        ),

        // Recent Orders List
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => _buildOrderItem(filteredOrders[index]),
            childCount: filteredOrders.length,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: textSecondary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search orders, customers, or invoices...',
                hintStyle: TextStyle(
                  color: textSecondary.withOpacity(0.6),
                  fontSize: 14,
                ),
                border: InputBorder.none,
                isDense: true,
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          Container(width: 1, height: 20, color: Colors.grey.shade200),
          IconButton(
            icon: Icon(
              Icons.filter_alt_outlined,
              color: primaryColor,
              size: 20,
            ),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCards(
    bool isSmallScreen,
    bool isMediumScreen,
    double screenWidth,
  ) {
    final cardWidth = isSmallScreen ? 110.0 : (isMediumScreen ? 120.0 : 130.0);

    return SizedBox(
      height: isSmallScreen ? 100 : 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: summaryCards.length,
        itemBuilder: (context, index) {
          final card = summaryCards[index];
          return _buildSummaryCard(card, cardWidth);
        },
      ),
    );
  }

  Widget _buildSummaryCard(SalesSummary card, double width) {
    final isPositive = card.trend.startsWith('+');

    return Container(
      width: width,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [card.color.withOpacity(0.1), card.color.withOpacity(0.05)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: card.color.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: card.color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(card.icon, color: card.color, size: 16),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isPositive
                      ? successColor.withOpacity(0.15)
                      : errorColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                      size: 10,
                      color: isPositive ? successColor : errorColor,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      card.trend,
                      style: TextStyle(
                        fontSize: 10,
                        color: isPositive ? successColor : errorColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                card.value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                card.title,
                style: TextStyle(
                  fontSize: 11,
                  color: textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(bool isSmallScreen) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: isSmallScreen ? 85 : 95,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: quickActions.length,
              itemBuilder: (context, index) {
                final action = quickActions[index];
                return _buildQuickAction(action, isSmallScreen);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(QuickSaleAction action, bool isSmallScreen) {
    return GestureDetector(
      onTap: () => _handleQuickAction(action.title),
      child: Container(
        width: isSmallScreen ? 70 : 80,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: isSmallScreen ? 50 : 60,
              height: isSmallScreen ? 50 : 60,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    action.color.withOpacity(0.1),
                    action.color.withOpacity(0.2),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: action.color.withOpacity(0.2)),
              ),
              child: Icon(
                action.icon,
                color: action.color,
                size: isSmallScreen ? 20 : 24,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              action.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isSmallScreen ? 10 : 11,
                color: textPrimary,
                fontWeight: FontWeight.w500,
                height: 1.2,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentOrdersHeader(int orderCount) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Recent Orders ($orderCount)',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: textPrimary,
            ),
          ),
          GestureDetector(
            onTap: _showFilterDialog,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  Text(
                    _selectedFilter,
                    style: TextStyle(
                      fontSize: 12,
                      color: textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.filter_alt_outlined,
                    size: 16,
                    color: textSecondary,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(SaleOrder order) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showOrderDetails(order),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Order icon placeholder
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.receipt_long_outlined,
                        color: primaryColor,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.id,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            order.customer,
                            style: TextStyle(
                              fontSize: 12,
                              color: textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildOrderStatus(order.status),
                  ],
                ),
                const SizedBox(height: 12),

                // Order details
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildOrderInfo(
                        'Items',
                        '${order.items}',
                        Icons.shopping_bag_outlined,
                      ),
                      _buildOrderInfo(
                        'Amount',
                        '\$${order.amount.toStringAsFixed(0)}',
                        Icons.attach_money_outlined,
                      ),
                      _buildOrderInfo(
                        'Date',
                        _formatDateShort(order.date),
                        Icons.calendar_today_outlined,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderStatus(OrderStatus status) {
    Color color;
    String text;
    IconData icon;

    switch (status) {
      case OrderStatus.completed:
        color = successColor;
        text = 'Completed';
        icon = Icons.check_circle_outline;
        break;
      case OrderStatus.pending:
        color = warningColor;
        text = 'Pending';
        icon = Icons.pending_outlined;
        break;
      case OrderStatus.cancelled:
        color = errorColor;
        text = 'Cancelled';
        icon = Icons.cancel_outlined;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 10,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderInfo(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 16, color: textSecondary),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 9,
            color: textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: _createNewSale,
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: const Icon(Icons.point_of_sale),
    );
  }

  // Filter methods
  List<SaleOrder> _getFilteredOrders() {
    List<SaleOrder> filtered = List.from(recentOrders);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (order) =>
                order.id.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                order.customer.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    // Apply time filter (simplified for demo)
    if (_selectedFilter == 'Today') {
      filtered = filtered
          .where(
            (order) => order.date.isAfter(
              DateTime.now().subtract(const Duration(days: 1)),
            ),
          )
          .toList();
    } else if (_selectedFilter == 'This Week') {
      filtered = filtered
          .where(
            (order) => order.date.isAfter(
              DateTime.now().subtract(const Duration(days: 7)),
            ),
          )
          .toList();
    }

    return filtered;
  }

  // Dialog methods
  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildFilterBottomSheet(),
    );
  }

  Widget _buildFilterBottomSheet() {
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Filter Orders',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                ..._filters.map((filter) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(filter, style: const TextStyle(fontSize: 16)),
                    trailing: _selectedFilter == filter
                        ? Icon(Icons.check, color: primaryColor)
                        : null,
                    onTap: () {
                      setState(() => _selectedFilter = filter);
                      Navigator.pop(context);
                    },
                  );
                }).toList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showOrderDetails(SaleOrder order) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildOrderDetailsSheet(order),
    );
  }

  Widget _buildOrderDetailsSheet(SaleOrder order) {
    return Container(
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
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.id,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              order.customer,
                              style: TextStyle(color: textSecondary),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Order Information
                  _buildDetailCard('Order Information', [
                    _buildDetailRow('Order ID', order.id),
                    _buildDetailRow('Customer', order.customer),
                    _buildDetailRow(
                      'Amount',
                      '\$${order.amount.toStringAsFixed(2)}',
                    ),
                    _buildDetailRow('Items', '${order.items}'),
                    _buildDetailRow('Date', _formatDateLong(order.date)),
                    _buildDetailRow('Status', _getStatusText(order.status)),
                  ]),

                  const Spacer(),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _editOrder(order),
                          icon: const Icon(Icons.edit_outlined),
                          label: const Text('Edit'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _generateInvoice(order),
                          icon: const Icon(Icons.receipt_long_outlined),
                          label: const Text('Invoice'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (order.status == OrderStatus.pending)
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _completeOrder(order),
                            icon: const Icon(Icons.check_circle),
                            label: const Text('Complete'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: successColor,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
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

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: textSecondary)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Navigate to New Sale screen'),
        backgroundColor: successColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _addCustomer() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Navigate to Add Customer screen'),
        backgroundColor: primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _viewInvoices() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Navigate to Invoices screen'),
        backgroundColor: warningColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _processReturns() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Navigate to Returns screen'),
        backgroundColor: errorColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _editOrder(SaleOrder order) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Edit order: ${order.id}'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _generateInvoice(SaleOrder order) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Generate invoice for: ${order.id}'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _completeOrder(SaleOrder order) {
    setState(() {
      order.status = OrderStatus.completed;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order ${order.id} completed'),
        backgroundColor: successColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
    Navigator.pop(context);
  }

  void _cancelOrder(SaleOrder order) {
    setState(() {
      order.status = OrderStatus.cancelled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order ${order.id} cancelled'),
        backgroundColor: errorColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
    Navigator.pop(context);
  }

  String _formatDateShort(DateTime date) {
    return '${date.day}/${date.month}';
  }

  String _formatDateLong(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  String _getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.completed:
        return 'Completed';
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }
}

// Data Models for Sales Screen
class SalesSummary {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String trend;

  SalesSummary({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.trend,
  });
}

class SaleOrder {
  String id;
  String customer;
  double amount;
  DateTime date;
  OrderStatus status;
  int items;

  SaleOrder({
    required this.id,
    required this.customer,
    required this.amount,
    required this.date,
    required this.status,
    required this.items,
  });
}

enum OrderStatus { completed, pending, cancelled }

class QuickSaleAction {
  final String title;
  final IconData icon;
  final Color color;

  QuickSaleAction({
    required this.title,
    required this.icon,
    required this.color,
  });
}
