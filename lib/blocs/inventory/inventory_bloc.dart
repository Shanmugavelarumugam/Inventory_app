import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:inventory_management/domain/entities/inventory_summary_entity.dart';
import 'package:inventory_management/domain/entities/low_stock_entity.dart';
import '../../../domain/usecases/get_low_stock_usecase.dart';
import '../../../domain/usecases/get_inventory_summary_usecase.dart';

part 'inventory_event.dart';
part 'inventory_state.dart';

class InventoryBloc extends Bloc<InventoryEvent, InventoryState> {
  final GetLowStockUseCase getLowStockUseCase;
  final GetInventorySummaryUseCase getInventorySummaryUseCase;

  InventoryBloc({
    required this.getLowStockUseCase,
    required this.getInventorySummaryUseCase,
  }) : super(InventoryInitial()) {
    on<LoadLowStockEvent>(_onLoadLowStock);
    on<LoadInventorySummaryEvent>(_onLoadInventorySummary);
  }

  Future<void> _onLoadLowStock(
    LoadLowStockEvent event,
    Emitter<InventoryState> emit,
  ) async {
    emit(InventoryLoading());
    try {
      final items = await getLowStockUseCase();
      emit(LowStockLoaded(items: items));
    } catch (e) {
      emit(InventoryError(message: e.toString()));
    }
  }

  Future<void> _onLoadInventorySummary(
    LoadInventorySummaryEvent event,
    Emitter<InventoryState> emit,
  ) async {
    emit(InventoryLoading());
    try {
      final summary = await getInventorySummaryUseCase();
      emit(InventorySummaryLoaded(summary: summary));
    } catch (e) {
      emit(InventoryError(message: e.toString()));
    }
  }
}
