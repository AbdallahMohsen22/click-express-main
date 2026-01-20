import 'dart:async';
import 'package:click_express/features/auth/auth.dart';
import 'package:click_express/features/setting/view.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import '../../../core/const/const.dart';
import '../../../core/data/api/api.dart';
import '../../../core/data/local/cacheHelper.dart';
import '../../../core/dialoges/toast.dart';
import '../../../core/keys/keys.dart';
import '../../../core/models/terms_policies.dart';
import '../../../core/models/user_profile.dart';
import '../../../core/router/router.dart';
import '../../layout/cubit/app_cubit.dart';
import '../../layout/layout.dart';

part 'auth_state.dart';

Future<String?> getFcmToken() async {
  var userId = await FirebaseMessaging.instance.getToken();
  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  // CacheHelper.putString(SharedKeys.userId, userId);
  // id = CacheHelper.getString(SharedKeys.userId);
  return await FirebaseMessaging.instance.getToken();
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(LoginInitial());
  static AuthCubit get(context) => BlocProvider.of(context);

  Connectivity connectivity = Connectivity();
  IconData suffix = Icons.visibility_off_outlined;
  bool isPassword = true;
  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix =
        isPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined;
    emit(ChangePasswordVisibilityState());
  }

  IconData suffix1 = Icons.visibility_off_outlined;
  IconData suffix2 = Icons.visibility_off_outlined;
  bool isConfirmPassword = true;
  bool oldPassword = true;
  void changeConfirmPasswordVisibility() {
    isConfirmPassword = !isConfirmPassword;
    suffix1 = isConfirmPassword
        ? Icons.visibility_off_outlined
        : Icons.visibility_outlined;
    emit(ChangeConfirmPasswordVisibilityState());
  }

  void oldPasswordVisibility() {
    oldPassword = !oldPassword;
    suffix2 =
        oldPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined;
    emit(OldPasswordVisibilityState());
  }

  signIn(phone, password, fcm, type, context) async {
    emit(SignInLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
        showToast(
            msg: 'Check your internet connection and try again'.tr(),
            state: ToastedStates.WARNING);
      } else {
        // print({"login": phone, "password": password,"type": type, "fcm_token": fcm});
        var response = Api().postHttp(url: 'login', data: {
          "login": phone,
          "password": password,
          "type": type,
          "fcm_token": fcm
        });
        response
            .then((value) async => {
                  // print(value),
                  showToast(
                      msg: 'تم إرسال كود التحقق OTP إلى هاتفك'.tr(),
                      state: ToastedStates.SUCCESS),
                  MagicRouter.navigateTo(context,
                      CheckAccount(isSend: true, isSignUp: true, phone: phone)),
                  emit(SignInSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  (error.toString().contains("هذا الحساب غير"))
                      ? showToast(
                          msg: error.toString(), state: ToastedStates.ERROR)
                      : showToast(
                          msg: 'Username Or Password Is Not True'.tr(),
                          state: ToastedStates.ERROR),
                  emit(SignInFailed(error: error.toString())),
                });
      }
    });
  }

  signUp(phone, password, firstName, lastName, city, area, nationalId, fcm,
      countryCode, context,
      {vendorName,
      workPlace,
      profileImage,
      carImage,
      licenseImage,
      vehicleType,
      vehiclePlate}) async {
    emit(SignUpLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
        showToast(
            msg: 'Check your internet connection and try again'.tr(),
            state: ToastedStates.WARNING);
      } else {
        FormData formData;
        formData = FormData.fromMap({
          "phone": phone,
          "country_code": countryCode,
          "password": password,
          "type": AppCubit.get(context).accountType.toString() == "0"
              ? "customer"
              : AppCubit.get(context).accountType.toString() == "1"
                  ? "vendor"
                  : AppCubit.get(context).accountType.toString() == "2"
                      ? "management_producers"
                      : "driver",
          "first_name": firstName,
          "last_name": lastName,
          "city": city,
          "area": area,
          "national_id": nationalId,
          "fcm_token": fcm,
          if (vendorName != null) "vendor_name": vendorName,
          if (workPlace != null) "work_place": workPlace,
          if (vehiclePlate != null) "vehicle_plate": vehiclePlate,
          if (vehicleType != null) "vehicle_type": vehicleType,
          if (profileImage != null)
            "profile_image": await MultipartFile.fromFile(profileImage.path,
                filename: profileImage.path.split('/').last),
          if (carImage != null)
            "car_image": await MultipartFile.fromFile(carImage.path,
                filename: carImage.path.split('/').last),
          if (licenseImage != null)
            "license_image": await MultipartFile.fromFile(licenseImage.path,
                filename: licenseImage.path.split('/').last)
        });
        var response = Api().postFormDataHttp(url: 'register', data: formData);
        response
            .then((value) => {
                  emit(SignUpSuccess()),
                  showToast(
                      msg: "تم التسجيل بنجاح".tr(),
                      state: ToastedStates.SUCCESS),
                  MagicRouter.navigateTo(context,
                      CheckAccount(isSend: true, isSignUp: true, phone: phone)),
                })
            .onError(
              (error, stackTrace) => {
                showToast(msg: error.toString(), state: ToastedStates.ERROR),
                emit(SignUpFailed())
              },
            );
      }
    });
  }

  logout() async {
    emit(SignOutLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
        showToast(
            msg: 'Check your internet connection and try again'.tr(),
            state: ToastedStates.WARNING);
      } else {
        var response = Api().postHttp(url: 'logout', authToken: token);
        response
            .then((value) async => {
                  CacheHelper.putString(SharedKeys.token, ''),
                  token = CacheHelper.getString(SharedKeys.token),
                  CacheHelper.putString(SharedKeys.type, ''),
                  type = CacheHelper.getString(SharedKeys.type),
                  emit(SignOutSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(SignOutFailed(error: error.toString())),
                });
      }
    });
  }

  verifyCode(accountType, phone, otp, isForget, context) async {
    FormData formData;
    formData = FormData.fromMap({"phone": phone, "otp": otp});
    var response = Api().postFormDataHttp(
        url: isForget ? "verify-otp?type=reset_password" : 'verify-otp',
        data: formData);
    emit(VerifyCodeLoading());
    response
        .then((value) => isForget
            ? {
                MagicRouter.navigateTo(
                    context,
                    ChangePassword(
                        isForget: true,
                        reset_token: value['data']["reset_token"])),
                emit(VerifyCodeSuccess()),
              }
            : {
                // print(value),
                emit(VerifyCodeSuccess()),
                CacheHelper.putString(SharedKeys.token, value['data']['token']),
                token = CacheHelper.getString(SharedKeys.token),
                CacheHelper.putString(SharedKeys.type, value['data']['type']),
                type = CacheHelper.getString(SharedKeys.type),
                getUserData(),
                startAutoUpdate(accountType, context),
                AppCubit.get(context).currentIndex = 0,
                (accountType == 3 &&
                        value["data"]["user"]["is_active"] == false)
                    ? MagicRouter.navigateAndPopAll(const ConfirmCaptains())
                    : MagicRouter.navigateAndPopAll(AppLayout()),
              })
        .onError((error, stackTrace) => {
              emit(VerifyCodeFailed(error: error.toString())),
              showToast(msg: error.toString(), state: ToastedStates.WARNING),
            });
  }

  sendCode(phone, context) async {
    var response =
        Api().postHttp(url: 'resend-otp?phone=$phone', authToken: token);
    emit(SendCodeLoading());
    response
        .then((value) => {
              // print(value),
              emit(SendCodeSuccess()),
              showToast(
                  msg: 'Send Code Successfully'.tr(),
                  state: ToastedStates.SUCCESS),
            })
        .onError((error, stackTrace) => {
              emit(SendCodeFailed(error: error.toString())),
              showToast(msg: error.toString(), state: ToastedStates.WARNING),
            });
  }

  resetPassword(passwordConfirmation, password, resetToken, context) async {
    print({
      "reset_token": resetToken,
      "password": password,
      "password_confirmation": passwordConfirmation
    });
    var response = Api().postHttp(url: 'reset-password', data: {
      "reset_token": resetToken,
      "password": password,
      "password_confirmation": passwordConfirmation
    });
    emit(ResetPasswordLoading());
    response
        .then((value) => {
              showToast(
                  msg: 'Reset Password Successfully'.tr(),
                  state: ToastedStates.SUCCESS),
              MagicRouter.navigateAndPopAll(Login()),
              emit(ResetPasswordSuccess()),
            })
        .onError((error, stackTrace) => {
              showToast(msg: error.toString(), state: ToastedStates.ERROR),
              emit(ResetPasswordFailed(error: error.toString())),
            });
  }

  forgetPassword(phone, context) async {
    emit(ForgetPasswordLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
        showToast(
            msg: 'Check your internet connection and try again'.tr(),
            state: ToastedStates.WARNING);
      } else {
        var response =
            Api().postHttp(url: 'resend-otp', data: {"phone": phone});
        response
            .then((value) async => {
                  print(value),
                  showToast(
                      msg: 'تم إرسال كود التحقق OTP إلى هاتفك'.tr(),
                      state: ToastedStates.SUCCESS),
                  MagicRouter.navigateTo(
                      context,
                      CheckAccount(
                          isSend: true,
                          isSignUp: true,
                          isForget: true,
                          phone: phone)),
                  emit(ForgetPasswordSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  emit(ForgetPasswordFailed(error: error.toString())),
                });
      }
    });
  }

  UserProfile? getUserDataModel;
  Future<UserProfile?> getUserData() async {
    emit(GetUserDataLoading());
    final result = await connectivity.checkConnectivity();
    if (result.contains(ConnectivityResult.none)) {
      emit(NetworkFailed("Check your internet connection and try again"));
      return null;
    }
    try {
      token = CacheHelper.getString(SharedKeys.token);
      final response = await Api().getHttp(
          url: 'profile', authToken: CacheHelper.getString(SharedKeys.token));
      // print(response);
      getUserDataModel = UserProfile.fromJson(response);
      emit(GetUserDataSuccess(getUserDataModel));
      return getUserDataModel;
    } catch (error) {
      print(error);
      emit(GetUserDataFailed(error.toString()));
      return null;
    }
  }

  TermsPolicies? terms;
  Future<void> getTerms() async {
    emit(GetTermsLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response = Api().getHttp(url: 'policies/terms', authToken: token);
        response
            .then((value) => {
                  terms = TermsPolicies.fromJson(value),
                  emit(GetTermsSuccess(terms)),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(GetTermsFailed(error)),
                });
      }
    });
  }

  updateProfile(
      {firstName,
      lastName,
      city,
      phone,
      area,
      nationalId,
      email,
      imagePath,
      workPlace,
      carImage,
      licenseImage,
      vehicleType,
      vehiclePlate,
      user_code_status,
      id_image}) async {
    connectivity.checkConnectivity().then((value) async {
      emit(UpdateLoading());
      final result = await connectivity.checkConnectivity();
      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
        showToast(
            msg: 'Check your internet connection and try again'.tr(),
            state: ToastedStates.WARNING);
      } else {
        FormData formData;
        String fileName =
            imagePath != null ? imagePath.path.split('/').last : "";
        String fileIdImageName =
            id_image != null ? id_image.path.split('/').last : "";
        formData = FormData.fromMap(id_image != null
            ? {
                "id_image": await MultipartFile.fromFile(id_image.path,
                    filename: fileIdImageName)
              }
            : user_code_status != null
                ? {"user_code_status": user_code_status}
                : {
                    if (imagePath != null && imagePath != "")
                      'profile_image': await MultipartFile.fromFile(
                          imagePath.path,
                          filename: fileName),
                    "phone": phone,
                    "first_name": firstName,
                    "last_name": lastName,
                    "city": city,
                    "email": email,
                    "area": area,
                    if (workPlace != null) "work_place": workPlace,
                    if (vehiclePlate != null) "vehicle_plate": vehiclePlate,
                    if (vehicleType != null) "vehicle_type": vehicleType,
                    if (carImage != null)
                      "car_image": await MultipartFile.fromFile(carImage.path,
                          filename: carImage.path.split('/').last),
                    if (licenseImage != null)
                      "license_image": await MultipartFile.fromFile(
                          licenseImage.path,
                          filename: licenseImage.path.split('/').last)
                  });

        var response = Api().postFormDataHttp(
            url: 'profile/update', data: formData, authToken: token);
        response
            .then((value) => {
                  getUserData(),
                  emit(UpdateSuccess(getUserDataModel!)),
                  user_code_status != null
                      ? showToast(
                          msg: 'تم تغيير حالة الكود بنجاح',
                          state: ToastedStates.SUCCESS)
                      : id_image != null
                          ? showToast(
                              msg: 'تم إضافة الهوية بنجاح'.tr(),
                              state: ToastedStates.SUCCESS)
                          : showToast(
                              msg: 'update Profile successfully'.tr(),
                              state: ToastedStates.SUCCESS)
                })
            .onError((error, stackTrace) => {
                  // print(error),
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  emit(UpdateFailed(error)),
                });
      }
    });
  }

  changePassword(oldPassword, password, confirmPassword, context) async {
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
        showToast(
            msg: 'Check your internet connection and try again'.tr(),
            state: ToastedStates.WARNING);
      } else {
        FormData formData;
        formData = FormData.fromMap({
          "current_password": oldPassword,
          "new_password": password,
          "new_password_confirmation": confirmPassword
        });

        var response = Api().postFormDataHttp(
            url: 'change-password', data: formData, authToken: token);
        emit(ChangePasswordLoading());
        response
            .then((value) => {
                  emit(ChangePasswordSuccess()),
                  showToast(
                      msg: 'Change Password successfully'.tr(),
                      state: ToastedStates.SUCCESS),
                  MagicRouter.pop()
                })
            .onError((error, stackTrace) => {
                  print(error),
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  emit(ChangePasswordFailed(error)),
                });
      }
    });
  }

  bool isActive = false;
  Timer? _locationTimer;
  String? city;
  String? area;
  double? lat;
  double? lng;
  StreamSubscription<ServiceStatus>? _locationServiceSubscription;
  void initLocationStatus(accountType, context) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    isActive = serviceEnabled;
    emit(LocationUpdatedState());

    if (serviceEnabled) {
      await getLocationAndUpdate(accountType, context);
    }

    _locationServiceSubscription =
        Geolocator.getServiceStatusStream().listen((status) async {
      if (status == ServiceStatus.disabled) {
        isActive = false;
        city = null;
        area = null;
        emit(LocationUpdatedState());
      } else if (status == ServiceStatus.enabled) {
        isActive = true;
        await getLocationAndUpdate(accountType, context);
      }
    });
  }

  Future<void> getLocationAndUpdate(accountType, context) async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        isActive = false;
        emit(LocationUpdatedState());
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          isActive = false;
          emit(LocationUpdatedState());
          return;
        }
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      List<Placemark> placeMarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);

      if (placeMarks.isNotEmpty) {
        final place = placeMarks.first;
        final cityName = place.locality ?? place.administrativeArea;
        final areaName = place.subAdministrativeArea ?? place.street;
        isActive = true;
        isActive == true;

        updateLocationUser(position.latitude, position.longitude,
            city: cityName, area: areaName);
        await updateLocation(
            position.latitude, position.longitude, accountType, context);
      }
    } catch (e) {
      print("Location error: $e");
    }
  }

  void startAutoUpdate(accountType, context) {
    if (isActive) {
      _locationTimer?.cancel();
      if (accountType == 3) {
        _locationTimer =
            Timer.periodic(const Duration(minutes: 2), (timer) async {
          await getLocationAndUpdate(accountType, context);
        });
      } else {
        getLocationAndUpdate(accountType, context);
      }
    }
  }

  void stopAutoUpdate() {
    isActive = false;
    _locationTimer?.cancel();
    _locationTimer = null;
  }

  @override
  Future<void> close() {
    _locationServiceSubscription?.cancel();
    stopAutoUpdate();
    return super.close();
  }

  void updateLocationUser(double lat, double lng,
      {String? city, String? area}) {
    this.city = city;
    this.area = area;
    this.lat = lat;
    this.lng = lng;
    emit(LocationUpdatedState());
  }

  updateLocation(latitude, longitude, accountType, context) async {
    connectivity.checkConnectivity().then((value) async {
      emit(UpdateLocationLoading());
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
        showToast(
            msg: 'Check your internet connection and try again'.tr(),
            state: ToastedStates.WARNING);
      } else {
        var response = Api().postHttp(
            url: '${accountType != 3 ? "customer" : "driver"}/location/update',
            data: {"latitude": latitude, "longitude": longitude},
            authToken: token);
        response
            .then((value) => {
                  emit(UpdateLocationSuccess(getUserDataModel!)),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  // showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  emit(UpdateLocationFailed(error)),
                });
      }
    });
  }
}
