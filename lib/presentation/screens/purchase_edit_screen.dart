import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_management/blocs/purchase/purchase_bloc.dart';
import 'package:inventory_management/blocs/supplier/supplier_bloc.dart';
import 'package:inventory_management/blocs/product/product_bloc.dart';
import 'package:inventory_management/domain/entities/purchase_entity.dart';
import 'package:inventory_management/domain/entities/supplier_entity.dart';
import 'package:inventory_management/domain/entities/product_entity.dart';
import 'package:intl/intl.dart';

class PurchaseEditScreen extends StatefulWidget {
  final PurchaseEntity purchase;

  const PurchaseEditScreen({super.key, required this.purchase});

  @override
  State<PurchaseEditScreen> createState() => _PurchaseEditScreenState();
}

class _PurchaseItemRow {
  ProductEntity? product;
  TextEditingController quantityController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  _PurchaseItemRow({this.product, int quantity = 1, double price = 0.0}) {
    quantityController.text = quantity.toString();
    priceController.text = price.toString();
  }

  double get total {
    final qty = int.tryParse(quantityController.text) ?? 0;
    final price = double.tryParse(priceController.text) ?? 0.0;
    return qty * price;
  }

  void dispose() {
    quantityController.dispose();
    priceController.dispose();
  }
}

class _PurchaseEditScreenState extends State<PurchaseEditScreen> {
  final _formKey = GlobalKey<FormState>();

  // Modern Blue Color Palette
  final Color primaryBlue = const Color(0xFF4361EE);
  final Color secondaryBlue = const Color(0xFF3A0CA3);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF1E293B);
  final Color textSecondary = const Color(0xFF64748B);
  final Color successGreen = const Color(0xFF10B981);
  final Color errorRed = const Color(0xFFEF4444);

  // Controllers
  final _invoiceController = TextEditingController();
  DateTime _purchaseDate = DateTime.now();

  // Selections
  SupplierEntity? _selectedSupplier;
  final List<_PurchaseItemRow> _items = [];

  // Summary
  double _gstPercent = 18.0;
  double _discountAmount = 0.0;
  final _discountController = TextEditingController(text: '0');

  @override
  void initState() {
    super.initState();
    _initializeData();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SupplierBloc>().add(LoadAllSuppliersEvent());
      context.read<ProductBloc>().add(LoadAllProductsEvent());
    });
  }

  void _initializeData() {
    _invoiceController.text = widget.purchase.invoiceNumber;
    _purchaseDate = widget.purchase.purchaseDate;
    // _discountAmount = widget.purchase.discountAmount; // Assuming available in entity, else 0
    // _gstPercent = widget.purchase.gstPercent; // Assuming available, else 18
    _discountController.text = _discountAmount.toString();

    // Note: Supplier needs to be matched from the bloc list or we create a temp object
    // For now we set it once suppliers are loaded or if we had full object in entity
    // Since Entity only has ID and Name, we might need to wait for SupplierBloc to fully match object
    // But for UI display we can try to find it in the bloc listener or just use the ID if we had it.
    // The PurchaseEntity has supplierId.
  }

  @override
  void dispose() {
    _invoiceController.dispose();
    _discountController.dispose();
    for (var item in _items) {
      item.dispose();
    }
    super.dispose();
  }

  void _addItemRow({ProductEntity? product, int qty = 1, double price = 0.0}) {
    setState(() {
      _items.add(
        _PurchaseItemRow(product: product, quantity: qty, price: price),
      );
    });
  }

  void _removeItemRow(int index) {
    setState(() {
      _items[index].dispose();
      _items.removeAt(index);
    });
  }

  void _updateCalculations() {
    setState(() {
      _discountAmount = double.tryParse(_discountController.text) ?? 0.0;
    });
  }

  double get _subtotal => _items.fold(0.0, (sum, item) => sum + item.total);
  double get _gstAmount => (_subtotal * _gstPercent) / 100;
  double get _grandTotal => _subtotal + _gstAmount - _discountAmount;

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _purchaseDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(
            context,
          ).copyWith(colorScheme: ColorScheme.light(primary: primaryBlue)),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _purchaseDate) {
      setState(() {
        _purchaseDate = picked;
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_selectedSupplier == null && widget.purchase.supplierId == 0) {
        // Check if we have a valid supplier
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a supplier')),
        );
        return;
      }
      if (_items.isEmpty || _items.any((item) => item.product == null)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select products for all items')),
        );
        return;
      }

      final itemsData = _items
          .map(
            (item) => {
              'productId': item.product!.id,
              'quantity': int.parse(item.quantityController.text),
              'purchasePrice': double.parse(item.priceController.text),
              'gstPercent': _gstPercent,
            },
          )
          .toList();

      final purchaseData = {
        'supplierId': _selectedSupplier?.id ?? widget.purchase.supplierId,
        'invoiceNumber': _invoiceController.text,
        'purchaseDate': _purchaseDate.toIso8601String(),
        'items': itemsData,
        'discountAmount': _discountAmount,
        'gstAmount': _gstAmount,
      };

      context.read<PurchaseBloc>().add(
        UpdatePurchaseEvent(id: widget.purchase.id, data: purchaseData),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: MultiBlocListener(
                listeners: [
                  BlocListener<PurchaseBloc, PurchaseState>(
                    listener: (context, state) {
                      if (state is PurchaseUpdated) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text(
                              'Purchase updated successfully!',
                            ),
                            backgroundColor: successGreen,
                          ),
                        );
                      } else if (state is PurchaseError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Error: ${state.message}'),
                            backgroundColor: errorRed,
                          ),
                        );
                      }
                    },
                  ),
                  BlocListener<SupplierBloc, SupplierState>(
                    listener: (context, state) {
                      if (state is SuppliersLoaded &&
                          _selectedSupplier == null) {
                        // Attempt to set initial supplier
                        try {
                          final supplier = state.suppliers.firstWhere(
                            (s) => s.id == widget.purchase.supplierId,
                          );
                          setState(() {
                            _selectedSupplier = supplier;
                          });
                        } catch (e) {
                          // Supplier might have been deleted or not found
                        }
                      }
                    },
                  ),
                  BlocListener<ProductBloc, ProductState>(
                    listener: (context, state) {
                      if (state is ProductsLoaded && _items.isEmpty) {
                        // Populate items from entity only once products are available to map them
                        setState(() {
                          for (var itemData in widget.purchase.items) {
                            try {
                              final product = state.products.firstWhere(
                                (p) => p.id == itemData.productId,
                              );
                              _addItemRow(
                                product: product,
                                qty: itemData.quantity,
                                price: itemData.purchasePrice,
                              );
                            } catch (e) {
                              // Product not found
                            }
                          }
                        });
                      }
                    },
                  ),
                ],
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeaderSection(),
                        const SizedBox(height: 24),
                        _buildSupplierSection(),
                        const SizedBox(height: 24),
                        _buildItemsSection(),
                        const SizedBox(height: 24),
                        _buildSummarySection(),
                        const SizedBox(height: 32),

                        // Submit Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: _submitForm,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryBlue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 4,
                              shadowColor: primaryBlue.withOpacity(0.4),
                            ),
                            child: BlocBuilder<PurchaseBloc, PurchaseState>(
                              builder: (context, state) {
                                return state is PurchaseLoading
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: const [
                                          Icon(Icons.save_outlined),
                                          SizedBox(width: 8),
                                          Text(
                                            'Update Purchase',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ... Reuse UI widgets from PurchaseAddScreen or refactor into shared widgets
  // For now duplicating for speed and independence as per common practice in this codebase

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
                  'Edit Purchase',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                Text(
                  'Modify purchase details',
                  style: TextStyle(fontSize: 12, color: textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionContainer({
    required Widget child,
    required String title,
    required IconData icon,
  }) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: primaryBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: primaryBlue, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(padding: const EdgeInsets.all(20), child: child),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    return _buildSectionContainer(
      title: 'Invoice Details',
      icon: Icons.receipt_long,
      child: Column(
        children: [
          TextFormField(
            controller: _invoiceController,
            decoration: InputDecoration(
              labelText: 'Invoice Number',
              hintText: 'e.g. INV-2023-001',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              prefixIcon: Icon(Icons.numbers, color: textSecondary),
            ),
            validator: (value) =>
                value!.isEmpty ? 'Please enter invoice number' : null,
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: () => _selectDate(context),
            child: InputDecorator(
              decoration: InputDecoration(
                labelText: 'Purchase Date',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.event, color: textSecondary),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    DateFormat('dd MMMM yyyy').format(_purchaseDate),
                    style: TextStyle(color: textPrimary),
                  ),
                  Icon(Icons.arrow_drop_down, color: textSecondary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupplierSection() {
    return _buildSectionContainer(
      title: 'Supplier Information',
      icon: Icons.store,
      child: BlocBuilder<SupplierBloc, SupplierState>(
        builder: (context, state) {
          if (state is SuppliersLoaded) {
            return DropdownButtonFormField<SupplierEntity>(
              value: _selectedSupplier,
              decoration: InputDecoration(
                labelText: 'Select Supplier',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.business, color: textSecondary),
              ),
              items: state.suppliers.map((supplier) {
                return DropdownMenuItem(
                  value: supplier,
                  child: Text(supplier.name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedSupplier = value;
                });
              },
              validator: (value) =>
                  value == null ? 'Please select a supplier' : null,
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildItemsSection() {
    return _buildSectionContainer(
      title: 'Purchase Items',
      icon: Icons.shopping_cart_outlined,
      child: Column(
        children: [
          BlocBuilder<ProductBloc, ProductState>(
            builder: (context, productState) {
              List<ProductEntity> products = [];
              if (productState is ProductsLoaded) {
                products = productState.products;
              }

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _items.length,
                separatorBuilder: (ctx, i) => const Divider(height: 32),
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 3,
                            child: DropdownButtonFormField<ProductEntity>(
                              value: item.product,
                              isExpanded: true,
                              decoration: InputDecoration(
                                labelText: 'Product',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 16,
                                ),
                              ),
                              items: products
                                  .map(
                                    (p) => DropdownMenuItem(
                                      value: p,
                                      child: Text(
                                        p.name,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {
                                setState(() {
                                  item.product = value;
                                  item.priceController.text = value!
                                      .purchasePrice
                                      .toString();
                                  _updateCalculations();
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: () => _removeItemRow(index),
                            icon: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: errorRed.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.delete_outline,
                                color: errorRed,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: item.quantityController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Qty',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onChanged: (_) => _updateCalculations(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: item.priceController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Unit Price',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                prefixText: '₹',
                              ),
                              onChanged: (_) => _updateCalculations(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'Total: ₹${item.total.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: primaryBlue,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => _addItemRow(),
            icon: const Icon(Icons.add),
            label: const Text('Add Another Item'),
            style: OutlinedButton.styleFrom(
              foregroundColor: primaryBlue,
              side: BorderSide(color: primaryBlue),
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummarySection() {
    return _buildSectionContainer(
      title: 'Payment Summary',
      icon: Icons.payments_outlined,
      child: Column(
        children: [
          _buildSummaryRow('Subtotal', _subtotal),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  'GST (${_gstPercent.toStringAsFixed(0)}%)',
                  style: TextStyle(fontSize: 16, color: textSecondary),
                ),
              ),
              Text(
                '₹${_gstAmount.toStringAsFixed(2)}',
                style: TextStyle(fontSize: 16, color: textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Discount',
                  style: TextStyle(fontSize: 16, color: textSecondary),
                ),
              ),
              SizedBox(
                width: 100,
                height: 40,
                child: TextFormField(
                  controller: _discountController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 0,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixText: '₹',
                  ),
                  onChanged: (_) => _updateCalculations(),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(),
          ),
          _buildSummaryRow(
            'Grand Total',
            _grandTotal,
            isBold: true,
            color: primaryBlue,
            fontSize: 24,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    double value, {
    bool isBold = false,
    Color? color,
    double fontSize = 16,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: textSecondary,
          ),
        ),
        Text(
          '₹${value.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: color ?? textPrimary,
          ),
        ),
      ],
    );
  }
}
