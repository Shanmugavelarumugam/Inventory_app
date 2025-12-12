import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:inventory_management/domain/entities/purchase_entity.dart';
import '../../../domain/usecases/get_all_purchases_usecase.dart';
import '../../../domain/usecases/create_purchase_usecase.dart';
import '../../../domain/usecases/get_purchase_by_id_usecase.dart';
import '../../../domain/usecases/update_purchase_usecase.dart';
import '../../../domain/usecases/delete_purchase_usecase.dart';
import '../../../domain/usecases/get_purchase_pdf_usecase.dart';

part 'purchase_event.dart';
part 'purchase_state.dart';

class PurchaseBloc extends Bloc<PurchaseEvent, PurchaseState> {
  final GetAllPurchasesUseCase getAllPurchasesUseCase;
  final CreatePurchaseUseCase createPurchaseUseCase;
  final GetPurchaseByIdUseCase getPurchaseByIdUseCase;
  final UpdatePurchaseUseCase updatePurchaseUseCase;
  final DeletePurchaseUseCase deletePurchaseUseCase;
  final GetPurchasePdfUseCase getPurchasePdfUseCase;

  PurchaseBloc({
    required this.getAllPurchasesUseCase,
    required this.createPurchaseUseCase,
    required this.getPurchaseByIdUseCase,
    required this.updatePurchaseUseCase,
    required this.deletePurchaseUseCase,
    required this.getPurchasePdfUseCase,
  }) : super(PurchaseInitial()) {
    on<LoadAllPurchasesEvent>(_onLoadAllPurchases);
    on<CreatePurchaseEvent>(_onCreatePurchase);
    on<GetPurchaseByIdEvent>(_onGetPurchaseById);
    on<UpdatePurchaseEvent>(_onUpdatePurchase);
    on<DeletePurchaseEvent>(_onDeletePurchase);
    on<GetPurchasePdfEvent>(_onGetPurchasePdf);
  }

  Future<void> _onLoadAllPurchases(
    LoadAllPurchasesEvent event,
    Emitter<PurchaseState> emit,
  ) async {
    emit(PurchaseLoading());
    try {
      final purchases = await getAllPurchasesUseCase();
      emit(PurchasesLoaded(purchases: purchases));
    } catch (e) {
      emit(PurchaseError(message: e.toString()));
    }
  }

  Future<void> _onCreatePurchase(
    CreatePurchaseEvent event,
    Emitter<PurchaseState> emit,
  ) async {
    emit(PurchaseLoading());
    try {
      final purchase = await createPurchaseUseCase(event.data);
      emit(PurchaseCreated(purchase: purchase));
    } catch (e) {
      emit(PurchaseError(message: e.toString()));
    }
  }

  Future<void> _onGetPurchaseById(
    GetPurchaseByIdEvent event,
    Emitter<PurchaseState> emit,
  ) async {
    emit(PurchaseLoading());
    try {
      final purchase = await getPurchaseByIdUseCase(event.id);
      emit(PurchaseLoaded(purchase: purchase));
    } catch (e) {
      emit(PurchaseError(message: e.toString()));
    }
  }

  Future<void> _onUpdatePurchase(
    UpdatePurchaseEvent event,
    Emitter<PurchaseState> emit,
  ) async {
    emit(PurchaseLoading());
    try {
      final purchase = await updatePurchaseUseCase(event.id, event.data);
      emit(PurchaseUpdated(purchase: purchase));
    } catch (e) {
      emit(PurchaseError(message: e.toString()));
    }
  }

  Future<void> _onDeletePurchase(
    DeletePurchaseEvent event,
    Emitter<PurchaseState> emit,
  ) async {
    emit(PurchaseLoading());
    try {
      await deletePurchaseUseCase(event.id);
      emit(PurchaseDeleted(purchaseId: event.id));
    } catch (e) {
      emit(PurchaseError(message: e.toString()));
    }
  }

  Future<void> _onGetPurchasePdf(
    GetPurchasePdfEvent event,
    Emitter<PurchaseState> emit,
  ) async {
    emit(PurchaseLoading());
    try {
      final pdfBytes = await getPurchasePdfUseCase(event.id);
      emit(PurchasePdfLoaded(pdfBytes: pdfBytes));
    } catch (e) {
      emit(PurchaseError(message: e.toString()));
    }
  }
}
