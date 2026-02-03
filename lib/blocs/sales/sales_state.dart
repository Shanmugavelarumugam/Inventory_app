import 'package:inventory_management/domain/entities/sale_entity.dart';

abstract class SalesState {}

class SalesInitial extends SalesState {}

class SalesLoading extends SalesState {}

class SalesLoaded extends SalesState {
  final List<SaleEntity> sales;

  SalesLoaded(this.sales);
}

class SaleCreated extends SalesState {
  final SaleEntity sale;

  SaleCreated(this.sale);
}

class SaleUpdated extends SalesState {
  final SaleEntity sale;

  SaleUpdated(this.sale);
}

class SaleDeleted extends SalesState {}

class SalePdfLoaded extends SalesState {
  final List<int> pdfData;

  SalePdfLoaded(this.pdfData);
}

class SalesError extends SalesState {
  final String message;

  SalesError(this.message);
}
