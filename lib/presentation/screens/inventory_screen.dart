import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_management/blocs/inventory/inventory_bloc.dart';
import 'package:inventory_management/blocs/product/product_bloc.dart';
import 'package:inventory_management/domain/entities/low_stock_entity.dart';
import 'package:inventory_management/domain/entities/product_entity.dart';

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

  // Filter states
  String _selectedCategory = 'All Categories';
  String _selectedStockStatus = 'All Status';
  String _sortBy = 'Name';
  String _searchQuery = '';

  // Summary data
  List<InventorySummary> summaryCards = [];

  // Warehouse list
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

  @override
  void initState() {
    super.initState();
    // Load data when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InventoryBloc>().add(LoadLowStockEvent());
      context.read<InventoryBloc>().add(LoadInventorySummaryEvent());
      context.read<ProductBloc>().add(LoadAllProductsEvent());
    });
  }

  void _updateSummaryCards(List<ProductEntity> products) {
    // Calculate totals from products
    int totalSKUs = products.length;
    double totalValue = products.fold(
      0.0,
      (sum, product) => sum + (product.stock * product.purchasePrice),
    );

    // Count low stock items (stock < minStockLevel)
    int lowStockCount = products
        .where((product) => product.stock < product.minStockLevel)
        .length;

    // For fast moving, we could track sales but for now use a placeholder
    int fastMovingCount = 0; // You can implement sales tracking later

    setState(() {
      summaryCards = [
        InventorySummary(
          title: 'Total SKUs',
          value: totalSKUs.toString(),
          icon: Icons.inventory_2_outlined,
          color: Colors.blue,
        ),
        InventorySummary(
          title: 'Stock Value',
          value: '₹${totalValue.toStringAsFixed(0)}',
          icon: Icons.attach_money_outlined,
          color: Colors.green,
        ),
        InventorySummary(
          title: 'Low Stock',
          value: lowStockCount.toString(),
          icon: Icons.warning_amber_outlined,
          color: Colors.orange,
        ),
        InventorySummary(
          title: 'Fast Moving',
          value: fastMovingCount.toString(),
          icon: Icons.trending_up_outlined,
          color: Colors.purple,
        ),
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 360;
    final bool isMediumScreen = screenWidth < 400;

    return MultiBlocListener(
      listeners: [
        BlocListener<ProductBloc, ProductState>(
          listener: (context, state) {
            if (state is ProductsLoaded) {
              _updateSummaryCards(state.products);
            }
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: _buildAppBar(),
        body: BlocBuilder<ProductBloc, ProductState>(
          builder: (context, productState) {
            final products = productState is ProductsLoaded
                ? productState.products
                : <ProductEntity>[];

            return CustomScrollView(
              slivers: [
                // Search Bar
                SliverToBoxAdapter(child: _buildSearchBar()),

                // Summary Cards
                SliverToBoxAdapter(
                  child: _buildSummaryCards(
                    isSmallScreen,
                    isMediumScreen,
                    screenWidth,
                  ),
                ),

                // Low Stock Alert Section
                SliverToBoxAdapter(child: _buildLowStockSection()),

                // Active Filters
                SliverToBoxAdapter(child: _buildActiveFilters()),

                // Inventory List Header
                SliverToBoxAdapter(child: _buildListHeader(products.length)),

                // Products List
                if (productState is ProductLoading)
                  const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (productState is ProductsLoaded)
                  _buildProductList(products)
                else if (productState is ProductError)
                  SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 50,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 16),
                          Text('Error: ${productState.message}'),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              context.read<ProductBloc>().add(
                                LoadAllProductsEvent(),
                              );
                              context.read<InventoryBloc>().add(
                                LoadLowStockEvent(),
                              );
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  SliverFillRemaining(
                    child: Center(
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<ProductBloc>().add(
                            LoadAllProductsEvent(),
                          );
                          context.read<InventoryBloc>().add(
                            LoadLowStockEvent(),
                          );
                        },
                        child: const Text('Load Products'),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        floatingActionButton: _buildFloatingActionButton(),
      ),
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

  Widget _buildLowStockSection() {
    return BlocBuilder<InventoryBloc, InventoryState>(
      builder: (context, state) {
        if (state is LowStockLoaded && state.items.isNotEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Low Stock Alert',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigate to low stock screen
                      },
                      child: Text(
                        'View All',
                        style: TextStyle(color: primaryColor),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.items.take(5).length,
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    return _buildLowStockCard(item);
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildLowStockCard(LowStockEntity item) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.orange.withOpacity(0.1),
            Colors.orange.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${item.stock} left',
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.orange,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Value:',
                    style: TextStyle(fontSize: 10, color: textSecondary),
                  ),
                  Text(
                    '₹${item.stockValue.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  // Navigate to buy/purchase screen
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Buy', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActiveFilters() {
    final activeFilters = <String>[];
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

  Widget _buildProductList(List<ProductEntity> products) {
    final filteredProducts = _getFilteredProducts(products);

    if (filteredProducts.isEmpty) {
      return SliverFillRemaining(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 60,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'No products found',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your filters or add new products',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => _buildProductItem(filteredProducts[index]),
        childCount: filteredProducts.length,
      ),
    );
  }

  Widget _buildProductItem(ProductEntity product) {
    final stockStatus = _getStockStatus(product);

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
                    _buildStockStatusWidget(stockStatus),
                  ],
                ),
                const SizedBox(height: 12),

                // Category and Unit
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    _buildInfoChip('📱 Category ${product.categoryId}'),
                    _buildInfoChip('📏 ${product.unit}'),
                    if (product.minStockLevel > 0)
                      _buildInfoChip('🎯 Min: ${product.minStockLevel}'),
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
                        '${product.stock}',
                        Icons.inventory_2_outlined,
                      ),
                      _buildStockInfo(
                        'Purchase',
                        '₹${product.purchasePrice.toStringAsFixed(2)}',
                        Icons.shopping_cart_outlined,
                      ),
                      _buildStockInfo(
                        'Sale',
                        '₹${product.salePrice.toStringAsFixed(2)}',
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

  StockStatus _getStockStatus(ProductEntity product) {
    if (product.stock <= 0) {
      return StockStatus.outOfStock;
    } else if (product.stock < product.minStockLevel) {
      return StockStatus.lowStock;
    } else {
      return StockStatus.inStock;
    }
  }

  Widget _buildStockStatusWidget(StockStatus status) {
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 60), // move FAB up
      child: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/add-product');
        },
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add),
      ),
    );
  }

  // Filter methods
  List<ProductEntity> _getFilteredProducts(List<ProductEntity> products) {
    List<ProductEntity> filtered = List.from(products);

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

    if (_selectedCategory != 'All Categories') {
      // Since we don't have category names in ProductEntity,
      // we can filter by category ID if needed
      // For now, this filter will be based on categoryId
    }

    if (_selectedStockStatus != 'All Status') {
      final StockStatus status = _selectedStockStatus == 'Low Stock'
          ? StockStatus.lowStock
          : _selectedStockStatus == 'Out of Stock'
          ? StockStatus.outOfStock
          : StockStatus.inStock;

      filtered = filtered
          .where((product) => _getStockStatus(product) == status)
          .toList();
    }

    filtered.sort((a, b) {
      switch (_sortBy) {
        case 'Name':
          return a.name.compareTo(b.name);
        case 'Quantity':
          return b.stock.compareTo(a.stock);
        case 'Value':
          return (b.stock * b.purchasePrice).compareTo(
            a.stock * a.purchasePrice,
          );
        default:
          return 0;
      }
    });

    return filtered;
  }

  void _removeFilter(String filter) {
    setState(() {
      if (_selectedCategory == filter) {
        _selectedCategory = 'All Categories';
      } else if (_selectedStockStatus == filter) {
        _selectedStockStatus = 'All Status';
      }
    });
  }

  // Dialog methods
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
                ...['Name', 'Quantity', 'Value'].map((option) {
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

  // Action methods
  void _showProductDetails(ProductEntity product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildProductDetailsSheet(product),
    );
  }

  Widget _buildProductDetailsSheet(ProductEntity product) {
    final stockStatus = _getStockStatus(product);
    Color statusColor;
    String statusText;

    switch (stockStatus) {
      case StockStatus.inStock:
        statusColor = Colors.green;
        statusText = 'In Stock';
        break;
      case StockStatus.lowStock:
        statusColor = Colors.orange;
        statusText = 'Low Stock';
        break;
      case StockStatus.outOfStock:
        statusColor = Colors.red;
        statusText = 'Out of Stock';
        break;
    }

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
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          statusText,
                          style: TextStyle(
                            color: statusColor,
                            fontWeight: FontWeight.w600,
                          ),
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
                    _buildDetailRow('Available Stock', '${product.stock}'),
                    _buildDetailRow(
                      'Min Stock Level',
                      '${product.minStockLevel}',
                    ),
                    _buildDetailRow(
                      'Stock Value',
                      '₹${(product.stock * product.purchasePrice).toStringAsFixed(2)}',
                    ),
                  ]),

                  // Pricing Information
                  _buildDetailCard('Pricing Information', [
                    _buildDetailRow(
                      'Purchase Price',
                      '₹${product.purchasePrice.toStringAsFixed(2)}',
                    ),
                    _buildDetailRow(
                      'Sale Price',
                      '₹${product.salePrice.toStringAsFixed(2)}',
                    ),
                    _buildDetailRow('GST Percentage', '${product.gstPercent}%'),
                    _buildDetailRow('Unit', product.unit),
                  ]),

                  // Product Details
                  _buildDetailCard('Product Details', [
                    _buildDetailRow('Category ID', '${product.categoryId}'),
                    _buildDetailRow(
                      'Status',
                      product.isActive ? 'Active' : 'Inactive',
                    ),
                  ]),

                  const Spacer(),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pushNamed(
                              context,
                              '/edit-product',
                              arguments: product,
                            );
                          },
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
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pushNamed(context, '/add-purchase');
                          },
                          icon: const Icon(Icons.shopping_cart_outlined),
                          label: const Text('Buy Stock'),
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
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pushNamed(context, '/add-sale');
                          },
                          icon: const Icon(Icons.sell_outlined),
                          label: const Text('Sell'),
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

  void _scanBarcode() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Barcode scanner activated')));
  }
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

  /// Factory constructor to convert ProductEntity to Product
  /// This is useful when integrating with BLoC that returns ProductEntity
  factory Product.fromEntity(
    dynamic entity, {
    String? categoryName,
    String? warehouseName,
    String? batchInfo,
    DateTime? expiryDate,
    int reservedStock = 0,
  }) {
    return Product(
      name: entity.name,
      sku: entity.sku,
      category: categoryName ?? 'Uncategorized',
      stockAvailable: entity.stock,
      reservedStock: reservedStock,
      stockValue: entity.salePrice * entity.stock,
      warehouse: warehouseName ?? 'Main Warehouse',
      batchInfo: batchInfo ?? 'BATCH-${entity.id}',
      expiryDate: expiryDate ?? DateTime.now().add(const Duration(days: 365)),
      status: entity.stock > entity.minStockLevel
          ? StockStatus.inStock
          : (entity.stock > 0 ? StockStatus.lowStock : StockStatus.outOfStock),
    );
  }
}

// Data Models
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

enum StockStatus { inStock, lowStock, outOfStock }

class Warehouse {
  final String id;
  final String name;

  Warehouse({required this.id, required this.name});
}
