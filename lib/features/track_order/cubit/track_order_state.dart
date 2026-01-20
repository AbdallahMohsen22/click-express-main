part of 'track_order_cubit.dart';

abstract class TrackOrderState {}

class TrackOrderInitial extends TrackOrderState {}

class NetworkFailed extends TrackOrderState {
  final String msg;
  NetworkFailed(this.msg);
}

//confirm_pickup
class ConfirmPickupLoading extends TrackOrderState {}

class ConfirmPickupSuccess extends TrackOrderState {}

class ConfirmPickupFailed extends TrackOrderState {
  var error;
  ConfirmPickupFailed(this.error);
}
