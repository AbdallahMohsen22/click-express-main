part of 'support_cubit.dart';

abstract class SupportState {}

class SupportInitial extends SupportState {}

class NetworkFailed extends SupportState {
  final String msg;
  NetworkFailed(this.msg);
}

//get_support
class GetSupportLoading extends SupportState {}

class GetSupportSuccess extends SupportState {
  Support? data;
  GetSupportSuccess(this.data);
}

class GetSupportFailed extends SupportState {
  var error;
  GetSupportFailed(this.error);
}

//get_reports
class GetReportsLoading extends SupportState {}

class GetReportsSuccess extends SupportState {
  ReportsModel? data;
  GetReportsSuccess(this.data);
}

class GetReportsFailed extends SupportState {
  var error;
  GetReportsFailed(this.error);
}

//get_ads
class GetAdsLoading extends SupportState {}

class GetAdsSuccess extends SupportState {
  Ads? data;
  GetAdsSuccess(this.data);
}

class GetAdsFailed extends SupportState {
  var error;
  GetAdsFailed(this.error);
}

//send_seedback
class SendFeedbackLoading extends SupportState {}

class SendFeedbackSuccess extends SupportState {}

class SendFeedbackFailed extends SupportState {
  var error;
  SendFeedbackFailed(this.error);
}
