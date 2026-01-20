part of 'auth_cubit.dart';

abstract class AuthState {}

class LoginInitial extends AuthState {}

class ChangePasswordVisibilityState extends AuthState {}

class ChangeConfirmPasswordVisibilityState extends AuthState {}

class OldPasswordVisibilityState extends AuthState {}

class NetworkFailed extends AuthState {
  final String msg;
  NetworkFailed(this.msg);
}

//sign_in
class SignInLoading extends AuthState {}

class SignInSuccess extends AuthState {
  var register;
  SignInSuccess({this.register});
}

class SignInFailed extends AuthState {
  String? error;
  SignInFailed({this.error});
}

//sign_out
class SignOutLoading extends AuthState {}

class SignOutSuccess extends AuthState {}

class SignOutFailed extends AuthState {
  String? error;
  SignOutFailed({this.error});
}

//sign_up
class SignUpLoading extends AuthState {}

class SignUpSuccess extends AuthState {}

class SignUpFailed extends AuthState {
  String? error;
  SignUpFailed({this.error});
}

//confirm_code
class ConfirmCodeLoading extends AuthState {}

class ConfirmCodeSuccess extends AuthState {}

class ConfirmCodeFailed extends AuthState {
  String? error;
  ConfirmCodeFailed({this.error});
}

//forget
class ForgetPassLoading extends AuthState {}

class ForgetPassSuccess extends AuthState {}

class ForgetPassFailed extends AuthState {
  String? error;
  ForgetPassFailed({this.error});
}

//send_code
class SendCodeLoading extends AuthState {}

class SendCodeSuccess extends AuthState {}

class SendCodeFailed extends AuthState {
  String? error;
  SendCodeFailed({this.error});
}

//verify_code
class VerifyCodeLoading extends AuthState {}

class VerifyCodeSuccess extends AuthState {}

class VerifyCodeFailed extends AuthState {
  String? error;
  VerifyCodeFailed({this.error});
}

//reset
class ResetPasswordLoading extends AuthState {}

class ResetPasswordSuccess extends AuthState {
  var register;
  ResetPasswordSuccess({this.register});
}

class ResetPasswordFailed extends AuthState {
  String? error;
  ResetPasswordFailed({this.error});
}

//ForgetPassword
class ForgetPasswordLoading extends AuthState {}

class ForgetPasswordSuccess extends AuthState {}

class ForgetPasswordFailed extends AuthState {
  String? error;
  ForgetPasswordFailed({this.error});
}

//resend
class ResendPasswordLoading extends AuthState {}

class ResendPasswordSuccess extends AuthState {
  var register;
  ResendPasswordSuccess({this.register});
}

class ResendPasswordFailed extends AuthState {
  String? error;
  ResendPasswordFailed({this.error});
}

//get_user_data
class GetUserDataLoading extends AuthState {}

class GetUserDataSuccess extends AuthState {
  UserProfile? data;
  GetUserDataSuccess(this.data);
}

class GetUserDataFailed extends AuthState {
  var error;
  GetUserDataFailed(this.error);
}

//get_terms
class GetTermsLoading extends AuthState {}

class GetTermsSuccess extends AuthState {
  TermsPolicies? data;
  GetTermsSuccess(this.data);
}

class GetTermsFailed extends AuthState {
  var error;
  GetTermsFailed(this.error);
}

//update
class UpdateLoading extends AuthState {}

class UpdateSuccess extends AuthState {
  UserProfile data;
  UpdateSuccess(this.data);
}

class UpdateFailed extends AuthState {
  var error;
  UpdateFailed(this.error);
}

class LocationUpdatedState extends AuthState {}

//update_location
class UpdateLocationLoading extends AuthState {}

class UpdateLocationSuccess extends AuthState {
  UserProfile data;
  UpdateLocationSuccess(this.data);
}

class UpdateLocationFailed extends AuthState {
  var error;
  UpdateLocationFailed(this.error);
}

//change_pass
class ChangePasswordLoading extends AuthState {}

class ChangePasswordSuccess extends AuthState {
  ChangePasswordSuccess();
}

class ChangePasswordFailed extends AuthState {
  var error;
  ChangePasswordFailed(this.error);
}
