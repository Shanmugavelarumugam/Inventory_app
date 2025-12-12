import 'package:equatable/equatable.dart';
import 'package:inventory_management/data/models/low_stock_model.dart';

class InventorySummaryModel extends Equatable {
  // Add fields based on your API response
  // For now, using List<LowStockModel> for summary
  final List<LowStockModel> items;

  const InventorySummaryModel({required this.items});

  factory InventorySummaryModel.fromJson(List<dynamic> json) =>
      InventorySummaryModel(
        items: json.map((item) => LowStockModel.fromJson(item)).toList(),
      );

  @override
  List<Object?> get props => [items];
}
