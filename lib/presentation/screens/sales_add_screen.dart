import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_management/blocs/customer/customer_bloc.dart';
import 'package:inventory_management/blocs/customer/customer_event.dart'; // Add this
import 'package:inventory_management/blocs/customer/customer_state.dart';
import 'package:inventory_management/blocs/product/product_bloc.dart';
// Remove product_state import as it is part of product_bloc
import 'package:inventory_management/blocs/sales/sales_bloc.dart';
import 'package:inventory_management/blocs/sales/sales_event.dart';
import 'package:inventory_management/blocs/sales/sales_state.dart';
import 'package:inventory_management/domain/entities/customer_entity.dart';
import 'package:inventory_management/domain/entities/product_entity.dart';

class SalesAddScreen extends StatefulWidget {
  const SalesAddScreen({super.key});

  @override
  State<SalesAddScreen> createState() => _SalesAddScreenState();
}

class _SalesAddScreenState extends State<SalesAddScreen> {
  final _formKey = GlobalKey<FormState>();
  CustomerEntity? _selectedCustomer;
  List<ProductEntity> _products = [];
  final List<Map<String, dynamic>> _selectedItems = [];

  // Colors
  final Color primaryBlue = const Color(0xFF4361EE);
  final Color surfaceColor = Colors.white;
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color textPrimary = const Color(0xFF1E293B);
  final Color textSecondary = const Color(0xFF64748B);

  // Form Controllers
  final _billNoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load customers and products
    context.read<CustomerBloc>().add(LoadCustomersEvent());
    context.read<ProductBloc>().add(LoadAllProductsEvent());

    // Auto-generate Bill No (Simple mock)
    _billNoController.text =
        'INV-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';
  }

  @override
  void dispose() {
    _billNoController.dispose();
    super.dispose();
  }

  void _calculateTotal() {
    setState(() {});
  }

  double get _subtotal {
    return _selectedItems.fold(0.0, (sum, item) {
      return sum + (item['quantity'] * item['price']);
    });
  }

  double get _gstAmount {
    // Assuming 18% GST for now, or per product if available.
    // Using simple logic: 18% on total
    return _subtotal * 0.18;
  }

  double get _discountAmount {
    return 0.0; // Implement discount field later
  }

  double get _grandTotal {
    return _subtotal + _gstAmount - _discountAmount;
  }

  void _saveSale() {
    if (_formKey.currentState!.validate()) {
      if (_selectedCustomer == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a customer')),
        );
        return;
      }
      if (_selectedItems.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please add at least one item')),
        );
        return;
      }

      final saleData = {
        'billNo': _billNoController.text,
        'date': DateTime.now().toIso8601String(),
        'customerId': _selectedCustomer!.id,
        'paymentStatus': 'Pending', // Default
        'paymentType': 'Cash', // Default
        'subTotal': _subtotal.toString(),
        'gst': _gstAmount.toString(),
        'discount': _discountAmount.toString(),
        'totalAmount': _grandTotal.toString(),
        'items': _selectedItems
            .map(
              (item) => {
                'productId': (item['product'] as ProductEntity).id,
                'quantity': item['quantity'],
                'unitPrice': item['price'],
                'subTotal': (item['quantity'] * item['price']).toString(),
              },
            )
            .toList(),
      };

      context.read<SalesBloc>().add(CreateSaleEvent(saleData));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'New Sale',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: surfaceColor,
        foregroundColor: textPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocListener<SalesBloc, SalesState>(
        listener: (context, state) {
          if (state is SaleCreated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Sale created successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context);
          } else if (state is SalesError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bill Info
                _buildCard(
                  title: 'Invoice Details',
                  children: [
                    TextFormField(
                      controller: _billNoController,
                      decoration: const InputDecoration(labelText: 'Bill No'),
                      readOnly: true, // Or editable
                    ),
                    const SizedBox(height: 16),
                    BlocBuilder<CustomerBloc, CustomerState>(
                      builder: (context, state) {
                        List<CustomerEntity> customers = [];
                        if (state is CustomersLoaded) {
                          customers = state.customers;
                        }
                        return DropdownButtonFormField<CustomerEntity>(
                          decoration: const InputDecoration(
                            labelText: 'Customer',
                          ),
                          value: _selectedCustomer,
                          items: customers
                              .map(
                                (c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(c.name),
                                ),
                              )
                              .toList(),
                          onChanged: (val) {
                            setState(() => _selectedCustomer = val);
                          },
                          validator: (val) => val == null ? 'Required' : null,
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Items
                _buildCard(
                  title: 'Items',
                  children: [
                    if (_selectedItems.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Text('No items added'),
                        ),
                      ),

                    ..._selectedItems.asMap().entries.map((entry) {
                      final index = entry.key;
                      final item = entry.value;
                      final product = item['product'] as ProductEntity;
                      return ListTile(
                        leading: CircleAvatar(child: Text('${index + 1}')),
                        title: Text(product.name),
                        subtitle: Text(
                          '${item['quantity']} x ₹${item['price']}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '₹${(item['quantity'] * item['price']).toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.remove_circle_outline,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                setState(() {
                                  _selectedItems.removeAt(index);
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    }),

                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _showAddItemSheet,
                      icon: const Icon(Icons.add),
                      label: const Text('Add Item'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryBlue,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 48),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Total
                _buildCard(
                  title: 'Payment',
                  children: [
                    _buildSummaryRow('Subtotal', _subtotal),
                    _buildSummaryRow('GST (18%)', _gstAmount),
                    const Divider(),
                    _buildSummaryRow('Total', _grandTotal, isBold: true),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: _saveSale,
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryBlue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            'Create Sale',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _buildCard({required String title, required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isBold ? textPrimary : textSecondary,
            ),
          ),
          Text(
            '₹${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  void _showAddItemSheet() {
    ProductEntity? selectedProduct;
    int quantity = 1;
    final qtyController = TextEditingController(text: '1');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Add Item',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              BlocBuilder<ProductBloc, ProductState>(
                builder: (context, state) {
                  List<ProductEntity> products = [];
                  if (state is ProductsLoaded) {
                    // Changed from ProductLoaded
                    products = state.products;
                  }
                  return DropdownButtonFormField<ProductEntity>(
                    decoration: const InputDecoration(
                      labelText: 'Select Product',
                    ),
                    items: products
                        .map(
                          (p) => DropdownMenuItem(
                            value: p,
                            // Correct field names: stock and salePrice
                            child: Text('${p.name} (Stock: ${p.stock})'),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      setSheetState(() => selectedProduct = val);
                    },
                  );
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: qtyController,
                decoration: const InputDecoration(labelText: 'Quantity'),
                keyboardType: TextInputType.number,
                onChanged: (val) {
                  quantity = int.tryParse(val) ?? 1;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (selectedProduct != null) {
                    setState(() {
                      _selectedItems.add({
                        'product': selectedProduct,
                        'quantity': quantity,
                        // salePrice is double in entity
                        'price': selectedProduct!.salePrice,
                      });
                    });
                    Navigator.pop(context);
                  }
                },
                child: const Text('Add to Cart'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
