// TODO: Implement PurchaseState
part of 'purchase_bloc.dart';

abstract class PurchaseState extends Equatable {
  const PurchaseState();

  @override
  List<Object> get props => [];
}

class PurchaseInitial extends PurchaseState {}

class PurchaseLoading extends PurchaseState {}

class PurchasesLoaded extends PurchaseState {
  final List<PurchaseEntity> purchases;

  const PurchasesLoaded({required this.purchases});

  @override
  List<Object> get props => [purchases];
}

class PurchaseLoaded extends PurchaseState {
  final PurchaseEntity purchase;

  const PurchaseLoaded({required this.purchase});

  @override
  List<Object> get props => [purchase];
}

class PurchaseCreated extends PurchaseState {
  final PurchaseEntity purchase;

  const PurchaseCreated({required this.purchase});

  @override
  List<Object> get props => [purchase];
}

class PurchaseUpdated extends PurchaseState {
  final PurchaseEntity purchase;

  const PurchaseUpdated({required this.purchase});

  @override
  List<Object> get props => [purchase];
}

class PurchaseDeleted extends PurchaseState {
  final int purchaseId;

  const PurchaseDeleted({required this.purchaseId});

  @override
  List<Object> get props => [purchaseId];
}

class PurchasePdfLoaded extends PurchaseState {
  final List<int> pdfBytes;

  const PurchasePdfLoaded({required this.pdfBytes});

  @override
  List<Object> get props => [pdfBytes];
}

class PurchaseError extends PurchaseState {
  final String message;

  const PurchaseError({required this.message});

  @override
  List<Object> get props => [message];
}
