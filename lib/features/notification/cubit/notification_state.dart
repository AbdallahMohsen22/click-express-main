part of 'notification_cubit.dart';

abstract class NotificationState {}

class NotificationInitial extends NotificationState {}

class NetworkFailed extends NotificationState {
  final String msg;
  NetworkFailed(this.msg);
}

//get_notification
class GetNotificationLoading extends NotificationState {}

class GetNotificationSuccess extends NotificationState {
  prefix.NotificationModel? data;
  GetNotificationSuccess(this.data);
}

class GetNotificationFailed extends NotificationState {
  var error;
  GetNotificationFailed(this.error);
}

//read_notification
class ReadNotificationLoading extends NotificationState {}

class ReadNotificationSuccess extends NotificationState {}

class ReadNotificationFailed extends NotificationState {
  var error;
  ReadNotificationFailed(this.error);
}

//delete_notification
class DeleteNotificationLoading extends NotificationState {}

class DeleteNotificationSuccess extends NotificationState {}

class DeleteNotificationFailed extends NotificationState {
  var error;
  DeleteNotificationFailed(this.error);
}
