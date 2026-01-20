part of 'delivery_requests_cubit.dart';

abstract class DeliveryRequestsState {}

class DeliveryRequestsInitial extends DeliveryRequestsState {}

class NetworkFailed extends DeliveryRequestsState {
  final String msg;
  NetworkFailed(this.msg);
}

//get_requests
class GetDeliveryRequestsLoading extends DeliveryRequestsState {}

class GetDeliveryRequestsSuccess extends DeliveryRequestsState {
  DeliveryRequestsModel? data;
  GetDeliveryRequestsSuccess(this.data);
}

class GetDeliveryRequestsFailed extends DeliveryRequestsState {
  var error;
  GetDeliveryRequestsFailed(this.error);
}

//ignore_order
class IgnoreOrderLoading extends DeliveryRequestsState {}

class IgnoreOrderSuccess extends DeliveryRequestsState {}

class IgnoreOrderFailed extends DeliveryRequestsState {
  var error;
  IgnoreOrderFailed(this.error);
}

//get_notification
class AcceptOrderLoading extends DeliveryRequestsState {}

class AcceptOrderSuccess extends DeliveryRequestsState {}

class AcceptOrderFailed extends DeliveryRequestsState {
  var error;
  AcceptOrderFailed(this.error);
}
