import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:inventory_management/domain/entities/supplier_entity.dart';
import 'package:inventory_management/domain/usecases/create_supplier_usecase.dart';
import 'package:inventory_management/domain/usecases/delete_supplier_usecase.dart';
import 'package:inventory_management/domain/usecases/get_all_suppliers_usecase.dart';
import 'package:inventory_management/domain/usecases/get_supplier_by_id_usecase.dart';
import 'package:inventory_management/domain/usecases/update_supplier_usecase.dart';

part 'supplier_event.dart';
part 'supplier_state.dart';

class SupplierBloc extends Bloc<SupplierEvent, SupplierState> {
  final GetAllSuppliersUseCase getAllSuppliersUseCase;
  final GetSupplierByIdUseCase getSupplierByIdUseCase;
  final CreateSupplierUseCase createSupplierUseCase;
  final UpdateSupplierUseCase updateSupplierUseCase;
  final DeleteSupplierUseCase deleteSupplierUseCase;

  SupplierBloc({
    required this.getAllSuppliersUseCase,
    required this.getSupplierByIdUseCase,
    required this.createSupplierUseCase,
    required this.updateSupplierUseCase,
    required this.deleteSupplierUseCase,
  }) : super(SupplierInitial()) {
    on<LoadAllSuppliersEvent>(_onLoadAllSuppliersEvent);
    on<LoadSupplierByIdEvent>(_onLoadSupplierByIdEvent);
    on<CreateSupplierEvent>(_onCreateSupplierEvent);
    on<UpdateSupplierEvent>(_onUpdateSupplierEvent);
    on<DeleteSupplierEvent>(_onDeleteSupplierEvent);
    on<ClearSupplierEvent>(_onClearSupplierEvent);
  }

  // 🔵 Load All Suppliers
  Future<void> _onLoadAllSuppliersEvent(
    LoadAllSuppliersEvent event,
    Emitter<SupplierState> emit,
  ) async {
    print("➡️ EVENT: LoadAllSuppliersEvent Triggered");

    emit(SupplierLoading());
    try {
      final suppliers = await getAllSuppliersUseCase();

      print("✅ Loaded ${suppliers.length} suppliers");
      emit(SuppliersLoaded(suppliers: suppliers));
    } catch (e) {
      print("❌ ERROR Loading Suppliers: $e");
      emit(SupplierError(message: e.toString()));
    }
  }

  // 🔵 Load Supplier by ID
  Future<void> _onLoadSupplierByIdEvent(
    LoadSupplierByIdEvent event,
    Emitter<SupplierState> emit,
  ) async {
    print("➡️ EVENT: LoadSupplierByIdEvent ID=${event.id}");

    try {
      final supplier = await getSupplierByIdUseCase(event.id);

      print("✅ Loaded supplier: ${supplier.name}");
      emit(SupplierLoaded(supplier: supplier));
    } catch (e) {
      print("❌ ERROR Loading Supplier by ID: $e");
      emit(SupplierError(message: e.toString()));
    }
  }

  // 🔵 Create Supplier
  Future<void> _onCreateSupplierEvent(
    CreateSupplierEvent event,
    Emitter<SupplierState> emit,
  ) async {
    print("➡️ EVENT: CreateSupplierEvent name=${event.name}");

    emit(SupplierLoading());
    try {
      final supplier = await createSupplierUseCase(
        name: event.name,
        phone: event.phone,
        email: event.email,
        address: event.address,
        gstNumber: event.gstNumber,
      );

      print("✅ Created supplier: ${supplier.name}");
      emit(SupplierOperationSuccess(message: 'Supplier created successfully'));
      emit(SupplierLoaded(supplier: supplier));
    } catch (e) {
      print("❌ ERROR Creating Supplier: $e");
      emit(SupplierError(message: e.toString()));
    }
  }

  // 🔵 Update Supplier
  Future<void> _onUpdateSupplierEvent(
    UpdateSupplierEvent event,
    Emitter<SupplierState> emit,
  ) async {
    print("➡️ EVENT: UpdateSupplierEvent ID=${event.id}");

    emit(SupplierLoading());
    try {
      final supplier = await updateSupplierUseCase(
        id: event.id,
        name: event.name,
        phone: event.phone,
        email: event.email,
        address: event.address,
        gstNumber: event.gstNumber,
      );

      print("🟢 Updated supplier: ${supplier.name}");
      emit(SupplierOperationSuccess(message: 'Supplier updated successfully'));
      emit(SupplierLoaded(supplier: supplier));
    } catch (e) {
      print("❌ ERROR Updating Supplier: $e");
      emit(SupplierError(message: e.toString()));
    }
  }

  // 🔵 Delete Supplier
  Future<void> _onDeleteSupplierEvent(
    DeleteSupplierEvent event,
    Emitter<SupplierState> emit,
  ) async {
    print("➡️ EVENT: DeleteSupplierEvent ID=${event.id}");

    emit(SupplierLoading());
    try {
      await deleteSupplierUseCase(event.id);

      print("🗑️ Deleted supplier ID=${event.id}");
      emit(SupplierOperationSuccess(message: 'Supplier deleted successfully'));

      final suppliers = await getAllSuppliersUseCase();
      print("🔄 Reloaded suppliers: ${suppliers.length}");
      emit(SuppliersLoaded(suppliers: suppliers));
    } catch (e) {
      print("❌ ERROR Deleting Supplier: $e");
      emit(SupplierError(message: e.toString()));
    }
  }

  // 🔵 Clear
  Future<void> _onClearSupplierEvent(
    ClearSupplierEvent event,
    Emitter<SupplierState> emit,
  ) async {
    print("♻️ EVENT: ClearSupplierEvent -> Resetting state");
    emit(SupplierInitial());
  }
}
