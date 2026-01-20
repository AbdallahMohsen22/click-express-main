import 'package:easy_localization/easy_localization.dart';

class Validator {
  static String? validateMobile(value) {
    String pattern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
    RegExp regExp = RegExp(pattern);
    if (value.length < 9) {
      return 'الرجاء إدخال رقم الهاتف'.tr();
    }
    // else if (!regExp.hasMatch(value)) {
    //   return 'يجب أن يتكون الهاتف من أرقام'.tr();
    // }
    return null;
  }

  static String? validateEmail(value) {
    String pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regExp = RegExp(pattern);
    if (value.isEmpty) {
      return 'الرجاء ادخال البريد الالكتروني'.tr();
    } else if (!regExp.hasMatch(value.toString().trim())) {
      return 'البريد الإلكتروني غير صالح'.tr();
    } else {
      return null;
    }
  }

  static String? validatePassword(value) {
    if (value.isEmpty) {
      return 'الرجاء إدخال كلمة المرور'.tr();
    } else if (value.length <= 7) {
      return 'يجب أن تكون كلمة المرور أكثر أو تساوى من 8'.tr();
    } else {
      return null;
    }
  }
}
