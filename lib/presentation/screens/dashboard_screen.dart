import 'package:flutter/material.dart';
import 'package:inventory_management/presentation/screens/customers_screen.dart';
import 'package:inventory_management/presentation/screens/suppliers_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Define primary colors
  String selectedMenu = 'dashboard'; // default page

  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Sample data
  final List<SummaryCard> summaryCards = [
    SummaryCard(
      title: 'Total Products',
      value: '1,247',
      icon: Icons.inventory_2_outlined,
      color: Colors.blue,
      trend: '+12%',
      isPositive: true,
    ),
    SummaryCard(
      title: 'Low Stock',
      value: '23',
      icon: Icons.warning_amber_outlined,
      color: Colors.orange,
      trend: '+5%',
      isPositive: false,
    ),
    SummaryCard(
      title: 'Total Sales',
      value: '\$12,847',
      icon: Icons.shopping_cart_outlined,
      color: Colors.green,
      trend: '+18%',
      isPositive: true,
    ),
    SummaryCard(
      title: 'Total Customers',
      value: '856',
      icon: Icons.people_outlined,
      color: Colors.purple,
      trend: '+8%',
      isPositive: true,
    ),
  ];

  final List<QuickAction> quickActions = [
    QuickAction(
      title: 'Add Product',
      icon: Icons.add_box_outlined,
      color: Colors.blue,
    ),
    QuickAction(
      title: 'Create Sale',
      icon: Icons.point_of_sale_outlined,
      color: Colors.green,
    ),
    QuickAction(
      title: 'Add Customer',
      icon: Icons.person_add_outlined,
      color: Colors.purple,
    ),
    QuickAction(
      title: 'Stock Transfer',
      icon: Icons.move_to_inbox_outlined,
      color: Colors.orange,
    ),
    QuickAction(
      title: 'Reports',
      icon: Icons.analytics_outlined,
      color: Colors.red,
    ),
  ];

  final List<AlertItem> alerts = [
    AlertItem(
      title: 'Low Stock Alert',
      description: 'iPhone 13 Pro - Only 2 left',
      time: '2 hours ago',
      type: AlertType.warning,
    ),
    AlertItem(
      title: 'New Order',
      description: 'Order #1234 - \$299.99',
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

  @override
  Widget build(BuildContext context) {
    final bool isSmallScreen = MediaQuery.of(context).size.width < 360;
    final bool isLargeScreen = MediaQuery.of(context).size.width > 400;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.grey[50],
      appBar: _buildAppBar(),
      endDrawer: _buildDrawer(context),
      body: _buildBody(isSmallScreen, isLargeScreen),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 4,
      shadowColor: Colors.grey.withOpacity(0.1),
      centerTitle: false,
      leadingWidth: 60,

      // Leading Menu Button
      leading: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => _scaffoldKey.currentState?.openEndDrawer(),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(Icons.menu, color: primaryBlue, size: 22),
          ),
        ),
      ),

      // Title section
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'StockMaster Pro',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.grey[900],
            ),
          ),
          Text(
            'Dashboard',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ),

      // Notification Button
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              iconSize: 24,
              icon: Badge(
                backgroundColor: Colors.red,
                smallSize: 18,
                alignment: Alignment.topRight,
                label: const Text(
                  '3',
                  style: TextStyle(fontSize: 10, color: Colors.white),
                ),
                child: Icon(
                  Icons.notifications_none_rounded,
                  color: Colors.grey[800],
                  size: 24,
                ),
              ),
              onPressed: () {},
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                top: 60,
                bottom: 20,
                left: 20,
                right: 20,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryBlue, primaryDarkBlue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withOpacity(0.2),
                          Colors.white.withOpacity(0.1),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: const Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Sarah Johnson',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Store Manager',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'sarah@stockmaster.com',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            // Menu Items
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDrawerItem(
                    Icons.dashboard_outlined,
                    'Dashboard',
                    true,
                    () {},
                  ),
                  _buildDrawerItem(
                    Icons.inventory_2_outlined,
                    'Inventory',
                    false,
                    () {},
                  ),
                  _buildDrawerItem(
                    Icons.shopping_cart_outlined,
                    'Sales',
                    false,
                    () {},
                  ),
                  _buildDrawerItem(
                    Icons.people_outlined,
                    'Customers',
                    false,
                    () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CustomersScreen(),
                        ),
                      );
                    },
                  ),

                  _buildDrawerItem(
                    Icons.support,
                    'Suppliers',
                    selectedMenu == 'suppliers',
                    () {
                      setState(() {
                        selectedMenu = 'suppliers';
                      });
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SuppliersScreen(),
                        ),
                      );
                    },
                  ),

                  _buildDrawerItem(
                    Icons.analytics_outlined,
                    'Reports',
                    false,
                    () {},
                  ),
                  _buildDrawerItem(
                    Icons.settings_outlined,
                    'Settings',
                    false,
                    () {},
                  ),

                  const SizedBox(height: 30),
                  Divider(color: Colors.grey[300]),
                  const SizedBox(height: 16),

                  _buildDrawerItem(
                    Icons.help_outline,
                    'Help & Support',
                    false,
                    () {},
                  ),
                  _buildDrawerItem(Icons.logout_outlined, 'Logout', false, () {
                    Navigator.pop(context);
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    IconData icon,
    String title,
    bool isActive,
    VoidCallback onTap,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isActive ? primaryBlue.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: isActive
            ? Border.all(color: primaryBlue.withOpacity(0.3))
            : null,
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isActive ? primaryBlue : Colors.grey[100],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: isActive ? Colors.white : Colors.grey[700],
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            color: isActive ? primaryBlue : Colors.grey[700],
            fontSize: 14,
          ),
        ),
        trailing: isActive
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: primaryBlue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 12,
                ),
              )
            : null,
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
    );
  }

  Widget _buildBody(bool isSmallScreen, bool isLargeScreen) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Section
          _buildWelcomeSection(isSmallScreen),
          const SizedBox(height: 24),

          // Summary Cards
          _buildSummaryCards(isSmallScreen),
          const SizedBox(height: 24),

          // Quick Actions
          _buildQuickActions(isSmallScreen),
          const SizedBox(height: 24),

          // Charts Section
          _buildChartsSection(isSmallScreen),
          const SizedBox(height: 24),

          // Alerts Section
          _buildAlertsSection(),
          const SizedBox(height: 24),

          // Recent Activity
          _buildRecentActivity(),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection(bool isSmallScreen) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primaryBlue, primaryDarkBlue],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryBlue.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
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
                      'Good morning, Sarah! 👋',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Here\'s your business overview for today',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                        height: 1.4,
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
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('Today\'s Sales', '\$2,847'),
              _buildStatItem('Orders', '18'),
              _buildStatItem('New Customers', '3'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildSummaryCards(bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Business Overview',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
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
        SizedBox(
          height: isSmallScreen ? 110 : 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: summaryCards.length,
            itemBuilder: (context, index) {
              final card = summaryCards[index];
              return _buildSummaryCard(card, isSmallScreen);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(SummaryCard card, bool isSmallScreen) {
    return GestureDetector(
      onTap: () => _handleCardTap(card.title),
      child: Container(
        width: isSmallScreen ? 130 : 150,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: card.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    card.icon,
                    color: card.color,
                    size: isSmallScreen ? 18 : 20,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: card.isPositive
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    card.trend,
                    style: TextStyle(
                      color: card.isPositive ? Colors.green : Colors.red,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              card.value,
              style: TextStyle(
                fontSize: isSmallScreen ? 16 : 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              card.title,
              style: TextStyle(
                fontSize: isSmallScreen ? 11 : 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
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
    );
  }

  Widget _buildQuickAction(QuickAction action, bool isSmallScreen) {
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
                color: Colors.grey[700],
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

  Widget _buildChartsSection(bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Analytics',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 16),
        Column(
          children: [
            _buildChartCard(
              'Sales Trend',
              Icons.trending_up_outlined,
              _buildCustomLineChart(),
            ),
            const SizedBox(height: 16),
            _buildChartCard(
              'Stock Status',
              Icons.pie_chart,
              _buildCustomPieChart(),
            ),
            const SizedBox(height: 16),
            _buildChartCard(
              'Top Products',
              Icons.star_outline,
              _buildCustomBarChart(),
            ),
            const SizedBox(height: 16),
            _buildChartCard(
              'Revenue Overview',
              Icons.attach_money_outlined,
              _buildCustomRevenueChart(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomBarChart() {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildHorizontalBar('iPhone 14', 85, primaryBlue),
                _buildHorizontalBar('MacBook Pro', 70, Colors.green),
                _buildHorizontalBar('AirPods', 60, Colors.orange),
                _buildHorizontalBar('iPad', 45, Colors.purple),
                _buildHorizontalBar('Watch', 35, Colors.red),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Top Selling Products',
            style: TextStyle(fontSize: 10, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalBar(String label, double percentage, Color color) {
    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withOpacity(0.7)],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label.split(' ')[0], // Show only first word
            style: TextStyle(fontSize: 8, color: Colors.grey[600]),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildCustomRevenueChart() {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildRevenueBar(40, primaryBlue, 'Mon'),
                _buildRevenueBar(65, primaryBlue, 'Tue'),
                _buildRevenueBar(85, primaryBlue, 'Wed'),
                _buildRevenueBar(70, primaryBlue, 'Thu'),
                _buildRevenueBar(90, primaryBlue, 'Fri'),
                _buildRevenueBar(75, primaryBlue, 'Sat'),
                _buildRevenueBar(50, primaryBlue, 'Sun'),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Weekly Revenue (in \$1000)',
            style: TextStyle(fontSize: 10, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildRevenueBar(double height, Color color, String day) {
    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              height: height,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withOpacity(0.7)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(day, style: TextStyle(fontSize: 8, color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildChartCard(String title, IconData icon, Widget chart) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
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
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: chart,
          ), // Increased height for better visibility
        ],
      ),
    );
  }

  Widget _buildCustomLineChart() {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildBar(30, primaryBlue),
                _buildBar(50, primaryBlue),
                _buildBar(70, primaryBlue),
                _buildBar(40, primaryBlue),
                _buildBar(60, primaryBlue),
                _buildBar(80, primaryBlue),
                _buildBar(45, primaryBlue),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Last 7 days',
            style: TextStyle(fontSize: 10, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildBar(double height, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 1.5),
        height: height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color, color.withOpacity(0.7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildCustomPieChart() {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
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

  Widget _buildLegendItem(String text, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildAlertsSection() {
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
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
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
        ...alerts.map((alert) => _buildAlertItem(alert)),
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
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: alertColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(alertIcon, color: alertColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  alert.description,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Text(
            alert.time,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[500],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Activity',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 16),
        Column(
          children: [
            _buildActivityItem(
              'New order #1235 placed',
              '\$450.00',
              '10:30 AM',
              Icons.shopping_cart_rounded,
            ),
            _buildActivityItem(
              'Product "MacBook Pro" updated',
              'Stock: 15',
              '09:15 AM',
              Icons.inventory_2_rounded,
            ),
            _buildActivityItem(
              'New customer registered',
              'John Smith',
              'Yesterday',
              Icons.person_add_rounded,
            ),
            _buildActivityItem(
              'Low stock alert',
              'AirPods Pro',
              'Yesterday',
              Icons.warning_rounded,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActivityItem(
    String title,
    String subtitle,
    String time,
    IconData icon,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: primaryBlue, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[500],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _handleCardTap(String title) {
    switch (title) {
      case 'Total Products':
        break;
      case 'Low Stock':
        break;
      case 'Total Sales':
        break;
      case 'Total Customers':
        break;
    }
  }

  void _handleQuickAction(String title) {
    switch (title) {
      case 'Add Product':
        break;
      case 'Create Sale':
        break;
      case 'Add Customer':
        break;
      case 'Stock Transfer':
        break;
      case 'Reports':
        break;
    }
  }
}

// Data Models
class SummaryCard {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String trend;
  final bool isPositive;

  SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.trend,
    required this.isPositive,
  });
}

class QuickAction {
  final String title;
  final IconData icon;
  final Color color;

  QuickAction({required this.title, required this.icon, required this.color});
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
