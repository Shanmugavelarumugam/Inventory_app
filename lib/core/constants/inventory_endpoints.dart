class InventoryEndpoints {
  static const String baseUrl = 'http://192.168.1.6:4000';

  // Inventory endpoints
  static const String lowStock = '/api/inventory/low-stock';
  static const String summary = '/api/inventory/summary';

  // Product endpoints
  static const String createProduct = '/api/products/create';
  static String getProductById(int id) => '/api/products/get/$id';
  static const String getAllProducts = '/api/products/all';
  static String updateProduct(int id) => '/api/products/update/$id';
  static String deleteProduct(int id) => '/api/products/delete/$id';

  // Category endpoints
  static const String createCategory = '/api/categories/add';
  static const String getAllCategories = '/api/categories/all';
  static String getCategoryById(int id) => '/api/categories/get/$id';
  static String updateCategory(int id) => '/api/categories/update/$id';
  static String deleteCategory(int id) => '/api/categories/delete/$id';

  // Customer endpoints
  static const String createCustomer = '/api/customers/add';
  static const String getAllCustomers = '/api/customers/all';
  static String getCustomerById(int id) => '/api/customers/get/$id';
  static String updateCustomer(int id) => '/api/customers/update/$id';
  static String deleteCustomer(int id) => '/api/customers/delete/$id';

  // Purchase endpoints
  static const String createPurchase = '/api/purchases/create';
  static const String getAllPurchases = '/api/purchases/all';
  static String getPurchaseById(int id) => '/api/purchases/get/$id';
  static String updatePurchase(int id) => '/api/purchases/update/$id';
  static String deletePurchase(int id) => '/api/purchases/delete/$id';
  static String purchasePdf(int id) => '/api/purchases/invoice/pdf/$id';
  static String purchasesBySupplier(int supplierId) =>
      '/api/purchases/supplier/$supplierId';
  static const String purchasesByDateRange = '/api/purchases/date-range/search';
  static String purchasesByMonth(int year, int month) =>
      '/api/purchases/month/$year/$month';
  static String purchasesByYear(int year) => '/api/purchases/year/$year';
  static String purchaseSummary = '/api/purchases/summary/overall';
  static String purchaseHistoryByProduct(int productId) =>
      '/api/purchases/product/$productId';
  static String purchaseHistoryByProductSupplier(int productId) =>
      '/api/purchases/product/$productId/supplier-history';

  // Sale endpoints
  static const String createSale = '/api/sales/create';
  static const String getAllSales = '/api/sales/all';
  static String getSaleById(int id) => '/api/sales/get/$id';
  static String updateSale(int id) => '/api/sales/update/$id';
  static String deleteSale(int id) => '/api/sales/delete/$id';
  static String salePdf(int id) => '/api/sales/invoice/pdf/$id';
  static String salesByCustomer(int customerId) =>
      '/api/sales/customer/$customerId';
  static const String salesByDateRange = '/api/sales/date-range/search';
  static String salesByMonth(int year, int month) =>
      '/api/sales/month/$year/$month';
  static String salesByYear(int year) => '/api/sales/year/$year';
  static String salesByProduct(int productId) =>
      '/api/sales/product/$productId';

  static String getSaleInvoicePdf(int id) => '/api/sales/invoice/pdf/$id';
}
