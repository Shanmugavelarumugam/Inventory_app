import 'package:equatable/equatable.dart';
import 'low_stock_entity.dart';

class InventorySummaryEntity extends Equatable {
  final List<LowStockEntity> items;

  const InventorySummaryEntity({required this.items});

  @override
  List<Object?> get props => [items];
}
