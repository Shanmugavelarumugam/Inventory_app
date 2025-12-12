import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_management/blocs/supplier/supplier_bloc.dart';
import 'package:inventory_management/domain/entities/supplier_entity.dart';
import 'package:inventory_management/presentation/screens/suppliers_screen.dart';

class EditSupplierScreen extends StatefulWidget {
  final int supplierId;

  const EditSupplierScreen({super.key, required this.supplierId});

  @override
  State<EditSupplierScreen> createState() => _EditSupplierScreenState();
}

class _EditSupplierScreenState extends State<EditSupplierScreen> {
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color successColor = const Color(0xFF10B981);
  final Color errorColor = const Color(0xFFEF4444);
  final Color warningColor = const Color(0xFFF59E0B);
  final Color deleteColor = const Color(0xFFDC2626);

  // Form controllers
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _addressController;
  late TextEditingController _gstNumberController;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isSubmitting = false;
  bool _isDeleting = false;
  bool _autoValidate = false;
  bool _hasChanges = false;

  SupplierEntity? _supplier;

  @override
  void initState() {
    super.initState();

    // Initialize controllers
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _addressController = TextEditingController();
    _gstNumberController = TextEditingController();

    // Load supplier data
    _loadSupplierData();
  }

  void _loadSupplierData() {
    // Load supplier from bloc state
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final supplierBloc = context.read<SupplierBloc>();
      final state = supplierBloc.state;

      if (state is SuppliersLoaded) {
        final supplier = state.suppliers.firstWhere(
          (s) => s.id == widget.supplierId,
          orElse: () {
            // If not found in SuppliersLoaded, trigger LoadSupplierByIdEvent
            supplierBloc.add(LoadSupplierByIdEvent(id: widget.supplierId));
            return SupplierEntity(
              id: 0,
              companyId: 0,
              name: '',
              phone: '',
              email: '',
              address: '',
              gstNumber: '',
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            );
          },
        );

        if (supplier.id != 0) {
          _setSupplierData(supplier);
        }
      } else {
        // Trigger load event
        context.read<SupplierBloc>().add(
          LoadSupplierByIdEvent(id: widget.supplierId),
        );
      }
    });
  }

  void _setSupplierData(SupplierEntity supplier) {
    setState(() {
      _supplier = supplier;
      _nameController.text = supplier.name;
      _phoneController.text = supplier.phone;
      _emailController.text = supplier.email;
      _addressController.text = supplier.address;
      _gstNumberController.text = supplier.gstNumber;

      // Set up change listeners
      _nameController.addListener(_checkForChanges);
      _phoneController.addListener(_checkForChanges);
      _emailController.addListener(_checkForChanges);
      _addressController.addListener(_checkForChanges);
      _gstNumberController.addListener(_checkForChanges);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _gstNumberController.dispose();
    super.dispose();
  }

  // Form validation
  String? _validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    final phoneRegex = RegExp(r'^[\d\s\-\+\(\)]{10,}$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  String? _validateGST(String? value) {
    if (value == null || value.isEmpty) {
      return null; // GST is optional
    }
    if (value.length != 15) {
      return 'GST number must be 15 characters';
    }
    return null;
  }

  void _checkForChanges() {
    if (_supplier == null) return;

    final hasChanges =
        _nameController.text != _supplier!.name ||
        _phoneController.text != _supplier!.phone ||
        _emailController.text != _supplier!.email ||
        _addressController.text != _supplier!.address ||
        _gstNumberController.text != _supplier!.gstNumber;

    if (_hasChanges != hasChanges) {
      setState(() {
        _hasChanges = hasChanges;
      });
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      setState(() {
        _autoValidate = true;
      });
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    // Dispatch update supplier event
    context.read<SupplierBloc>().add(
      UpdateSupplierEvent(
        id: widget.supplierId,
        name: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        email: _emailController.text.trim(),
        address: _addressController.text.trim(),
        gstNumber: _gstNumberController.text.trim(),
      ),
    );
  }

  Future<void> _showDeleteConfirmation() async {
    if (_supplier == null) return;

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: deleteColor),
            const SizedBox(width: 12),
            Text(
              'Delete Supplier',
              style: TextStyle(color: deleteColor, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Are you sure you want to delete ${_supplier!.name}?',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'This action cannot be undone. All associated data will be permanently removed.',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await _deleteSupplier();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: deleteColor,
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

  Future<void> _deleteSupplier() async {
    setState(() {
      _isDeleting = true;
    });

    // Dispatch delete supplier event
    context.read<SupplierBloc>().add(
      DeleteSupplierEvent(id: widget.supplierId),
    );
  }

  Widget _buildFormField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool required = true,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              if (required)
                Text(
                  ' *',
                  style: TextStyle(
                    color: errorColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            validator: validator,
            keyboardType: keyboardType,
            maxLines: maxLines,
            autovalidateMode: _autoValidate
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            decoration: InputDecoration(
              prefixIcon: Container(
                margin: const EdgeInsets.all(12),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: primaryBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: primaryBlue, size: 20),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: primaryBlue, width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: errorColor, width: 1.5),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              errorStyle: TextStyle(color: errorColor, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    return BlocListener<SupplierBloc, SupplierState>(
      listener: (context, state) {
        if (state is SupplierLoaded && state.supplier.id == widget.supplierId) {
          _setSupplierData(state.supplier);
        }

        if (state is SupplierOperationSuccess) {
          setState(() {
            _isSubmitting = false;
            _isDeleting = false;
            _hasChanges = false;
          });

          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: successColor,
            ),
          );

          // Navigate back after successful operation
          if (state.message.toLowerCase().contains('delete')) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const SuppliersScreen()),
            );
          } else if (state.message.toLowerCase().contains('update')) {
            // Navigate back to previous screen after update
            Navigator.pop(context);
          }
        }

        if (state is SupplierError) {
          setState(() {
            _isSubmitting = false;
            _isDeleting = false;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: errorColor),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        body: SafeArea(
          child: Column(
            children: [
              // Custom App Bar
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 16 : 20,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Back Button
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.grey[100]!,
                          width: 1.5,
                        ),
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 18,
                          color: Colors.grey[700],
                        ),
                        onPressed: () {
                          if (_hasChanges) {
                            _showUnsavedChangesDialog();
                          } else {
                            Navigator.pop(context);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Title
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Edit Supplier',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 20 : 24,
                              fontWeight: FontWeight.w800,
                              color: Colors.grey[900],
                            ),
                          ),
                          Text(
                            _supplier?.name ?? 'Loading...',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 12 : 13,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),

                    // Save Button
                    if (_hasChanges && !_isSubmitting)
                      Container(
                        margin: const EdgeInsets.only(right: 12),
                        child: ElevatedButton(
                          onPressed: _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: successColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            elevation: 0,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.save_rounded,
                                size: 18,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Save',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    // Delete Button
                  ],
                ),
              ),

              // Form
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 16 : 20,
                    vertical: 20,
                  ),
                  child: _supplier == null
                      ? const Center(child: CircularProgressIndicator())
                      : Form(
                          key: _formKey,
                          autovalidateMode: _autoValidate
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Supplier Information Card
                              Container(
                                margin: const EdgeInsets.only(bottom: 24),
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 40,
                                          height: 40,
                                          decoration: BoxDecoration(
                                            color: primaryBlue.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.info_outline_rounded,
                                            color: primaryBlue,
                                            size: 22,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Text(
                                          'Supplier Information',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.grey[900],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 20),
                                    _buildFormField(
                                      label: 'Supplier Name',
                                      icon: Icons.business_rounded,
                                      controller: _nameController,
                                      validator: (value) => _validateRequired(
                                        value,
                                        'Supplier name',
                                      ),
                                    ),
                                    _buildFormField(
                                      label: 'Phone Number',
                                      icon: Icons.phone_rounded,
                                      controller: _phoneController,
                                      validator: _validatePhone,
                                      keyboardType: TextInputType.phone,
                                    ),
                                    _buildFormField(
                                      label: 'Email Address',
                                      icon: Icons.email_rounded,
                                      controller: _emailController,
                                      validator: _validateEmail,
                                      keyboardType: TextInputType.emailAddress,
                                    ),
                                    _buildFormField(
                                      label: 'Address',
                                      icon: Icons.location_on_rounded,
                                      controller: _addressController,
                                      validator: (value) =>
                                          _validateRequired(value, 'Address'),
                                      maxLines: 3,
                                    ),
                                    _buildFormField(
                                      label: 'GST Number (Optional)',
                                      icon: Icons.numbers_rounded,
                                      controller: _gstNumberController,
                                      validator: _validateGST,
                                      required: false,
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                margin: const EdgeInsets.only(bottom: 40),
                                child: Column(
                                  children: [
                                    if (_isSubmitting)
                                      Container(
                                        width: double.infinity,
                                        height: 56,
                                        decoration: BoxDecoration(
                                          color: primaryBlue.withOpacity(0.8),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: const Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            SizedBox(
                                              width: 20,
                                              height: 20,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: Colors.white,
                                              ),
                                            ),
                                            SizedBox(width: 12),
                                            Text(
                                              'Saving Changes...',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    else if (_hasChanges)
                                      Row(
                                        children: [
                                          Expanded(
                                            child: OutlinedButton(
                                              onPressed: _resetToOriginal,
                                              style: OutlinedButton.styleFrom(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                ),
                                                side: BorderSide(
                                                  color: Colors.grey[300]!,
                                                ),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 18,
                                                    ),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Icon(
                                                    Icons.restart_alt_rounded,
                                                    color: Colors.grey[600],
                                                    size: 22,
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(
                                                    'Reset',
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.grey[600],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Expanded(
                                            child: ElevatedButton(
                                              onPressed: _submitForm,
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: primaryBlue,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                ),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 18,
                                                    ),
                                                elevation: 0,
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Icon(
                                                    Icons.save_rounded,
                                                    color: Colors.white,
                                                    size: 22,
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(
                                                    'Save Changes',
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    else
                                      OutlinedButton(
                                        onPressed: () => Navigator.pop(context),
                                        style: OutlinedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                          ),
                                          side: BorderSide(
                                            color: Colors.grey[300]!,
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 32,
                                            vertical: 18,
                                          ),
                                          minimumSize: const Size(
                                            double.infinity,
                                            56,
                                          ),
                                        ),
                                        child: Text(
                                          'Back to Suppliers',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _resetToOriginal() {
    if (_supplier == null) return;

    setState(() {
      _nameController.text = _supplier!.name;
      _phoneController.text = _supplier!.phone;
      _emailController.text = _supplier!.email;
      _addressController.text = _supplier!.address;
      _gstNumberController.text = _supplier!.gstNumber;
      _hasChanges = false;
    });
  }

  Future<void> _showUnsavedChangesDialog() async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Unsaved Changes'),
        content: const Text(
          'You have unsaved changes. Do you want to save them before leaving?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Discard'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await _submitForm();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
