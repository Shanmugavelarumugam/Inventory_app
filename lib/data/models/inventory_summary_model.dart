import 'package:inventory_management/domain/entities/inventory_summary_entity.dart';
import 'package:inventory_management/data/models/low_stock_model.dart';

class InventorySummaryModel extends InventorySummaryEntity {
  const InventorySummaryModel({required super.items});

  factory InventorySummaryModel.fromJson(List<dynamic> json) =>
      InventorySummaryModel(
        items: json.map((item) => LowStockModel.fromJson(item)).toList(),
      );
}
