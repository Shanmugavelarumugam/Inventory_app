import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_management/blocs/customer/customer_bloc.dart';
import 'package:inventory_management/blocs/customer/customer_event.dart';
import 'package:inventory_management/blocs/customer/customer_state.dart';
import 'package:inventory_management/domain/entities/customer_entity.dart';
import 'package:inventory_management/presentation/screens/customer_add_screen.dart';
import 'package:inventory_management/presentation/screens/customer_edit_screen.dart';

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

  // Backend customers loaded via BLoC
  List<CustomerEntity> _backendCustomers = [];

  @override
  void initState() {
    super.initState();
    // Load customers from backend
    context.read<CustomerBloc>().add(LoadCustomersEvent());
  }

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
          icon: Icon(Icons.refresh, color: textPrimary),
          onPressed: () {
            context.read<CustomerBloc>().add(LoadCustomersEvent());
          },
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
    return BlocBuilder<CustomerBloc, CustomerState>(
      builder: (context, state) {
        if (state is CustomerLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is CustomersLoaded) {
          _backendCustomers = state.customers;
        }

        if (state is CustomerError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text('Error: ${state.message}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<CustomerBloc>().add(LoadCustomersEvent());
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final filteredCustomers = _getFilteredCustomers();

        return CustomScrollView(
          slivers: [
            // Search Bar
            SliverToBoxAdapter(child: _buildSearchBar()),

            // Customers Header
            SliverToBoxAdapter(
              child: _buildCustomersHeader(filteredCustomers.length),
            ),

            // Customers List
            filteredCustomers.isEmpty
                ? SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text(
                          'No customers found',
                          style: TextStyle(color: textSecondary),
                        ),
                      ),
                    ),
                  )
                : SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) =>
                          _buildCustomerItem(filteredCustomers[index]),
                      childCount: filteredCustomers.length,
                    ),
                  ),
          ],
        );
      },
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
        ],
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
        ],
      ),
    );
  }

  Widget _buildCustomerItem(CustomerEntity customer) {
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
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.person_outlined,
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
                    _buildCustomerStatus(CustomerStatus.active),
                  ],
                ),
                const SizedBox(height: 12),

                // Contact info
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    _buildInfoChip('📞 ${customer.phone}'),
                    if (customer.gstNumber.isNotEmpty)
                      _buildInfoChip('GST: ${customer.gstNumber}'),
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
                        'ID',
                        '${customer.id}',
                        Icons.badge_outlined,
                      ),
                      _buildCustomerMetric(
                        'Created',
                        _formatDateShort(customer.createdAt),
                        Icons.calendar_today_outlined,
                      ),
                      _buildCustomerMetric(
                        'Updated',
                        _formatDateShort(customer.updatedAt),
                        Icons.update_outlined,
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
  List<CustomerEntity> _getFilteredCustomers() {
    List<CustomerEntity> filtered = List.from(_backendCustomers);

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

    return filtered;
  }

  void _showCustomerDetails(CustomerEntity customer) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildCustomerDetailsSheet(customer),
    );
  }

  Widget _buildCustomerDetailsSheet(CustomerEntity customer) {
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
                      _buildDetailRow('Customer ID', '${customer.id}'),
                      _buildDetailRow('Company ID', '${customer.companyId}'),
                      _buildDetailRow('Phone', customer.phone),
                      _buildDetailRow('Email', customer.email),
                      _buildDetailRow('GST Number', customer.gstNumber),
                      _buildDetailRow(
                        'Created',
                        _formatDateLong(customer.createdAt),
                      ),
                      _buildDetailRow(
                        'Updated',
                        _formatDateLong(customer.updatedAt),
                      ),
                    ]),

                    // Address
                    _buildDetailCard('Address', [
                      _buildDetailRow('Location', customer.address),
                    ]),

                    // Additional Information
                    _buildDetailCard('Additional Information', [
                      _buildDetailRow('Status', 'Active'),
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
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(Icons.close),
                            label: const Text('Close'),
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

  void _addNewCustomer() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CustomerAddScreen()),
    );
    // Reload customers after adding
    if (mounted) {
      context.read<CustomerBloc>().add(LoadCustomersEvent());
    }
  }

  void _editCustomer(CustomerEntity customer) async {
    Navigator.pop(context); // Close details sheet
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CustomerEditScreen(customer: customer),
      ),
    );
    // Reload customers after editing
    if (mounted) {
      context.read<CustomerBloc>().add(LoadCustomersEvent());
    }
  }

  // Helper methods
  String _formatDateShort(DateTime date) {
    return '${date.day}/${date.month}';
  }

  String _formatDateLong(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

// Using CustomerEntity from domain layer instead of local Customer class

enum CustomerStatus { active, inactive }
