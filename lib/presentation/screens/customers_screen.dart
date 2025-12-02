import 'package:flutter/material.dart';

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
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

  // Sample customer data
  final List<CustomerSummary> summaryCards = [
    CustomerSummary(
      title: 'Total Customers',
      value: '1,284',
      icon: Icons.people_outlined,
      color: Colors.blue,
      trend: '+8%',
    ),
    CustomerSummary(
      title: 'New This Month',
      value: '42',
      icon: Icons.person_add_outlined,
      color: Colors.green,
      trend: '+12%',
    ),
    CustomerSummary(
      title: 'VIP Customers',
      value: '56',
      icon: Icons.star_outlined,
      color: Colors.amber,
      trend: '+5%',
    ),
    CustomerSummary(
      title: 'Avg. Order Value',
      value: '\$245',
      icon: Icons.attach_money_outlined,
      color: Colors.purple,
      trend: '+3%',
    ),
  ];

  final List<Customer> customers = [
    Customer(
      id: 'CUST-001',
      name: 'Tech Solutions Inc.',
      email: 'contact@techsolutions.com',
      phone: '+1 (555) 123-4567',
      type: CustomerType.corporate,
      status: CustomerStatus.active,
      totalOrders: 24,
      totalSpent: 45250.00,
      lastOrder: DateTime.now().subtract(const Duration(days: 2)),
      joinDate: DateTime(2023, 1, 15),
      address: '123 Business Ave, New York, NY 10001',
      notes: 'Bulk orders every quarter',
    ),
    Customer(
      id: 'CUST-002',
      name: 'Sarah Johnson',
      email: 'sarah.j@email.com',
      phone: '+1 (555) 987-6543',
      type: CustomerType.individual,
      status: CustomerStatus.active,
      totalOrders: 8,
      totalSpent: 5678.50,
      lastOrder: DateTime.now().subtract(const Duration(days: 5)),
      joinDate: DateTime(2023, 3, 20),
      address: '456 Oak Street, Boston, MA 02101',
      notes: 'Prefers email communication',
    ),
    Customer(
      id: 'CUST-003',
      name: 'Mobile World',
      email: 'orders@mobileworld.com',
      phone: '+1 (555) 456-7890',
      type: CustomerType.corporate,
      status: CustomerStatus.active,
      totalOrders: 45,
      totalSpent: 89200.75,
      lastOrder: DateTime.now().subtract(const Duration(days: 1)),
      joinDate: DateTime(2022, 11, 5),
      address: '789 Tech Park, San Francisco, CA 94102',
      notes: 'VIP customer - bulk discounts',
    ),
    Customer(
      id: 'CUST-004',
      name: 'David Chen',
      email: 'david.chen@email.com',
      phone: '+1 (555) 234-5678',
      type: CustomerType.individual,
      status: CustomerStatus.inactive,
      totalOrders: 3,
      totalSpent: 1200.00,
      lastOrder: DateTime.now().subtract(const Duration(days: 90)),
      joinDate: DateTime(2023, 6, 12),
      address: '321 Pine Road, Chicago, IL 60601',
      notes: 'Last order 3 months ago',
    ),
    Customer(
      id: 'CUST-005',
      name: 'Gadget Store',
      email: 'info@gadgetstore.com',
      phone: '+1 (555) 876-5432',
      type: CustomerType.corporate,
      status: CustomerStatus.active,
      totalOrders: 32,
      totalSpent: 67890.25,
      lastOrder: DateTime.now().subtract(const Duration(days: 7)),
      joinDate: DateTime(2023, 2, 8),
      address: '654 Electronics Blvd, Miami, FL 33101',
      notes: 'Regular monthly orders',
    ),
    Customer(
      id: 'CUST-006',
      name: 'Emma Wilson',
      email: 'emma.wilson@email.com',
      phone: '+1 (555) 345-6789',
      type: CustomerType.individual,
      status: CustomerStatus.active,
      totalOrders: 12,
      totalSpent: 3450.00,
      lastOrder: DateTime.now().subtract(const Duration(days: 15)),
      joinDate: DateTime(2023, 4, 18),
      address: '987 Maple Drive, Seattle, WA 98101',
      notes: 'Interested in new product launches',
    ),
  ];

  final List<QuickCustomerAction> quickActions = [
    QuickCustomerAction(
      title: 'Add Customer',
      icon: Icons.person_add_outlined,
      color: Colors.green,
    ),
    QuickCustomerAction(
      title: 'Import',
      icon: Icons.upload_outlined,
      color: Colors.blue,
    ),
    QuickCustomerAction(
      title: 'Segments',
      icon: Icons.group_work_outlined,
      color: Colors.orange,
    ),
    QuickCustomerAction(
      title: 'Reports',
      icon: Icons.analytics_outlined,
      color: Colors.purple,
    ),
  ];

  // Filter states
  String _selectedFilter = 'All Customers';
  final List<String> _filters = ['All Customers', 'Active', 'Inactive', 'VIP'];
  String _selectedSort = 'Name';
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
        'Customer Management',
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
          icon: Icon(Icons.filter_alt_outlined, color: textPrimary),
          onPressed: _showFilterDialog,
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
    final filteredCustomers = _getFilteredCustomers();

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

        // Customers Header
        SliverToBoxAdapter(
          child: _buildCustomersHeader(filteredCustomers.length),
        ),

        // Customers List
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => _buildCustomerItem(filteredCustomers[index]),
            childCount: filteredCustomers.length,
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
                hintText: 'Search customers, email, or phone...',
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
              Icons.filter_list_outlined,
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

  Widget _buildSummaryCard(CustomerSummary card, double width) {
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
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: isSmallScreen ? 0.7 : 0.8,
            ),
            itemCount: quickActions.length,
            itemBuilder: (context, index) {
              final action = quickActions[index];
              return _buildQuickActionButton(action, isSmallScreen);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(
    QuickCustomerAction action,
    bool isSmallScreen,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _handleQuickAction(action.title),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(8),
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: action.color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  action.icon,
                  color: action.color,
                  size: isSmallScreen ? 18 : 20,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                action.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isSmallScreen ? 9 : 10,
                  color: textPrimary,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomersHeader(int customerCount) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Customers ($customerCount)',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: textPrimary,
            ),
          ),
          GestureDetector(
            onTap: _showSortDialog,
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
                    _selectedSort,
                    style: TextStyle(
                      fontSize: 12,
                      color: textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(Icons.sort_rounded, size: 16, color: textSecondary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerItem(Customer customer) {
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
          onTap: () => _showCustomerDetails(customer),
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
                    // Customer avatar
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _getCustomerColor(customer.type),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        customer.type == CustomerType.corporate
                            ? Icons.business_outlined
                            : Icons.person_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            customer.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            customer.email,
                            style: TextStyle(
                              fontSize: 12,
                              color: textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    _buildCustomerStatus(customer.status),
                  ],
                ),
                const SizedBox(height: 12),

                // Contact info
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    _buildInfoChip('📞 ${customer.phone}'),
                    _buildInfoChip(_getCustomerTypeText(customer.type)),
                    if (customer.type == CustomerType.corporate)
                      _buildInfoChip('🏢 Corporate'),
                  ],
                ),
                const SizedBox(height: 12),

                // Customer metrics
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildCustomerMetric(
                        'Orders',
                        '${customer.totalOrders}',
                        Icons.shopping_bag_outlined,
                      ),
                      _buildCustomerMetric(
                        'Spent',
                        '\$${customer.totalSpent.toStringAsFixed(0)}',
                        Icons.attach_money_outlined,
                      ),
                      _buildCustomerMetric(
                        'Last Order',
                        _formatDateShort(customer.lastOrder),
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

  Widget _buildInfoChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          color: textSecondary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildCustomerStatus(CustomerStatus status) {
    Color color;
    String text;
    IconData icon;

    switch (status) {
      case CustomerStatus.active:
        color = successColor;
        text = 'Active';
        icon = Icons.check_circle_outline;
        break;
      case CustomerStatus.inactive:
        color = errorColor;
        text = 'Inactive';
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

  Widget _buildCustomerMetric(String label, String value, IconData icon) {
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
      onPressed: _addNewCustomer,
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: const Icon(Icons.person_add),
    );
  }

  // Filter and sort methods
  List<Customer> _getFilteredCustomers() {
    List<Customer> filtered = List.from(customers);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (customer) =>
                customer.name.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                customer.email.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                customer.phone.contains(_searchQuery),
          )
          .toList();
    }

    // Apply status filter
    if (_selectedFilter == 'Active') {
      filtered = filtered
          .where((customer) => customer.status == CustomerStatus.active)
          .toList();
    } else if (_selectedFilter == 'Inactive') {
      filtered = filtered
          .where((customer) => customer.status == CustomerStatus.inactive)
          .toList();
    } else if (_selectedFilter == 'VIP') {
      filtered = filtered
          .where((customer) => customer.totalSpent > 10000)
          .toList();
    }

    // Apply sorting
    filtered.sort((a, b) {
      switch (_selectedSort) {
        case 'Name':
          return a.name.compareTo(b.name);
        case 'Recent':
          return b.lastOrder.compareTo(a.lastOrder);
        case 'Spent':
          return b.totalSpent.compareTo(a.totalSpent);
        case 'Orders':
          return b.totalOrders.compareTo(a.totalOrders);
        default:
          return 0;
      }
    });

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
                  'Filter Customers',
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

  void _showSortDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildSortBottomSheet(),
    );
  }

  Widget _buildSortBottomSheet() {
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
                  'Sort By',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                ...['Name', 'Recent', 'Spent', 'Orders'].map((option) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(option, style: const TextStyle(fontSize: 16)),
                    trailing: _selectedSort == option
                        ? Icon(Icons.check, color: primaryColor)
                        : null,
                    onTap: () {
                      setState(() => _selectedSort = option);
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

  void _showCustomerDetails(Customer customer) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildCustomerDetailsSheet(customer),
    );
  }

  Widget _buildCustomerDetailsSheet(Customer customer) {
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
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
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
                                customer.name,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                customer.email,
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

                    // Customer Information
                    _buildDetailCard('Customer Information', [
                      _buildDetailRow('Customer ID', customer.id),
                      _buildDetailRow(
                        'Type',
                        _getCustomerTypeText(customer.type),
                      ),
                      _buildDetailRow(
                        'Status',
                        _getStatusText(customer.status),
                      ),
                      _buildDetailRow('Phone', customer.phone),
                      _buildDetailRow(
                        'Join Date',
                        _formatDateLong(customer.joinDate),
                      ),
                      _buildDetailRow(
                        'Last Order',
                        _formatDateLong(customer.lastOrder),
                      ),
                    ]),

                    // Address
                    _buildDetailCard('Address', [
                      _buildDetailRow('Location', customer.address),
                    ]),

                    // Sales Statistics
                    _buildDetailCard('Sales Statistics', [
                      _buildDetailRow(
                        'Total Orders',
                        '${customer.totalOrders}',
                      ),
                      _buildDetailRow(
                        'Total Spent',
                        '\$${customer.totalSpent.toStringAsFixed(2)}',
                      ),
                      _buildDetailRow(
                        'Avg. Order Value',
                        '\$${(customer.totalSpent / customer.totalOrders).toStringAsFixed(2)}',
                      ),
                    ]),

                    // Notes
                    if (customer.notes.isNotEmpty)
                      _buildDetailCard('Notes', [
                        Text(
                          customer.notes,
                          style: TextStyle(color: textSecondary, fontSize: 14),
                        ),
                      ]),

                    const SizedBox(height: 20),

                    // Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _editCustomer(customer),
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
                            onPressed: () => _viewOrders(customer),
                            icon: const Icon(Icons.shopping_bag_outlined),
                            label: const Text('Orders'),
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
                          child: ElevatedButton.icon(
                            onPressed: () => _contactCustomer(customer),
                            icon: const Icon(Icons.message_outlined),
                            label: const Text('Contact'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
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

  // Action methods
  void _handleQuickAction(String action) {
    switch (action) {
      case 'Add Customer':
        _addNewCustomer();
        break;
      case 'Import':
        _importCustomers();
        break;
      case 'Segments':
        _viewCustomerSegments();
        break;
      case 'Reports':
        _viewCustomerReports();
        break;
    }
  }

  void _addNewCustomer() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Navigate to Add Customer screen'),
        backgroundColor: successColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _importCustomers() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Navigate to Import Customers screen'),
        backgroundColor: primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _viewCustomerSegments() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Navigate to Customer Segments screen'),
        backgroundColor: warningColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _viewCustomerReports() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Navigate to Customer Reports screen'),
        backgroundColor: errorColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _editCustomer(Customer customer) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Edit customer: ${customer.name}'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _viewOrders(Customer customer) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('View orders for: ${customer.name}'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _contactCustomer(Customer customer) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Contact customer: ${customer.name}'),
        backgroundColor: primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  // Helper methods
  Color _getCustomerColor(CustomerType type) {
    return type == CustomerType.corporate ? Colors.blue : Colors.purple;
  }

  String _getCustomerTypeText(CustomerType type) {
    return type == CustomerType.corporate ? '🏢 Corporate' : '👤 Individual';
  }

  String _getStatusText(CustomerStatus status) {
    switch (status) {
      case CustomerStatus.active:
        return 'Active';
      case CustomerStatus.inactive:
        return 'Inactive';
    }
  }

  String _formatDateShort(DateTime date) {
    return '${date.day}/${date.month}';
  }

  String _formatDateLong(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

// Data Models for Customer Screen
class CustomerSummary {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String trend;

  CustomerSummary({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.trend,
  });
}

class Customer {
  final String id;
  final String name;
  final String email;
  final String phone;
  final CustomerType type;
  final CustomerStatus status;
  final int totalOrders;
  final double totalSpent;
  final DateTime lastOrder;
  final DateTime joinDate;
  final String address;
  final String notes;

  Customer({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.type,
    required this.status,
    required this.totalOrders,
    required this.totalSpent,
    required this.lastOrder,
    required this.joinDate,
    required this.address,
    required this.notes,
  });
}

enum CustomerType { corporate, individual }

enum CustomerStatus { active, inactive }

class QuickCustomerAction {
  final String title;
  final IconData icon;
  final Color color;

  QuickCustomerAction({
    required this.title,
    required this.icon,
    required this.color,
  });
}
