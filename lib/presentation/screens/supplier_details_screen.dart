import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:inventory_management/blocs/supplier/supplier_bloc.dart';
import 'package:inventory_management/domain/entities/supplier_entity.dart';
import 'package:inventory_management/presentation/screens/supplier_edit_screen.dart';

class SupplierDetailsScreen extends StatelessWidget {
  final int supplierId;

  const SupplierDetailsScreen({super.key, required this.supplierId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: context.read<SupplierBloc>(),
      child: _SupplierDetailsContent(supplierId: supplierId),
    );
  }
}

class _SupplierDetailsContent extends StatefulWidget {
  final int supplierId;

  const _SupplierDetailsContent({required this.supplierId});

  @override
  State<_SupplierDetailsContent> createState() =>
      _SupplierDetailsContentState();
}

class _SupplierDetailsContentState extends State<_SupplierDetailsContent> {
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);
  final Color successColor = const Color(0xFF10B981);
  final Color cardGradientStart = const Color(0xFFF8FAFF);
  final Color cardGradientEnd = const Color(0xFFEFF4FF);

  @override
  void initState() {
    super.initState();
    // Load supplier details if not already loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SupplierBloc>().add(
        LoadSupplierByIdEvent(id: widget.supplierId),
      );
    });
  }

  void _showDeleteConfirmationDialog(SupplierEntity supplier) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Supplier'),
        content: Text('Are you sure you want to delete ${supplier.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<SupplierBloc>().add(
                DeleteSupplierEvent(id: supplier.id),
              );
              Navigator.pop(context);
              Navigator.pop(context); // Close details screen
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${supplier.name} deleted'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy - hh:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: BlocListener<SupplierBloc, SupplierState>(
        listener: (context, state) {
          if (state is SupplierError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: BlocBuilder<SupplierBloc, SupplierState>(
          builder: (context, state) {
            final screenWidth = MediaQuery.of(context).size.width;
            final isSmallScreen = screenWidth < 360;

            if (state is SupplierLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is SupplierError) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 64),
                  const SizedBox(height: 16),
                  Text(state.message, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<SupplierBloc>().add(
                        LoadSupplierByIdEvent(id: widget.supplierId),
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              );
            }

            SupplierEntity? supplier;
            if (state is SupplierLoaded &&
                state.supplier.id == widget.supplierId) {
              supplier = state.supplier;
            } else if (state is SuppliersLoaded) {
              supplier = state.suppliers.firstWhere(
                (s) => s.id == widget.supplierId,
              );
            }

            if (supplier == null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.person_off_outlined,
                      color: Colors.grey,
                      size: 64,
                    ),
                    const SizedBox(height: 16),
                    const Text('Supplier not found'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Go Back'),
                    ),
                  ],
                ),
              );
            }

            return CustomScrollView(
              slivers: [
                // App Bar
                SliverAppBar(
                  expandedHeight: 200,
                  floating: false,
                  pinned: true,
                  backgroundColor: primaryBlue,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(
                      supplier.name,
                      style: TextStyle(
                        fontSize: isSmallScreen ? 18 : 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    background: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [primaryDarkBlue, primaryBlue],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 3,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              supplier.name[0].toUpperCase(),
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.white),
                      onPressed: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (context) =>
                        //         EditSupplierScreen(supplierId: supplier!.id),
                        //   ),
                        // );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),

                // Content
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmallScreen ? 16 : 20,
                      vertical: 20,
                    ),
                    child: Column(
                      children: [
                        // Supplier ID Card
                        Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [cardGradientStart, cardGradientEnd],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: primaryBlue.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.badge_outlined,
                                  color: primaryBlue,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Supplier ID',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '#${supplier.id.toString().padLeft(4, '0')}',
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    Text(
                                      'Company ID: ${supplier.companyId}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Contact Information Card
                        _buildDetailCard(
                          title: 'Contact Information',
                          icon: Icons.contact_phone_outlined,
                          iconColor: Colors.blue,
                          children: [
                            _buildDetailRow(
                              icon: Icons.phone_outlined,
                              label: 'Phone Number',
                              value: supplier.phone,
                              iconColor: Colors.green,
                            ),
                            const SizedBox(height: 12),
                            _buildDetailRow(
                              icon: Icons.email_outlined,
                              label: 'Email Address',
                              value: supplier.email,
                              iconColor: Colors.orange,
                            ),
                            const SizedBox(height: 12),
                            _buildDetailRow(
                              icon: Icons.location_on_outlined,
                              label: 'Business Address',
                              value: supplier.address,
                              iconColor: Colors.red,
                              maxLines: 3,
                            ),
                            if (supplier.gstNumber.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              _buildDetailRow(
                                icon: Icons.receipt_long_outlined,
                                label: 'GST Number',
                                value: supplier.gstNumber,
                                iconColor: Colors.purple,
                              ),
                            ],
                          ],
                        ),

                        // Timestamps Card
                        _buildDetailCard(
                          title: 'Registration Details',
                          icon: Icons.access_time_outlined,
                          iconColor: Colors.amber,
                          children: [
                            _buildDetailRow(
                              icon: Icons.add_circle_outline,
                              label: 'Created',
                              value: _formatDate(supplier.createdAt),
                              iconColor: successColor,
                            ),
                            const SizedBox(height: 12),
                            _buildDetailRow(
                              icon: Icons.update_outlined,
                              label: 'Last Updated',
                              value: _formatDate(supplier.updatedAt),
                              iconColor: Colors.blue,
                            ),
                          ],
                        ),

                        // Quick Actions
                        Container(
                          margin: const EdgeInsets.only(top: 24, bottom: 40),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                blurRadius: 20,
                                offset: const Offset(0, 5),
                              ),
                            ],
                            border: Border.all(
                              color: Colors.grey.withOpacity(0.1),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Quick Actions',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.grey[900],
                                ),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildActionButton(
                                      icon: Icons.edit_outlined,
                                      label: 'Edit',
                                      color: primaryBlue,
                                      onTap: () {
                                        // Navigator.push(
                                        //   context,
                                        //   MaterialPageRoute(
                                        //     builder: (context) =>
                                        //         EditSupplierScreen(
                                        //       supplierId: supplier.id,
                                        //     ),
                                        //   ),
                                        // );
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildActionButton(
                                      icon: Icons.delete_outlined,
                                      label: 'Delete',
                                      color: Colors.red,
                                      onTap: () {},
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildActionButton(
                                      icon: Icons.phone_outlined,
                                      label: 'Call',
                                      color: Colors.green,
                                      onTap: () {
                                        // Implement call functionality
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildActionButton(
                                      icon: Icons.email_outlined,
                                      label: 'Email',
                                      color: Colors.orange,
                                      onTap: () {
                                        // Implement email functionality
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildDetailCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 5),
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
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey[900],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    required Color iconColor,
    int maxLines = 1,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
                maxLines: maxLines,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3), width: 1.5),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
