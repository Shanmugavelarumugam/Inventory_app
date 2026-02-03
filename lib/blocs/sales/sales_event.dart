import 'package:equatable/equatable.dart';

abstract class SalesEvent extends Equatable {
  const SalesEvent();

  @override
  List<Object> get props => [];
}

class LoadAllSalesEvent extends SalesEvent {
  const LoadAllSalesEvent();
}

class LoadSalesByMonthEvent extends SalesEvent {
  final int year;
  final int month;

  const LoadSalesByMonthEvent(this.year, this.month);

  @override
  List<Object> get props => [year, month];
}

class CreateSaleEvent extends SalesEvent {
  final Map<String, dynamic> saleData;

  const CreateSaleEvent(this.saleData);

  @override
  List<Object> get props => [saleData];
}

class UpdateSaleEvent extends SalesEvent {
  final int id;
  final Map<String, dynamic> saleData;

  const UpdateSaleEvent(this.id, this.saleData);

  @override
  List<Object> get props => [id, saleData];
}

class DeleteSaleEvent extends SalesEvent {
  final int id;

  const DeleteSaleEvent(this.id);

  @override
  List<Object> get props => [id];
}

class GetSalePdfEvent extends SalesEvent {
  final int id;

  const GetSalePdfEvent(this.id);

  @override
  List<Object> get props => [id];
}
