import 'dart:async';
import 'dart:io';
import 'package:click_express/core/app_images/app_images.dart';
import 'package:click_express/core/color_manager/color_manager.dart';
import 'package:click_express/core/const/const.dart';
import 'package:click_express/core/router/router.dart';
import 'package:click_express/features/layout/cubit/app_cubit.dart';
import 'package:click_express/widgets/custom_button.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:click_express/widgets/custom_text_form.dart';
import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/data/local/cacheHelper.dart';
import '../../core/dialoges/toast.dart';
import '../../core/keys/keys.dart';
import '../../core/validator/validator.dart';
import '../../widgets/custom_drop_down.dart';
import '../delivery_requests/view.dart';
import 'cubit/auth_cubit.dart';
part 'units/account_type.dart';
part 'units/login.dart';
part 'units/forget_password.dart';
part 'units/sign_up.dart';
part 'units/form_captains.dart';
part 'units/confirm_captains.dart';
part 'units/check_account.dart';
part 'units/terms.dart';

class Auth extends StatelessWidget {
  const Auth({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.white,
              statusBarIconBrightness: Brightness.dark),
          leading: const SizedBox(),
          toolbarHeight: 0),
      body: Column(
        children: [
          Padding(
              padding: EdgeInsets.only(bottom: 40.h, top: 50.h),
              child: Image.asset(AppImages.logo, height: 390.h)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomButton(
                    text: "تسجيل  الدخول",
                    color: ColorManager.blueColor,
                    onTap: () {
                      MagicRouter.navigateTo(context, Login());
                    }),
                SizedBox(height: 20.h),
                CustomButton(
                    text: "انشاء حساب",
                    color: ColorManager.greenColor,
                    onTap: () async {
                      await AuthCubit.get(context).getTerms();
                      MagicRouter.navigateTo(context, SignUp());
                    })
              ],
            ),
          )
        ],
      ),
    );
  }
}
