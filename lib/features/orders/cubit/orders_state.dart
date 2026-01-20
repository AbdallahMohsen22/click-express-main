part of 'orders_cubit.dart';

abstract class OrdersState {}

class OrdersInitial extends OrdersState {}

class NetworkFailed extends OrdersState {
  final String msg;
  NetworkFailed(this.msg);
}
class OrdersRealtimeEvent extends OrdersState{
  final String channel;
  final String event;
  final dynamic data;

  OrdersRealtimeEvent(this.channel, this.event, this.data);
}

//get_order
class ChangeOrderStatus extends OrdersState {
  String? status;
  String? event;
  TrackingModel? model;
  var data;
  ChangeOrderStatus( {this.event,this.status,this.model,this.data});
}

class GetOrdersLoading extends OrdersState {}

class GetOrdersSuccess extends OrdersState {
  OrdersModel? data;
  GetOrdersSuccess(this.data);
}

class GetOrdersFailed extends OrdersState {
  var error;
  GetOrdersFailed(this.error);
}

//get_order_details
class GetOrdersDetailsLoading extends OrdersState {}

class GetOrdersDetailsSuccess extends OrdersState {
  OrderDetails? data;
  GetOrdersDetailsSuccess(this.data);
}

class GetOrdersDetailsFailed extends OrdersState {
  var error;
  GetOrdersDetailsFailed(this.error);
}

//get_order_history
class GetOrdersHistoryLoading extends OrdersState {}

class GetOrdersHistorySuccess extends OrdersState {
  OrdersHistory? data;
  GetOrdersHistorySuccess(this.data);
}

class GetOrdersHistoryFailed extends OrdersState {
  var error;
  GetOrdersHistoryFailed(this.error);
}

//Settlement_request
class SettlementRequestLoading extends OrdersState {}

class SettlementRequestSuccess extends OrdersState {}

class SettlementRequestFailed extends OrdersState {
  var error;
  SettlementRequestFailed(this.error);
}

//delete_order
class DeleteOrderLoading extends OrdersState {}

class DeleteOrderSuccess extends OrdersState {}

class DeleteOrderFailed extends OrdersState {
  var error;
  DeleteOrderFailed(this.error);
}

//complain_order
class ComplainOrderLoading extends OrdersState {}

class ComplainOrderSuccess extends OrdersState {}

class ComplainOrderFailed extends OrdersState {
  var error;
  ComplainOrderFailed(this.error);
}

//complain_order_delivered
class ComplainOrderDeliveredLoading extends OrdersState {}

class ComplainOrderDeliveredSuccess extends OrdersState {}

class ComplainOrderDeliveredFailed extends OrdersState {
  var error;
  ComplainOrderDeliveredFailed(this.error);
}

//rate
class RateLoading extends OrdersState {}

class RateSuccess extends OrdersState {}

class RateFailed extends OrdersState {
  var error;
  RateFailed(this.error);
}

//delete_order
class CancelOrderLoading extends OrdersState {}

class CancelOrderSuccess extends OrdersState {}

class CancelOrderFailed extends OrdersState {
  var error;
  CancelOrderFailed(this.error);
}

//reassign_driver
class ReassignDriverLoading extends OrdersState {}

class ReassignDriverSuccess extends OrdersState {}

class ReassignDriverFailed extends OrdersState {
  var error;
  ReassignDriverFailed(this.error);
}

//complete_driver
class CompleteDriverLoading extends OrdersState {}

class CompleteDriverSuccess extends OrdersState {}

class CompleteDriverFailed extends OrdersState {
  var error;
  CompleteDriverFailed(this.error);
}

//update_location_driver
class UpdateLocationDriverLoading extends OrdersState {}

class UpdateLocationDriverSuccess extends OrdersState {}

class UpdateLocationDriverFailed extends OrdersState {
  var error;
  UpdateLocationDriverFailed(this.error);
}

//increase_fee
class IncreaseFeeLoading extends OrdersState {}

class IncreaseFeeSuccess extends OrdersState {}

class IncreaseFeeFailed extends OrdersState {
  var error;
  IncreaseFeeFailed(this.error);
}

//get_order
class GetDeliveryPricingLoading extends OrdersState {}

class GetDeliveryPricingSuccess extends OrdersState {
  DeliveryPricing? data;
  GetDeliveryPricingSuccess(this.data);
}

class GetDeliveryPricingFailed extends OrdersState {
  var error;
  GetDeliveryPricingFailed(this.error);
}

//check_active_order
class CheckActiveOrderLoading extends OrdersState {}

class CheckActiveOrderSuccess extends OrdersState {}

class CheckActiveOrderFailed extends OrdersState {
  var error;
  CheckActiveOrderFailed(this.error);
}

//add_order
class AddOrderLoading extends OrdersState {}

class AddOrderSuccess extends OrdersState {}

class AddOrderFailed extends OrdersState {
  var error;
  AddOrderFailed(this.error);
}

//add_edit
class EditOrderLoading extends OrdersState {}

class EditOrderSuccess extends OrdersState {}

class EditOrderFailed extends OrdersState {
  var error;
  EditOrderFailed(this.error);
}
