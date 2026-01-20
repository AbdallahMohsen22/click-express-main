import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

import '../../core/router/router.dart';

class LocalizationChecker {
  static changeArabic(BuildContext context) {
    EasyLocalization.of(context)!.setLocale(const Locale('ar', ''));
    // AppCubit.get(context).currentIndex = 0;
    MagicRouter.pop();
  }

  static changeEnglish(BuildContext context) {
    EasyLocalization.of(context)!.setLocale(const Locale('en', ''));
    // AppCubit.get(context).currentIndex = 0;
    MagicRouter.pop();
  }
}
