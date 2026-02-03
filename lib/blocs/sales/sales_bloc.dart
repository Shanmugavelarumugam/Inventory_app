import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_management/blocs/sales/sales_event.dart';
import 'package:inventory_management/blocs/sales/sales_state.dart';
import 'package:inventory_management/domain/usecases/get_all_sales_usecase.dart';
import 'package:inventory_management/domain/usecases/get_sale_pdf_usecase.dart';
import 'package:inventory_management/domain/repositories/sale_repository.dart';

class SalesBloc extends Bloc<SalesEvent, SalesState> {
  final GetAllSalesUseCase getAllSalesUseCase;
  final SaleRepository saleRepository;
  final GetSalePdfUseCase getSalePdfUseCase;

  SalesBloc({
    required this.getAllSalesUseCase,
    required this.saleRepository,
    required this.getSalePdfUseCase,
  }) : super(SalesInitial()) {
    on<LoadAllSalesEvent>(_onLoadAllSales);
    on<LoadSalesByMonthEvent>(_onLoadSalesByMonth);
    on<CreateSaleEvent>(_onCreateSale);
    on<UpdateSaleEvent>(_onUpdateSale);
    on<DeleteSaleEvent>(_onDeleteSale);
    on<GetSalePdfEvent>(_onGetSalePdf);
  }

  Future<void> _onGetSalePdf(
    GetSalePdfEvent event,
    Emitter<SalesState> emit,
  ) async {
    try {
      emit(SalesLoading());
      final pdfData = await getSalePdfUseCase(event.id);
      emit(SalePdfLoaded(pdfData));
      // Re-emit loaded state with current sales if possible, or just stay in PdfLoaded
      // Ideally we'd want to go back to SalesLoaded, but PdfLoaded is transient.
      // For now, let listeners handle it.
      add(LoadAllSalesEvent());
    } catch (e) {
      emit(SalesError(e.toString()));
    }
  }

  Future<void> _onLoadAllSales(
    LoadAllSalesEvent event,
    Emitter<SalesState> emit,
  ) async {
    try {
      emit(SalesLoading());
      final sales = await getAllSalesUseCase();
      emit(SalesLoaded(sales));
    } catch (e) {
      emit(SalesError(e.toString()));
    }
  }

  Future<void> _onLoadSalesByMonth(
    LoadSalesByMonthEvent event,
    Emitter<SalesState> emit,
  ) async {
    try {
      emit(SalesLoading());
      final sales = await saleRepository.getSalesByMonth(
        event.year,
        event.month,
      );
      emit(SalesLoaded(sales));
    } catch (e) {
      emit(SalesError(e.toString()));
    }
  }

  Future<void> _onCreateSale(
    CreateSaleEvent event,
    Emitter<SalesState> emit,
  ) async {
    try {
      emit(SalesLoading());
      final sale = await saleRepository.createSale(event.saleData);
      emit(SaleCreated(sale));
      // Reload all sales
      add(LoadAllSalesEvent());
    } catch (e) {
      emit(SalesError(e.toString()));
    }
  }

  Future<void> _onUpdateSale(
    UpdateSaleEvent event,
    Emitter<SalesState> emit,
  ) async {
    try {
      emit(SalesLoading());
      final sale = await saleRepository.updateSale(event.id, event.saleData);
      emit(SaleUpdated(sale));
      // Reload all sales
      add(LoadAllSalesEvent());
    } catch (e) {
      emit(SalesError(e.toString()));
    }
  }

  Future<void> _onDeleteSale(
    DeleteSaleEvent event,
    Emitter<SalesState> emit,
  ) async {
    try {
      emit(SalesLoading());
      await saleRepository.deleteSale(event.id);
      emit(SaleDeleted());
      // Reload all sales
      add(LoadAllSalesEvent());
    } catch (e) {
      emit(SalesError(e.toString()));
    }
  }
}
