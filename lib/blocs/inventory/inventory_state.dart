part of 'inventory_bloc.dart';

abstract class InventoryState extends Equatable {
  const InventoryState();

  @override
  List<Object> get props => [];
}

class InventoryInitial extends InventoryState {}

class InventoryLoading extends InventoryState {}

class LowStockLoaded extends InventoryState {
  final List<LowStockEntity> items;

  const LowStockLoaded({required this.items});

  @override
  List<Object> get props => [items];
}

class InventorySummaryLoaded extends InventoryState {
  final InventorySummaryEntity summary;

  const InventorySummaryLoaded({required this.summary});

  @override
  List<Object> get props => [summary];
}

class InventoryError extends InventoryState {
  final String message;

  const InventoryError({required this.message});

  @override
  List<Object> get props => [message];
}
