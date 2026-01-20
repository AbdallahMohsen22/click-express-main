import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:click_express/core/color_manager/color_manager.dart';
import 'package:click_express/core/dialoges/toast.dart';
import 'package:click_express/core/router/router.dart';
import 'package:click_express/features/auth/cubit/auth_cubit.dart';
import 'package:click_express/features/layout/cubit/app_cubit.dart';
import 'package:click_express/features/orders/cubit/orders_cubit.dart';
import 'package:click_express/widgets/custom_app_bar.dart';
import 'package:click_express/widgets/custom_button.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:click_express/widgets/custom_text_form.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../core/const/const.dart';
import '../../core/data/local/cacheHelper.dart';
import '../../core/dialoges/pick_image.dart';
import '../../core/keys/keys.dart';
import '../../core/models/deliverypricing.dart';
import '../../core/validator/validator.dart';
import '../../widgets/custom_drop_down.dart';
import '../auth/auth.dart';
import '../delivery_requests/units/picked_location.dart';
import '../delivery_requests/view.dart';
import '../home/view.dart';
import '../layout/layout.dart';
import '../orders/view.dart';
part 'units/photo_view.dart';
part 'units/form_data.dart';
part 'units/info_data.dart';
part 'units/chose_dialog.dart';
part 'units/receipt_package.dart';
part 'units/confirm_order_dialog.dart';
part 'units/transportation.dart';
part 'pages/change_password.dart';
part 'pages/edit_info.dart';
part 'pages/order_detail.dart';
part 'pages/send_or_deliver_package.dart';
part 'pages/pricing_table.dart';
part 'units/list_pricing.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  void initState() {
    AuthCubit.get(context).getUserData();
    super.initState();
  }

  bool? value = true;
  @override
  Widget build(BuildContext context) {
    final authCubit = context.watch<AuthCubit>();
    final profile = authCubit.getUserDataModel!;
    value = (profile.data!.user_code_status == "active" ? true : false);
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {},
      builder: (context, state) {
        return WillPopScope(
          onWillPop: () async {
            AppCubit.get(context).currentIndex = 0;
            MagicRouter.navigateAndPopAll(const AppLayout());
            return true;
          },
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                PhotoView(),
                const FormDataProfile(),
                (AppCubit.get(context).accountType == 3)
                    ? Padding(
                        padding:
                            EdgeInsetsDirectional.only(end: 30.w, start: 20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () {
                                MagicRouter.navigateTo(
                                    context, ChangePassword());
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CustomText(
                                      text: "المزيد",
                                      color: Colors.black,
                                      googlefont: "inter",
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w400),
                                  Icon(Icons.arrow_forward_outlined,
                                      size: 20.w,
                                      color: Colors.black.withOpacity(.62)),
                                ],
                              ),
                            )
                          ],
                        ),
                      )
                    : InfoData()
              ],
            ),
          ),
        );
      },
    );
  }
}
