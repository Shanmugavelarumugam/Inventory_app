import 'package:inventory_management/data/models/user_model.dart';
import 'package:inventory_management/data/models/supplier_model.dart';
import 'package:inventory_management/data/models/customer_model.dart';
import 'package:inventory_management/data/models/product_model.dart';
import 'package:inventory_management/data/models/inventory_summary_model.dart';
import 'package:inventory_management/data/models/low_stock_model.dart';
import 'package:inventory_management/data/models/purchase_model.dart';
import 'package:inventory_management/data/models/purchase_item_model.dart';
import 'package:inventory_management/data/models/sale_model.dart';
import 'package:inventory_management/data/models/sale_item_model.dart';

class MockData {
  static final DateTime now = DateTime.now();
  static final DateTime past = DateTime.now().subtract(
    const Duration(days: 30),
  );

  static final List<UserModel> users = [
    UserModel(
      id: 1,
      name: 'Admin User',
      email: 'admin@example.com',
      role: 'admin',
      companyId: 1,
      createdAt: past,
      updatedAt: now,
    ),
    UserModel(
      id: 2,
      name: 'Sales User',
      email: 'sales@example.com',
      role: 'sales',
      companyId: 1,
      createdAt: past,
      updatedAt: now,
    ),
  ];

  static final List<SupplierModel> suppliers = [
    SupplierModel(
      id: 1,
      companyId: 1,
      name: 'Tech Supplies Inc.',
      phone: '+1 555-0101',
      email: 'contact@techsupplies.com',
      address: '123 Tech Park, Silicon Valley, CA',
      gstNumber: 'GSTIN123456789',
      createdAt: past,
      updatedAt: now,
    ),
    SupplierModel(
      id: 2,
      companyId: 1,
      name: 'Office Depot',
      phone: '+1 555-0102',
      email: 'sales@officedepot.com',
      address: '456 Market St, San Francisco, CA',
      gstNumber: 'GSTIN987654321',
      createdAt: past,
      updatedAt: now,
    ),
    SupplierModel(
      id: 3,
      companyId: 1,
      name: 'Global Imports',
      phone: '+1 555-0103',
      email: 'info@globalimports.com',
      address: '789 Harbor Blvd, Los Angeles, CA',
      gstNumber: 'GSTIN1122334455',
      createdAt: past,
      updatedAt: now,
    ),
  ];

  static final List<CategoryModel> categories = [
    CategoryModel(
      id: 1,
      companyId: 1,
      name: 'Electronics',
      description: 'Gadgets and devices',
      createdAt: past,
      updatedAt: now,
    ),
    CategoryModel(
      id: 2,
      companyId: 1,
      name: 'Furniture',
      description: 'Office and home furniture',
      createdAt: past,
      updatedAt: now,
    ),
    CategoryModel(
      id: 3,
      companyId: 1,
      name: 'Stationery',
      description: 'Office supplies',
      createdAt: past,
      updatedAt: now,
    ),
  ];

  static final List<ProductModel> products = [
    ProductModel(
      id: 1,
      companyId: 1,
      name: 'Laptop Pro X',
      sku: 'LPX-001',
      categoryId: 1,
      purchasePrice: 1200.0,
      salePrice: 1500.0,
      gstPercent: 18.0,
      stock: 50,
      minStockLevel: 10,
      unit: 'pcs',
      isActive: true,
      createdAt: past,
      updatedAt: now,
      category: categories[0],
    ),
    ProductModel(
      id: 2,
      companyId: 1,
      name: 'Ergonomic Chair',
      sku: 'EC-202',
      categoryId: 2,
      purchasePrice: 150.0,
      salePrice: 250.0,
      gstPercent: 12.0,
      stock: 20,
      minStockLevel: 5,
      unit: 'pcs',
      isActive: true,
      createdAt: past,
      updatedAt: now,
      category: categories[1],
    ),
    ProductModel(
      id: 3,
      companyId: 1,
      name: 'Wireless Mouse',
      sku: 'WM-303',
      categoryId: 1,
      purchasePrice: 20.0,
      salePrice: 40.0,
      gstPercent: 18.0,
      stock: 100,
      minStockLevel: 20,
      unit: 'pcs',
      isActive: true,
      createdAt: past,
      updatedAt: now,
      category: categories[0],
    ),
    ProductModel(
      id: 4,
      companyId: 1,
      name: 'Notepad',
      sku: 'NP-404',
      categoryId: 3,
      purchasePrice: 2.0,
      salePrice: 5.0,
      gstPercent: 5.0,
      stock: 5,
      minStockLevel: 50,
      unit: 'pcs',
      isActive: true,
      createdAt: past,
      updatedAt: now,
      category: categories[2],
    ),
  ];

  static final List<LowStockModel> lowStockItems = [
    LowStockModel(
      id: 4,
      name: 'Notepad',
      stock: 5,
      purchasePrice: 2.0,
      salePrice: 5.0,
      stockValue: 10.0,
    ),
  ];

  static final InventorySummaryModel inventorySummary = InventorySummaryModel(
    items: lowStockItems,
  );

  static final List<CustomerModel> customers = [
    CustomerModel(
      id: 1,
      companyId: 1,
      name: 'John Doe',
      phone: '+1 555-1111',
      email: 'john.doe@example.com',
      address: '101 Main St, New York, NY',
      gstNumber: '',
      createdAt: past,
      updatedAt: now,
    ),
    CustomerModel(
      id: 2,
      companyId: 1,
      name: 'Acme Corp',
      phone: '+1 555-2222',
      email: 'purchasing@acmecorp.com',
      address: '202 Corporate Blvd, Chicago, IL',
      gstNumber: 'GSTIN555555555',
      createdAt: past,
      updatedAt: now,
    ),
  ];

  static final List<PurchaseModel> purchases = [
    PurchaseModel(
      id: 1,
      companyId: 1,
      supplierId: 1,
      invoiceNumber: 'INV-2023-001',
      purchaseDate: past,
      subtotal: 60000.0,
      gstAmount: 10800.0,
      discountAmount: 0.0,
      totalAmount: 70800.0,
      createdAt: past,
      updatedAt: past,
      supplier: suppliers[0],
      items: [
        PurchaseItemModel(
          id: 1,
          companyId: 1,
          purchaseId: 1,
          productId: 1,
          quantity: 50,
          purchasePrice: 1200.0,
          gstPercent: 18.0,
          gstAmount: 10800.0,
          lineTotal: 70800.0,
          createdAt: past,
          updatedAt: past,
          product: products[0],
        ),
      ],
    ),
  ];

  static final List<SaleModel> sales = [
    SaleModel(
      id: 1,
      companyId: 1,
      billNo: 'BILL-001',
      customerId: 1,
      saleDate: now.subtract(const Duration(days: 2)).toIso8601String(),
      subtotal: '1500.00',
      gstAmount: '270.00',
      discountAmount: '0.00',
      totalAmount: '1770.00',
      paymentMode: 'Card',
      paymentStatus: 'paid',
      createdAt: now.subtract(const Duration(days: 2)),
      updatedAt: now.subtract(const Duration(days: 2)),
      items: [
        SaleItemModel(
          id: 1,
          saleId: 1,
          productId: 1,
          productName: 'Laptop Pro X',
          quantity: 1,
          unitPrice: 1500.0,
          subtotal: 1500.0,
          gstAmount: 270.0,
          totalAmount: 1770.0,
        ),
      ],
    ),
    SaleModel(
      id: 2,
      companyId: 1,
      billNo: 'BILL-002',
      customerId: 2,
      saleDate: now.subtract(const Duration(days: 1)).toIso8601String(),
      subtotal: '25000.00',
      gstAmount: '4500.00',
      discountAmount: '500.00',
      totalAmount: '29000.00',
      paymentMode: 'Bank Transfer',
      paymentStatus: 'pending',
      createdAt: now.subtract(const Duration(days: 1)),
      updatedAt: now.subtract(const Duration(days: 1)),
      items: [
        SaleItemModel(
          id: 2,
          saleId: 2,
          productId: 1,
          productName: 'Laptop Pro X',
          quantity: 10,
          unitPrice: 1500.0,
          subtotal: 15000.0,
          gstAmount: 2700.0,
          totalAmount: 17700.0,
        ),
        SaleItemModel(
          id: 3,
          saleId: 2,
          productId: 2,
          productName: 'Ergonomic Chair',
          quantity: 40,
          unitPrice: 250.0,
          subtotal: 10000.0,
          gstAmount: 1200.0,
          totalAmount: 11200.0,
        ),
      ],
    ),
  ];
}
