import 'package:flutter_test/flutter_test.dart';
import 'package:inventory_management/data/models/sale_model.dart';
import 'package:inventory_management/data/models/sale_item_model.dart';

void main() {
  group('SaleModel', () {
    test('fromJson creates a valid SaleModel from JSON', () {
      final json = {
        'id': 1,
        'companyId': 100,
        'billNo': 'INV-001',
        'customerId': 5,
        'saleDate': '2023-10-27T10:00:00.000Z',
        'subtotal': '100.00',
        'gstAmount': '10.00',
        'discountAmount': '5.00',
        'totalAmount': '105.00',
        'paymentMode': 'cash',
        'paymentStatus': 'paid',
        'createdAt': '2023-10-27T10:00:00.000Z',
        'updatedAt': '2023-10-27T10:00:00.000Z',
        'SaleItems': [
          {
            'id': 10,
            'saleId': 1,
            'productId': 50,
            'productName': 'Test Product',
            'quantity': 2,
            'unitPrice': 50.0,
            'subtotal': 100.0,
            'gstAmount': 5.0,
            'totalAmount': 105.0,
          },
        ],
      };

      final saleModel = SaleModel.fromJson(json);

      expect(saleModel.id, 1);
      expect(saleModel.billNo, 'INV-001');
      expect(saleModel.items.length, 1);
      expect(saleModel.items.first.productName, 'Test Product');
      expect(saleModel.items.first, isA<SaleItemModel>());
      expect(saleModel.totalAmount, '105.00');
    });

    test('toJson converts SaleModel to JSON correctly', () {
      const saleItem = SaleItemModel(
        id: 10,
        saleId: 1,
        productId: 50,
        productName: 'Test Product',
        quantity: 2,
        unitPrice: 50.0,
        subtotal: 100.0,
        gstAmount: 5.0,
        totalAmount: 105.0,
      );

      final saleModel = SaleModel(
        id: 1,
        companyId: 100,
        billNo: 'INV-001',
        customerId: 5,
        saleDate: '2023-10-27T10:00:00.000Z',
        subtotal: '100.00',
        gstAmount: '10.00',
        discountAmount: '5.00',
        totalAmount: '105.00',
        paymentMode: 'cash',
        paymentStatus: 'paid',
        createdAt: DateTime.parse('2023-10-27T10:00:00.000Z'),
        updatedAt: DateTime.parse('2023-10-27T10:00:00.000Z'),
        items: [saleItem],
      );

      final json = saleModel.toJson();

      expect(json['id'], 1);
      expect(json['SaleItems'], isA<List>());
      expect((json['SaleItems'] as List).length, 1);
      expect((json['SaleItems'] as List).first['productName'], 'Test Product');
    });
  });
}
