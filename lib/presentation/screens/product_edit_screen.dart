import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_management/blocs/product/product_bloc.dart';
import 'package:inventory_management/blocs/category/category_bloc.dart';
import 'package:inventory_management/blocs/category/category_event.dart';
import 'package:inventory_management/blocs/category/category_state.dart';
import 'package:inventory_management/domain/entities/product_entity.dart';
import 'package:inventory_management/domain/entities/category_entity.dart';
import 'package:inventory_management/presentation/screens/category_add_screen.dart';

class ProductEditScreen extends StatefulWidget {
  final ProductEntity product;

  const ProductEditScreen({super.key, required this.product});

  @override
  State<ProductEditScreen> createState() => _ProductEditScreenState();
}

class _ProductEditScreenState extends State<ProductEditScreen> {
  // Modern blue color palette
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

  late final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(text: widget.product.name);
  late final _skuController = TextEditingController(text: widget.product.sku);
  late final _purchasePriceController = TextEditingController(
    text: widget.product.purchasePrice.toString(),
  );
  late final _salePriceController = TextEditingController(
    text: widget.product.salePrice.toString(),
  );
  late final _gstPercentController = TextEditingController(
    text: widget.product.gstPercent.toString(),
  );
  late final _stockController = TextEditingController(
    text: widget.product.stock.toString(),
  );
  late final _minStockLevelController = TextEditingController(
    text: widget.product.minStockLevel.toString(),
  );
  late final _unitController = TextEditingController(text: widget.product.unit);
  late bool _isActive = widget.product.isActive;
  late int? _selectedCategoryId = widget.product.categoryId;

  // Step tracking
  int _currentStep = 0;
  final List<String> _stepTitles = ['Basic Info', 'Pricing', 'Stock & Unit'];

  @override
  void initState() {
    super.initState();
    // Load categories when screen opens
    context.read<CategoryBloc>().add(LoadCategoriesEvent());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _skuController.dispose();
    _purchasePriceController.dispose();
    _salePriceController.dispose();
    _gstPercentController.dispose();
    _stockController.dispose();
    _minStockLevelController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  bool _validateCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _nameController.text.isNotEmpty &&
            _skuController.text.isNotEmpty &&
            _selectedCategoryId != null;
      case 1:
        return _purchasePriceController.text.isNotEmpty &&
            _salePriceController.text.isNotEmpty &&
            _gstPercentController.text.isNotEmpty;
      case 2:
        return _stockController.text.isNotEmpty &&
            _minStockLevelController.text.isNotEmpty &&
            _unitController.text.isNotEmpty;
      default:
        return false;
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final productData = {
        'name': _nameController.text,
        'sku': _skuController.text,
        'categoryId': _selectedCategoryId,
        'purchasePrice': double.parse(_purchasePriceController.text),
        'salePrice': double.parse(_salePriceController.text),
        'gstPercent': double.parse(_gstPercentController.text),
        'stock': int.parse(_stockController.text),
        'minStockLevel': int.parse(_minStockLevelController.text),
        'unit': _unitController.text,
        'isActive': _isActive,
      };

      context.read<ProductBloc>().add(
        UpdateProductEvent(id: widget.product.id, data: productData),
      );
    }
  }

  void _deleteProduct() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Product'),
        content: const Text(
          'Are you sure you want to delete this product? This action cannot be undone.',
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<ProductBloc>().add(
                DeleteProductEvent(id: widget.product.id),
              );
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Go back to products screen
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: errorRed,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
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
              child: BlocConsumer<ProductBloc, ProductState>(
                listener: (context, state) {
                  if (state is ProductUpdated) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Product updated successfully'),
                        backgroundColor: successGreen,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    Navigator.pop(context);
                  } else if (state is ProductError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Error: ${state.message}'),
                        backgroundColor: errorRed,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },

                builder: (context, state) {
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isSmallScreen ? 16 : 24,
                        vertical: 16,
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Step Indicator
                            _buildStepIndicator(),
                            const SizedBox(height: 32),

                            // Form Content
                            IndexedStack(
                              index: _currentStep,
                              children: [
                                // Step 1: Basic Info
                                _buildStep1(),
                                // Step 2: Pricing
                                _buildStep2(),
                                // Step 3: Stock & Unit
                                _buildStep3(),
                              ],
                            ),

                            const SizedBox(height: 32),

                            // Navigation Buttons
                            _buildNavigationButtons(state),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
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
          // Back Button
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back_ios_new, color: textPrimary, size: 20),
          ),

          const SizedBox(width: 8),

          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Edit Product',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                Text(
                  widget.product.name,
                  style: TextStyle(fontSize: 12, color: textSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Delete Button
          IconButton(
            onPressed: _deleteProduct,
            icon: Icon(Icons.delete_outline, color: errorRed, size: 24),
            tooltip: 'Delete Product',
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _stepTitles.asMap().entries.map((entry) {
        final index = entry.key;
        final title = entry.value;
        final isActive = _currentStep == index;
        final isCompleted = _currentStep > index;

        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 2,
                      color: isCompleted || isActive
                          ? primaryBlue
                          : Colors.grey.shade300,
                    ),
                  ),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: isCompleted || isActive
                          ? primaryBlue
                          : Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: isCompleted
                          ? Icon(Icons.check, color: Colors.white, size: 16)
                          : Text(
                              '${index + 1}',
                              style: TextStyle(
                                color: isActive
                                    ? Colors.white
                                    : Colors.grey.shade700,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                  if (index < _stepTitles.length - 1)
                    Expanded(
                      child: Container(
                        height: 2,
                        color: isCompleted ? primaryBlue : Colors.grey.shade300,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  color: isActive ? primaryBlue : textSecondary,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Basic Information',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Edit product name, SKU and category',
          style: TextStyle(fontSize: 14, color: textSecondary),
        ),
        const SizedBox(height: 24),

        // Product Name
        _buildFormField(
          controller: _nameController,
          label: 'Product Name',
          hint: 'Enter product name',
          icon: Icons.inventory_2_outlined,
          isRequired: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter product name';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // SKU
        _buildFormField(
          controller: _skuController,
          label: 'SKU (Stock Keeping Unit)',
          hint: 'Enter SKU code',
          icon: Icons.qr_code,
          isRequired: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter SKU';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Category
        BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, categoryState) {
            final categories = categoryState is CategoriesLoaded
                ? categoryState.categories
                : <CategoryEntity>[];

            // Check if selected category exists in the list
            final categoryExists = categories.any(
              (cat) => cat.id == _selectedCategoryId,
            );

            // If selected category doesn't exist, reset to null
            if (!categoryExists && _selectedCategoryId != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                setState(() {
                  _selectedCategoryId = null;
                });
              });
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Category *',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: primaryBlue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.category,
                            color: primaryBlue,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: DropdownButton<int>(
                            value: categoryExists ? _selectedCategoryId : null,
                            hint: Text(
                              'Select category',
                              style: TextStyle(color: textSecondary),
                            ),
                            underline: const SizedBox(),
                            isExpanded: true,
                            items: categories.map((category) {
                              return DropdownMenuItem<int>(
                                value: category.id,
                                child: Text(category.name),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedCategoryId = value;
                              });
                            },
                          ),
                        ),
                        IconButton(
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CategoryAddScreen(),
                              ),
                            );
                            if (mounted) {
                              context.read<CategoryBloc>().add(
                                LoadCategoriesEvent(),
                              );
                            }
                          },
                          icon: Icon(
                            Icons.add_circle_outline,
                            color: primaryBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_selectedCategoryId == null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4, left: 4),
                    child: Text(
                      'Please select a category',
                      style: TextStyle(color: errorRed, fontSize: 12),
                    ),
                  ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CategoryAddScreen(),
                        ),
                      );
                      if (mounted) {
                        context.read<CategoryBloc>().add(LoadCategoriesEvent());
                      }
                    },
                    icon: Icon(Icons.add, size: 16, color: primaryBlue),
                    label: Text(
                      'Add New Category',
                      style: TextStyle(color: primaryBlue),
                    ),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      side: BorderSide(color: primaryBlue),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pricing Information',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Edit purchase price, sale price and GST',
          style: TextStyle(fontSize: 14, color: textSecondary),
        ),
        const SizedBox(height: 24),

        // Purchase Price
        _buildFormField(
          controller: _purchasePriceController,
          label: 'Purchase Price',
          hint: 'Enter purchase price',
          icon: Icons.shopping_cart_outlined,
          isRequired: true,
          prefix: '₹',
          keyboardType: TextInputType.number,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter purchase price';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Sale Price
        _buildFormField(
          controller: _salePriceController,
          label: 'Sale Price',
          hint: 'Enter sale price',
          icon: Icons.attach_money_outlined,
          isRequired: true,
          prefix: '₹',
          keyboardType: TextInputType.number,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter sale price';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // GST Percentage
        _buildFormField(
          controller: _gstPercentController,
          label: 'GST Percentage',
          hint: 'Enter GST percentage',
          icon: Icons.percent,
          isRequired: true,
          suffix: '%',
          keyboardType: TextInputType.number,
          helperText: 'Enter value between 0-100',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter GST percentage';
            }
            final gst = double.tryParse(value);
            if (gst == null) {
              return 'Please enter a valid number';
            }
            if (gst < 0 || gst > 100) {
              return 'GST must be between 0 and 100';
            }
            return null;
          },
        ),

        // Price Comparison Info
        if (_purchasePriceController.text.isNotEmpty &&
            _salePriceController.text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: primaryBlue.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: primaryBlue.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: primaryBlue, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _calculateProfitMargin(),
                      style: TextStyle(fontSize: 12, color: textPrimary),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Stock & Unit',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Edit stock details and unit of measurement',
          style: TextStyle(fontSize: 14, color: textSecondary),
        ),
        const SizedBox(height: 24),

        // Current Stock
        _buildFormField(
          controller: _stockController,
          label: 'Current Stock',
          hint: 'Enter current stock quantity',
          icon: Icons.inventory_outlined,
          isRequired: true,
          keyboardType: TextInputType.number,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter stock quantity';
            }
            final stock = int.tryParse(value);
            if (stock == null) {
              return 'Please enter a valid number';
            }
            if (stock < 0) {
              return 'Stock cannot be negative';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Min Stock Level
        _buildFormField(
          controller: _minStockLevelController,
          label: 'Minimum Stock Level',
          hint: 'Enter minimum stock level',
          icon: Icons.warning_amber_outlined,
          isRequired: true,
          keyboardType: TextInputType.number,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter minimum stock level';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Unit
        _buildFormField(
          controller: _unitController,
          label: 'Unit of Measurement',
          hint: 'e.g., pcs, kg, L, box',
          icon: Icons.square_foot,
          isRequired: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter unit';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Active Status
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _isActive
                      ? Icons.check_circle_outline
                      : Icons.remove_circle_outline,
                  color: _isActive ? successGreen : textSecondary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Product Status',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    Text(
                      _isActive
                          ? 'Product will be active'
                          : 'Product will be inactive',
                      style: TextStyle(fontSize: 12, color: textSecondary),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _isActive,
                onChanged: (value) {
                  setState(() {
                    _isActive = value;
                  });
                },
                activeColor: primaryBlue,
              ),
            ],
          ),
        ),

        // Stock Info Summary
        if (_stockController.text.isNotEmpty &&
            _minStockLevelController.text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _calculateStockStatusColor().withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _calculateStockStatusColor().withOpacity(0.2),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: _calculateStockStatusColor(),
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _calculateStockStatus(),
                      style: TextStyle(fontSize: 12, color: textPrimary),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool isRequired = false,
    String? prefix,
    String? suffix,
    String? helperText,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: textPrimary,
              ),
            ),
            if (isRequired)
              Text(
                ' *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: errorRed,
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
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
                Expanded(
                  child: TextFormField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: hint,
                      hintStyle: TextStyle(color: textSecondary),
                      border: InputBorder.none,
                      prefixText: prefix,
                      suffixText: suffix,
                    ),
                    keyboardType: keyboardType,
                    validator: validator,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (helperText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 4),
            child: Text(
              helperText,
              style: TextStyle(color: textSecondary, fontSize: 12),
            ),
          ),
      ],
    );
  }

  Widget _buildNavigationButtons(ProductState state) {
    return Row(
      children: [
        // Back Button
        if (_currentStep > 0)
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                setState(() {
                  _currentStep--;
                });
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                side: BorderSide(color: primaryBlue),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.arrow_back, color: primaryBlue, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'Back',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: primaryBlue,
                    ),
                  ),
                ],
              ),
            ),
          ),

        if (_currentStep > 0) const SizedBox(width: 12),

        // Next/Submit Button
        Expanded(
          flex: _currentStep == 0 ? 2 : 1,
          child: ElevatedButton(
            onPressed: () {
              if (_currentStep < _stepTitles.length - 1) {
                if (_validateCurrentStep()) {
                  setState(() {
                    _currentStep++;
                  });
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Please fill all required fields'),
                      backgroundColor: errorRed,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              } else {
                if (_formKey.currentState!.validate()) {
                  _submitForm();
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: state is ProductLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation(Colors.white),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _currentStep < _stepTitles.length - 1
                            ? 'Next'
                            : 'Update Product',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        _currentStep < _stepTitles.length - 1
                            ? Icons.arrow_forward
                            : Icons.check_circle_outline,
                        color: Colors.white,
                        size: 20,
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  String _calculateProfitMargin() {
    try {
      final purchasePrice = double.tryParse(_purchasePriceController.text);
      final salePrice = double.tryParse(_salePriceController.text);

      if (purchasePrice == null || salePrice == null) return '';

      if (purchasePrice == 0) return 'Purchase price cannot be zero';

      final profit = salePrice - purchasePrice;
      final margin = (profit / purchasePrice) * 100;

      if (profit > 0) {
        return 'Profit: ₹${profit.toStringAsFixed(2)} (${margin.toStringAsFixed(1)}% margin)';
      } else if (profit < 0) {
        return 'Loss: ₹${profit.abs().toStringAsFixed(2)} (${margin.abs().toStringAsFixed(1)}% loss)';
      } else {
        return 'No profit or loss';
      }
    } catch (e) {
      return '';
    }
  }

  String _calculateStockStatus() {
    try {
      final stock = int.tryParse(_stockController.text);
      final minStock = int.tryParse(_minStockLevelController.text);

      if (stock == null || minStock == null) return '';

      if (stock == 0) {
        return '⚠️ Product is out of stock';
      } else if (stock < minStock) {
        return '⚠️ Low stock alert: ${stock} left (below minimum of ${minStock})';
      } else {
        return '✅ Good stock level: ${stock} available (above minimum of ${minStock})';
      }
    } catch (e) {
      return '';
    }
  }

  Color _calculateStockStatusColor() {
    try {
      final stock = int.tryParse(_stockController.text);
      final minStock = int.tryParse(_minStockLevelController.text);

      if (stock == null || minStock == null) return primaryBlue;

      if (stock == 0) {
        return errorRed;
      } else if (stock < minStock) {
        return warningOrange;
      } else {
        return successGreen;
      }
    } catch (e) {
      return primaryBlue;
    }
  }
}
