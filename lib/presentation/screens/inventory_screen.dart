import 'package:flutter/material.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  // Modern color palette
  final Color primaryColor = const Color(0xFF4361EE);
  final Color secondaryColor = const Color(0xFF3A0CA3);
  final Color accentColor = const Color(0xFF7209B7);
  final Color backgroundColor = const Color(0xFFF8F9FA);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF212529);
  final Color textSecondary = const Color(0xFF6C757D);

  // Sample data (same as before)
  final List<InventorySummary> summaryCards = [
    InventorySummary(
      title: 'Total SKUs',
      value: '1,247',
      icon: Icons.inventory_2_outlined,
      color: Colors.blue,
    ),
    InventorySummary(
      title: 'Stock Value',
      value: '\$84,752',
      icon: Icons.attach_money_outlined,
      color: Colors.green,
    ),
    InventorySummary(
      title: 'Low Stock',
      value: '23',
      icon: Icons.warning_amber_outlined,
      color: Colors.orange,
    ),
    InventorySummary(
      title: 'Fast Moving',
      value: '45',
      icon: Icons.trending_up_outlined,
      color: Colors.purple,
    ),
  ];

  final List<Product> products = [
    Product(
      name: 'iPhone 14 Pro',
      sku: 'SKU-APP-001',
      category: 'Electronics',
      stockAvailable: 15,
      reservedStock: 3,
      stockValue: 14999.99,
      warehouse: 'Main Warehouse',
      batchInfo: 'BATCH-2024-01',
      expiryDate: DateTime(2025, 12, 31),
      status: StockStatus.inStock,
    ),
    Product(
      name: 'MacBook Air M2',
      sku: 'SKU-APP-002',
      category: 'Electronics',
      stockAvailable: 8,
      reservedStock: 2,
      stockValue: 1199.99,
      warehouse: 'Main Warehouse',
      batchInfo: 'BATCH-2024-02',
      expiryDate: DateTime(2026, 6, 30),
      status: StockStatus.inStock,
    ),
    Product(
      name: 'AirPods Pro',
      sku: 'SKU-APP-003',
      category: 'Electronics',
      stockAvailable: 2,
      reservedStock: 1,
      stockValue: 249.99,
      warehouse: 'Main Warehouse',
      batchInfo: 'BATCH-2024-03',
      expiryDate: DateTime(2025, 9, 15),
      status: StockStatus.lowStock,
    ),
    Product(
      name: 'Samsung Galaxy S24',
      sku: 'SKU-AND-001',
      category: 'Electronics',
      stockAvailable: 12,
      reservedStock: 0,
      stockValue: 899.99,
      warehouse: 'Main Warehouse',
      batchInfo: 'BATCH-2024-04',
      expiryDate: DateTime(2025, 11, 20),
      status: StockStatus.inStock,
    ),
    Product(
      name: 'iPad Air',
      sku: 'SKU-APP-004',
      category: 'Electronics',
      stockAvailable: 0,
      reservedStock: 0,
      stockValue: 599.99,
      warehouse: 'Main Warehouse',
      batchInfo: 'BATCH-2024-05',
      expiryDate: DateTime(2025, 8, 10),
      status: StockStatus.outOfStock,
    ),
    Product(
      name: 'Wireless Charger',
      sku: 'SKU-ACC-001',
      category: 'Accessories',
      stockAvailable: 25,
      reservedStock: 5,
      stockValue: 49.99,
      warehouse: 'Accessory Store',
      batchInfo: 'BATCH-2024-06',
      expiryDate: DateTime(2026, 3, 15),
      status: StockStatus.inStock,
    ),
  ];

  final List<Warehouse> warehouses = [
    Warehouse(id: '1', name: 'Main Warehouse'),
    Warehouse(id: '2', name: 'Accessory Store'),
    Warehouse(id: '3', name: 'Online Store'),
  ];

  final List<String> categories = [
    'All Categories',
    'Electronics',
    'Accessories',
    'Computers',
    'Phones',
  ];

  // Filter states
  String _selectedWarehouse = 'All Warehouses';
  String _selectedCategory = 'All Categories';
  String _selectedStockStatus = 'All Status';
  String _sortBy = 'Name';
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
        'Inventory Management',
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
    final filteredProducts = _getFilteredProducts();

    return CustomScrollView(
      slivers: [
        // Search Bar
        SliverToBoxAdapter(child: _buildSearchBar()),

        // Summary Cards
        SliverToBoxAdapter(
          child: _buildSummaryCards(isSmallScreen, isMediumScreen, screenWidth),
        ),

        // Active Filters
        SliverToBoxAdapter(child: _buildActiveFilters()),

        // Inventory List Header
        SliverToBoxAdapter(child: _buildListHeader(filteredProducts.length)),

        // Products List
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => _buildProductItem(filteredProducts[index]),
            childCount: filteredProducts.length,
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
                hintText: 'Search products, SKU, or barcode...',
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
            icon: Icon(Icons.qr_code_scanner, color: primaryColor, size: 20),
            onPressed: _scanBarcode,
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

  Widget _buildSummaryCard(InventorySummary card, double width) {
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
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: card.color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(card.icon, color: card.color, size: 16),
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

  Widget _buildActiveFilters() {
    final activeFilters = <String>[];
    if (_selectedWarehouse != 'All Warehouses')
      activeFilters.add(_selectedWarehouse);
    if (_selectedCategory != 'All Categories')
      activeFilters.add(_selectedCategory);
    if (_selectedStockStatus != 'All Status')
      activeFilters.add(_selectedStockStatus);

    if (activeFilters.isEmpty) return const SizedBox();

    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: activeFilters.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: primaryColor.withOpacity(0.2)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  activeFilters[index],
                  style: TextStyle(
                    fontSize: 12,
                    color: primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: () => _removeFilter(activeFilters[index]),
                  child: Icon(
                    Icons.close_rounded,
                    size: 14,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildListHeader(int itemCount) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Products ($itemCount)',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: textPrimary,
            ),
          ),
          GestureDetector(
            onTap: _showSortDialog,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.sort_rounded, size: 16, color: textSecondary),
                  const SizedBox(width: 6),
                  Text(
                    _sortBy,
                    style: TextStyle(
                      fontSize: 12,
                      color: textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductItem(Product product) {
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
          onTap: () => _showProductDetails(product),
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
                    // Product icon placeholder
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.inventory_2_outlined,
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
                            product.name,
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
                            product.sku,
                            style: TextStyle(
                              fontSize: 12,
                              color: textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildStockStatus(product.status),
                  ],
                ),
                const SizedBox(height: 12),

                // Category and Warehouse
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    _buildInfoChip('📱 ${product.category}'),
                    _buildInfoChip('🏭 ${product.warehouse}'),
                    _buildInfoChip('📦 ${product.batchInfo}'),
                  ],
                ),
                const SizedBox(height: 12),

                // Stock information
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStockInfo(
                        'Available',
                        '${product.stockAvailable}',
                        Icons.inventory_2_outlined,
                      ),
                      _buildStockInfo(
                        'Reserved',
                        '${product.reservedStock}',
                        Icons.lock_clock_outlined,
                      ),
                      _buildStockInfo(
                        'Value',
                        '\$${product.stockValue.toStringAsFixed(0)}',
                        Icons.attach_money_outlined,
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

  Widget _buildStockStatus(StockStatus status) {
    Color color;
    String text;
    IconData icon;

    switch (status) {
      case StockStatus.inStock:
        color = Colors.green;
        text = 'In Stock';
        icon = Icons.check_circle_outline;
        break;
      case StockStatus.lowStock:
        color = Colors.orange;
        text = 'Low Stock';
        icon = Icons.error_outline;
        break;
      case StockStatus.outOfStock:
        color = Colors.red;
        text = 'Out of Stock';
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

  Widget _buildStockInfo(String label, String value, IconData icon) {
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
      onPressed: _showQuickActions,
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: const Icon(Icons.add),
    );
  }

  // Filter methods (keep the same implementation as before)
  List<Product> _getFilteredProducts() {
    List<Product> filtered = List.from(products);

    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (product) =>
                product.name.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                product.sku.toLowerCase().contains(_searchQuery.toLowerCase()),
          )
          .toList();
    }

    if (_selectedWarehouse != 'All Warehouses') {
      filtered = filtered
          .where((product) => product.warehouse == _selectedWarehouse)
          .toList();
    }

    if (_selectedCategory != 'All Categories') {
      filtered = filtered
          .where((product) => product.category == _selectedCategory)
          .toList();
    }

    if (_selectedStockStatus != 'All Status') {
      StockStatus status;
      switch (_selectedStockStatus) {
        case 'In Stock':
          status = StockStatus.inStock;
          break;
        case 'Low Stock':
          status = StockStatus.lowStock;
          break;
        case 'Out of Stock':
          status = StockStatus.outOfStock;
          break;
        default:
          status = StockStatus.inStock;
      }
      filtered = filtered.where((product) => product.status == status).toList();
    }

    filtered.sort((a, b) {
      switch (_sortBy) {
        case 'Name':
          return a.name.compareTo(b.name);
        case 'Quantity':
          return b.stockAvailable.compareTo(a.stockAvailable);
        case 'Value':
          return b.stockValue.compareTo(a.stockValue);
        case 'Expiry Date':
          return a.expiryDate.compareTo(b.expiryDate);
        default:
          return 0;
      }
    });

    return filtered;
  }

  void _removeFilter(String filter) {
    setState(() {
      if (_selectedWarehouse == filter) {
        _selectedWarehouse = 'All Warehouses';
      } else if (_selectedCategory == filter) {
        _selectedCategory = 'All Categories';
      } else if (_selectedStockStatus == filter) {
        _selectedStockStatus = 'All Status';
      }
    });
  }

  // Dialog methods (keep the same implementation as before, but with updated styling)
  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildFilterBottomSheet(),
    );
  }

  void _showSortDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildSortBottomSheet(),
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
                  'Filter Inventory',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 20),
                _buildFilterSection(
                  'Warehouse',
                  warehouses.map((w) => w.name).toList(),
                  _selectedWarehouse,
                  (value) {
                    setState(() => _selectedWarehouse = value);
                  },
                ),
                _buildFilterSection('Category', categories, _selectedCategory, (
                  value,
                ) {
                  setState(() => _selectedCategory = value);
                }),
                _buildFilterSection(
                  'Stock Status',
                  ['All Status', 'In Stock', 'Low Stock', 'Out of Stock'],
                  _selectedStockStatus,
                  (value) {
                    setState(() => _selectedStockStatus = value);
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            _selectedWarehouse = 'All Warehouses';
                            _selectedCategory = 'All Categories';
                            _selectedStockStatus = 'All Status';
                          });
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Reset Filters'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Apply Filters',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection(
    String title,
    List<String> options,
    String selectedValue,
    ValueChanged<String> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            final isSelected = option == selectedValue;
            return FilterChip(
              label: Text(option),
              selected: isSelected,
              onSelected: (selected) => onChanged(option),
              selectedColor: primaryColor,
              checkmarkColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : textPrimary,
                fontWeight: FontWeight.w500,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
      ],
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
                ...['Name', 'Quantity', 'Value', 'Expiry Date'].map((option) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(option, style: const TextStyle(fontSize: 16)),
                    trailing: _sortBy == option
                        ? Icon(Icons.check, color: primaryColor)
                        : null,
                    onTap: () {
                      setState(() => _sortBy = option);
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

  // Action methods (keep the same implementation as before)
  void _showProductDetails(Product product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildProductDetailsSheet(product),
    );
  }

  Widget _buildProductDetailsSheet(Product product) {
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
                              product.name,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product.sku,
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

                  // Stock Information
                  _buildDetailCard('Stock Information', [
                    _buildDetailRow(
                      'Available Stock',
                      '${product.stockAvailable}',
                    ),
                    _buildDetailRow(
                      'Reserved Stock',
                      '${product.reservedStock}',
                    ),
                    _buildDetailRow(
                      'Stock Value',
                      '\$${product.stockValue.toStringAsFixed(2)}',
                    ),
                    _buildDetailRow('Warehouse', product.warehouse),
                  ]),

                  // Product Details
                  _buildDetailCard('Product Details', [
                    _buildDetailRow('Category', product.category),
                    _buildDetailRow('Batch Info', product.batchInfo),
                    _buildDetailRow(
                      'Expiry Date',
                      _formatDate(product.expiryDate),
                    ),
                  ]),

                  const Spacer(),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _editProduct(product),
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
                          onPressed: () => _adjustStock(product),
                          icon: const Icon(Icons.inventory_2_outlined),
                          label: const Text('Adjust'),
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
                          onPressed: () => _transferStock(product),
                          icon: const Icon(Icons.move_to_inbox),
                          label: const Text('Transfer'),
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

  void _showQuickActions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return SafeArea(
          child: Container(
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
                    children: [
                      const Text(
                        'Quick Actions',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildQuickActionItem(
                        Icons.add_box_outlined,
                        'Add Product',
                        Colors.blue,
                        _addProduct,
                      ),
                      _buildQuickActionItem(
                        Icons.inventory_2_outlined,
                        'Stock Adjustment',
                        Colors.green,
                        () => _adjustStock(null),
                      ),
                      _buildQuickActionItem(
                        Icons.move_to_inbox_outlined,
                        'Stock Transfer',
                        Colors.orange,
                        () => _transferStock(null),
                      ),
                      _buildQuickActionItem(
                        Icons.qr_code_scanner_outlined,
                        'Scan Barcode',
                        Colors.purple,
                        _scanBarcode,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuickActionItem(
    IconData icon,
    String title,
    Color color,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }

  // Placeholder action methods (keep the same implementation as before)
  void _handleProductAction(String action, Product product) {
    switch (action) {
      case 'view':
        _showProductDetails(product);
        break;
      case 'edit':
        _editProduct(product);
        break;
      case 'adjust':
        _adjustStock(product);
        break;
      case 'transfer':
        _transferStock(product);
        break;
    }
  }

  void _addProduct() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Navigate to Add Product screen')),
    );
  }

  void _editProduct(Product product) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Edit product: ${product.name}')));
  }

  void _adjustStock(Product? product) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Adjust stock for: ${product?.name ?? 'selected product'}',
        ),
      ),
    );
  }

  void _transferStock(Product? product) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Transfer stock for: ${product?.name ?? 'selected product'}',
        ),
      ),
    );
  }

  void _scanBarcode() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Barcode scanner activated')));
  }

  Future<void> _refreshInventory() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {});
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Inventory updated')));
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

// Data Models (keep the same as before)
class InventorySummary {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  InventorySummary({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class Product {
  final String name;
  final String sku;
  final String category;
  final int stockAvailable;
  final int reservedStock;
  final double stockValue;
  final String warehouse;
  final String batchInfo;
  final DateTime expiryDate;
  final StockStatus status;

  Product({
    required this.name,
    required this.sku,
    required this.category,
    required this.stockAvailable,
    required this.reservedStock,
    required this.stockValue,
    required this.warehouse,
    required this.batchInfo,
    required this.expiryDate,
    required this.status,
  });
}

enum StockStatus { inStock, lowStock, outOfStock }

class Warehouse {
  final String id;
  final String name;

  Warehouse({required this.id, required this.name});
}
