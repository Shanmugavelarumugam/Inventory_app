part of 'inventory_bloc.dart';

abstract class InventoryEvent extends Equatable {
  const InventoryEvent();

  @override
  List<Object> get props => [];
}

class LoadLowStockEvent extends InventoryEvent {}

class LoadInventorySummaryEvent extends InventoryEvent {}
