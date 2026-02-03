import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_management/blocs/customer/customer_event.dart';
import 'package:inventory_management/blocs/customer/customer_state.dart';
import 'package:inventory_management/domain/usecases/get_all_customers_usecase.dart';
import 'package:inventory_management/domain/usecases/get_customer_by_id_usecase.dart';
import 'package:inventory_management/domain/usecases/create_customer_usecase.dart';
import 'package:inventory_management/domain/usecases/update_customer_usecase.dart';
import 'package:inventory_management/domain/usecases/delete_customer_usecase.dart';

class CustomerBloc extends Bloc<CustomerEvent, CustomerState> {
  final GetAllCustomersUseCase getAllCustomersUseCase;
  final GetCustomerByIdUseCase getCustomerByIdUseCase;
  final CreateCustomerUseCase createCustomerUseCase;
  final UpdateCustomerUseCase updateCustomerUseCase;
  final DeleteCustomerUseCase deleteCustomerUseCase;

  CustomerBloc({
    required this.getAllCustomersUseCase,
    required this.getCustomerByIdUseCase,
    required this.createCustomerUseCase,
    required this.updateCustomerUseCase,
    required this.deleteCustomerUseCase,
  }) : super(CustomerInitial()) {
    on<LoadCustomersEvent>(_onLoadCustomers);
    on<LoadCustomerByIdEvent>(_onLoadCustomerById);
    on<CreateCustomerEvent>(_onCreateCustomer);
    on<UpdateCustomerEvent>(_onUpdateCustomer);
    on<DeleteCustomerEvent>(_onDeleteCustomer);
  }

  Future<void> _onLoadCustomers(
    LoadCustomersEvent event,
    Emitter<CustomerState> emit,
  ) async {
    emit(CustomerLoading());
    try {
      final customers = await getAllCustomersUseCase();
      emit(CustomersLoaded(customers));
    } catch (e) {
      emit(CustomerError(e.toString()));
    }
  }

  Future<void> _onLoadCustomerById(
    LoadCustomerByIdEvent event,
    Emitter<CustomerState> emit,
  ) async {
    emit(CustomerLoading());
    try {
      final customer = await getCustomerByIdUseCase(event.id);
      emit(CustomerLoaded(customer));
    } catch (e) {
      emit(CustomerError(e.toString()));
    }
  }

  Future<void> _onCreateCustomer(
    CreateCustomerEvent event,
    Emitter<CustomerState> emit,
  ) async {
    emit(CustomerLoading());
    try {
      final customer = await createCustomerUseCase(event.data);
      emit(CustomerCreated(customer));
      // Reload customers list
      add(LoadCustomersEvent());
    } catch (e) {
      emit(CustomerError(e.toString()));
    }
  }

  Future<void> _onUpdateCustomer(
    UpdateCustomerEvent event,
    Emitter<CustomerState> emit,
  ) async {
    emit(CustomerLoading());
    try {
      final customer = await updateCustomerUseCase(event.id, event.data);
      emit(CustomerUpdated(customer));
      // Reload customers list
      add(LoadCustomersEvent());
    } catch (e) {
      emit(CustomerError(e.toString()));
    }
  }

  Future<void> _onDeleteCustomer(
    DeleteCustomerEvent event,
    Emitter<CustomerState> emit,
  ) async {
    emit(CustomerLoading());
    try {
      await deleteCustomerUseCase(event.id);
      emit(CustomerDeleted());
      // Reload customers list
      add(LoadCustomersEvent());
    } catch (e) {
      emit(CustomerError(e.toString()));
    }
  }
}
