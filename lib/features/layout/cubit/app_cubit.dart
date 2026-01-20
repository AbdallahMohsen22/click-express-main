import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

part 'app_state.dart';

Connectivity connectivity = Connectivity();

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(HRInitial());
  static AppCubit get(context) => BlocProvider.of(context);
  int currentIndex = 0;
  String? price;
  final TextEditingController priceController = TextEditingController();
  void setPrice(String value) {
    price = value;
    priceController.text = value;
    emit(AppPriceChanged());
  }

  int accountType = 0;

  void setType(type) {
    accountType = (type == "customer"
        ? 0
        : type == "vendor"
            ? 1
            : type == "management_producers"
                ? 2
                : type == "driver"
                    ? 3
                    : 0);
    emit(AppTypeChanged());
  }

  void changeBottom(int index) {
    currentIndex = index;
    emit(HRChangeBottomNavState());
  }

  IconData suffix = Icons.visibility_off_outlined;
  IconData suffix1 = Icons.visibility_off_outlined;
  IconData suffix2 = Icons.visibility_off_outlined;
  bool isPassword = true;
  bool isConfirmPassword = true;
  bool oldPassword = true;
  Connectivity connectivity = Connectivity();
  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix =
        isPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined;
    emit(HRChangePasswordVisibilityState());
  }

  void changeConfirmPasswordVisibility() {
    isConfirmPassword = !isConfirmPassword;
    suffix1 = isConfirmPassword
        ? Icons.visibility_off_outlined
        : Icons.visibility_outlined;
    emit(HRChangeConfirmPasswordVisibilityState());
  }

  void changeOldPasswordVisibility() {
    oldPassword = !oldPassword;
    suffix2 =
        oldPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined;
    emit(HRChangeOldPasswordVisibilityState());
  }

  var image;
  bool _isPickingImage = false;

  pickFromCamera(BuildContext context) async {
    if (_isPickingImage) return;
    _isPickingImage = true;
    try {
      XFile? img = await ImagePicker().pickImage(
          source: ImageSource.camera,
          imageQuality: 50,
          requestFullMetadata: false,
          maxHeight: 1920,
          maxWidth: 1080);
      if (img != null) {
        image = File(img.path);
        emit(ImageCamera(image));
      }

      Navigator.of(context).pop();
    } catch (e) {
      // debugPrint('Error picking image from camera: $e');
    } finally {
      _isPickingImage = false;
    }
  }

  pickFromGallery(BuildContext context) async {
    if (_isPickingImage) return;
    _isPickingImage = true;
    try {
      XFile? img = await ImagePicker().pickImage(
          source: ImageSource.gallery,
          imageQuality: 50,
          requestFullMetadata: false,
          maxHeight: 1920,
          maxWidth: 1080);
      if (img != null) {
        image = File(img.path);
        emit(ImageCamera(image));
      }

      Navigator.of(context).pop();
    } catch (e) {
      // debugPrint('Error picking image from gallery: $e');
    } finally {
      _isPickingImage = false;
    }
  }
}
