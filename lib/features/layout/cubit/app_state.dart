part of 'app_cubit.dart';

abstract class AppState {}

class HRInitial extends AppState {}

class NetworkFailed extends AppState {
  final String msg;
  NetworkFailed(this.msg);
}

class HRChangeBottomNavState extends AppState {}

class AppPriceChanged extends AppState {}

class AppTypeChanged extends AppState {}

class HRChangeIndexState extends AppState {}

class HRChangePasswordVisibilityState extends AppState {}

class HRChangeClickedShiftState extends AppState {}

class HRChangeCalenderViewState extends AppState {}

class HRChangeConfirmPasswordVisibilityState extends AppState {}

class HRChangeAddressState extends AppState {}

class HRChangeOldPasswordVisibilityState extends AppState {}

class HRIndexState extends AppState {}

class ImageCamera extends AppState {
  var image;
  ImageCamera(this.image);
}

class ImageCameraLoading extends AppState {}

class ImageGalleryLoading extends AppState {}

class ImageGallery extends AppState {
  var image;
  ImageGallery(this.image);
}

class NetworkTokenFailed extends AppState {
  final String msg;
  NetworkTokenFailed(this.msg);
}

//sign_in
class RefreshTokenLoading extends AppState {}

class RefreshTokenSuccess extends AppState {
  var register;
  RefreshTokenSuccess();
}

class RefreshTokenFailed extends AppState {
  String? error;
  RefreshTokenFailed({this.error});
}
