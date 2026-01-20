import 'package:cached_network_image/cached_network_image.dart';
import 'package:click_express/core/router/router.dart';
import 'package:click_express/features/delivery_requests/cubit/delivery_requests_cubit.dart';
import 'package:click_express/features/delivery_requests/units/photo_view_details.dart';
import 'package:click_express/features/layout/cubit/app_cubit.dart';
import 'package:click_express/features/track_order/cubit/track_order_cubit.dart';
import 'package:click_express/widgets/custom_button.dart';
import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/color_manager/color_manager.dart';
import '../../../core/models/delivery_requests_model.dart';
import '../../../core/models/order_details.dart';
import '../../../core/models/tracking_model.dart';
import '../../../widgets/custom_text.dart';
import '../../../widgets/custom_text_form.dart';
import '../../layout/layout.dart';
import '../../orders/cubit/orders_cubit.dart';
import '../../orders/view.dart';
import '../../support/cubit/support_cubit.dart';

void showOrderDialog(BuildContext context, ListData item) {
  var priceController = TextEditingController();
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8.r)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.r),
                          color: Colors.red,
                          border: Border.all(color: Colors.white, width: 2.w)),
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: CustomText(
                            text: "ملاحظات المرسل:",
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            fontSize: 20.sp,
                            googlefont: "montserrat"),
                      ),
                    ),
                    SizedBox(height: 3.h),
                    CustomText(
                        text: item.notes ?? "لا يوجد",
                        fontWeight: FontWeight.w500,
                        googlefont: "montserrat",
                        fontSize: 16.sp)
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18.r)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        children: [
                          InkWell(
                              onTap: () {
                                MagicRouter.navigateTo(context,
                                    Photoview(path: item.userImage ?? " "));
                              },
                              child: Container(
                                height: 55.h,
                                width: 55.w,
                                decoration: BoxDecoration(
                                    color: ColorManager.primaryColor,
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                        fit: BoxFit.cover,
                                        image: CachedNetworkImageProvider(
                                            item.userImage ?? " ",
                                            maxHeight: 70,
                                            maxWidth: 70,
                                            errorListener: (p0) => Center(
                                                child: Icon(
                                                    Icons.person_outline,
                                                    color: Colors.white,
                                                    size: 30.w))))),
                              )),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                        width: .35.sw,
                                        child: CustomText(
                                            text: item.userName ?? " ",
                                            fontWeight: FontWeight.w700,
                                            color: ColorManager.black2Color,
                                            fontSize: 16.sp)),
                                    CustomText(
                                        text:
                                            "${item.userAverageRating ?? "0"} ⭐ ️",
                                        fontWeight: FontWeight.w600,
                                        color: ColorManager.brawnColor)
                                  ],
                                ),
                                item.vehicleType == "car"
                                    ? Container(
                                        height: 50.h,
                                        width: 50.w,
                                        margin: EdgeInsets.symmetric(
                                            horizontal: 12.w),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                                color:
                                                    const Color(0xFFFF1900))),
                                        child: Center(
                                            child: Image.asset(
                                                "assets/images/car.png")))
                                    : item.vehicleType == "van"
                                        ? Container(
                                            height: 50.h,
                                            width: 50.w,
                                            margin: EdgeInsets.symmetric(
                                                horizontal: 12.w),
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Colors.white,
                                                border: Border.all(
                                                    color:
                                                        const Color(0xFFFF1900),
                                                    width: 1.w)),
                                            child: Center(
                                                child: Image.asset(
                                                    "assets/images/big_car.png")),
                                          )
                                        : item.vehicleType == "scooter"
                                            ? Container(
                                                height: 50.h,
                                                width: 50.w,
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: 12.w),
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Colors.white,
                                                    border: Border.all(
                                                        color: const Color(
                                                            0xFFFF1900),
                                                        width: 1.w)),
                                                child: Center(
                                                    child: Image.asset(
                                                        "assets/images/bisclet.png")),
                                              )
                                            : Container(
                                                height: 50.h,
                                                width: 70.w,
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: 12.w),
                                                decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    border: Border.all(
                                                        color: const Color(
                                                            0xFFFF1900),
                                                        width: 1.w)),
                                                child: Center(
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Image.asset(
                                                          "assets/images/car.png"),
                                                      SizedBox(width: 3.w),
                                                      Image.asset(
                                                          "assets/images/bisclet.png")
                                                    ],
                                                  ),
                                                ),
                                              ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 10.h, horizontal: 5.w),
                      margin:
                          EdgeInsets.symmetric(vertical: 10.h, horizontal: 0.w),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: const Color(0xFFE4E4E4)),
                      child: Column(
                        children: [
                          Image.asset("assets/images/track.png",
                              height: 50.h, width: 1.sw, fit: BoxFit.cover),
                          SizedBox(height: 5.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomText(
                                    text:
                                        "${item.deliveryCity} , ${item.deliveryArea}",
                                    color: Colors.black.withOpacity(.8),
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400),
                                CustomText(
                                    text:
                                        "${item.pickupCity} , ${item.pickupArea}",
                                    color: Colors.black.withOpacity(.8),
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400)
                              ],
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Center(
                              child: Image.asset("assets/images/arrow.png",
                                  height: 30.h,
                                  width: .6.sw,
                                  color: ColorManager.black2Color,
                                  fit: BoxFit.cover)),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            CustomText(
                                text: "قيمة الطرد: ",
                                color: Colors.black.withOpacity(.8),
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500),
                            CustomText(
                                text: "${(item.price ?? "0")} دينار",
                                color: const Color(0xFFFF0000).withOpacity(.8),
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w700),
                          ],
                        ),
                        SizedBox(width: 5.w),
                        Column(
                          children: [
                            CustomText(
                                text: "أجرة التوصيل: ",
                                color: Colors.black.withOpacity(.8),
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500),
                            CustomText(
                                text: "${item.deliveryFee ?? "0"} دينار",
                                color: const Color(0xFFFF0000).withOpacity(.8),
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w700)
                          ],
                        )
                      ],
                    ),
                    if (item.package_image != null)
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                                text: "ملاحظات التوصيل",
                                color: ColorManager.brawnColor,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600),
                            InkWell(
                              onTap: () {
                                MagicRouter.navigateTo(context,
                                    Photoview(path: item.package_image ?? " "));
                              },
                              child: Container(
                                height: 60.h,
                                width: 60.w,
                                decoration: BoxDecoration(
                                    color: ColorManager.primaryColor,
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                        fit: BoxFit.cover,
                                        image: CachedNetworkImageProvider(
                                            item.package_image ?? " ",
                                            maxHeight: 70,
                                            maxWidth: 70,
                                            errorListener: (p0) => Center(
                                                child: Icon(
                                                    Icons.person_outline,
                                                    color: Colors.white,
                                                    size: 30.w))))),
                              ),
                            )
                          ]),
                    Container(
                      padding:
                          EdgeInsets.only(top: 20.h, right: 10.w, bottom: 10.w),
                      decoration:
                          BoxDecoration(color: Colors.white, boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(.08),
                            offset: const Offset(0, 12),
                            blurRadius: 26,
                            spreadRadius: 0)
                      ]),
                      child: Column(
                        children: [
                          CustomText(
                              text:
                                  "توجه الآن إلى موقع المرسل لاستلام الطرد والبدء في عملية التوصيل",
                              color: Colors.black,
                              align: TextAlign.center,
                              fontWeight: FontWeight.w500),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: BlocConsumer<DeliveryRequestsCubit,
                                        DeliveryRequestsState>(
                                    listener: (context, state) {
                                      if (state is AcceptOrderSuccess) {
                                        if (context.mounted) {
                                          Future.delayed(
                                              const Duration(milliseconds: 100),
                                              () async {
                                            if (!context.mounted) return;
                                            // await OrdersCubit.get(context)
                                            //     .checkActiveOrder(item.id);
                                            AppCubit.get(context).currentIndex =
                                                0;
                                            MagicRouter.navigateAndPopAll(Scaffold(
                                                extendBody: true,
                                                extendBodyBehindAppBar: true,
                                                backgroundColor:
                                                    const Color(0xFFFAFAFA),
                                                appBar: AppBar(
                                                    elevation: 0,
                                                    surfaceTintColor:
                                                        Colors.transparent,
                                                    scrolledUnderElevation: 0,
                                                    backgroundColor:
                                                        Colors.transparent,
                                                    systemOverlayStyle:
                                                        const SystemUiOverlayStyle(
                                                            statusBarColor: Colors
                                                                .transparent,
                                                            statusBarIconBrightness:
                                                                Brightness
                                                                    .dark),
                                                    toolbarHeight: 0),
                                                drawerScrimColor:
                                                    const Color(0xFF000000)
                                                        .withOpacity(.59),
                                                body: KeyedSubtree(
                                                    key: ValueKey(context.locale
                                                        .toString()),
                                                    child:
                                                        const Orders(isHistory: true))));
                                          });
                                        }
                                      }
                                    },
                                    builder: (context, state) => state
                                            is AcceptOrderLoading
                                        ? Center(
                                            child: CircularProgressIndicator(
                                                color: ColorManager.blueColor))
                                        : CustomButton(
                                            text: "إبدا",
                                            onTap: () async {
                                              await DeliveryRequestsCubit.get(
                                                      context)
                                                  .acceptOrder(
                                                      item.id, context);
                                            },
                                            borderRadius: 20.r,
                                            width: .7.sw,
                                            margin: EdgeInsets.symmetric(
                                                horizontal: 0.w,
                                                vertical: 15.h))),
                              ),
                              SizedBox(width: 10.w),
                              InkWell(
                                onTap: () {
                                  MagicRouter.pop();
                                  showDialog(
                                    context: context,
                                    barrierDismissible: true,
                                    builder: (context) {
                                      return StatefulBuilder(
                                        builder: (context, setState) {
                                          return GestureDetector(
                                            onTap: () => FocusScope.of(context)
                                                .unfocus(),
                                            child: Dialog(
                                              insetPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 30.w),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          18.r)),
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 25.h,
                                                    horizontal: 20.w),
                                                child: SingleChildScrollView(
                                                  child: FocusScope(
                                                    autofocus: true,
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        CustomText(
                                                            text:
                                                                "اعتراض الكابتن",
                                                            fontSize: 20.sp,
                                                            align:
                                                                TextAlign.start,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            color: ColorManager
                                                                .brawnColor),
                                                        SizedBox(height: 20.h),
                                                        CustomTextFormField(
                                                            controller:
                                                                priceController,
                                                            hintText:
                                                                "السعر العادل . . . ",
                                                            keyboardType:
                                                                TextInputType
                                                                    .phone,
                                                            inputFormatters: [
                                                              FilteringTextInputFormatter
                                                                  .digitsOnly
                                                            ],
                                                            fillColor: Color(
                                                                0xFFF4F7FA),
                                                            borderColor: Color(
                                                                0xFFF4F7FA)),
                                                        SizedBox(height: 20.h),
                                                        CustomButton(
                                                          text: "تأكيد",
                                                          onTap: () async {
                                                            if (priceController
                                                                .text
                                                                .isNotEmpty) {
                                                              await OrdersCubit
                                                                      .get(
                                                                          context)
                                                                  .complainOrderDelivered(
                                                                      item.id,
                                                                      priceController
                                                                          .text,
                                                                      context);
                                                            }
                                                          },
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  );
                                },
                                child: Container(
                                  height: 60.h,
                                  width: 60.w,
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(0xFFFF2007)),
                                  child: Center(
                                      child: CustomText(
                                          text: "اعتراض",
                                          googlefont: "inter",
                                          color: Colors.white,
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w700)),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 50.h),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.red,
                  child: Icon(Icons.close, color: Colors.white, size: 30),
                ),
              )
            ],
          ),
        ),
      );
    },
  );
}

void showOrderDetailsDialog(BuildContext context, DataDetails? item,
    {isNotification, required bool isHistory}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18.r)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                            onTap: () {
                              MagicRouter.navigateTo(
                                  context,
                                  Photoview(
                                      path:
                                          item.customer!.profileImage ?? " "));
                            },
                            child: Container(
                              height: 55.h,
                              width: 55.w,
                              decoration: BoxDecoration(
                                  color: ColorManager.primaryColor,
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: CachedNetworkImageProvider(
                                          item!.customer!.profileImage ?? " ",
                                          maxHeight: 70,
                                          maxWidth: 70,
                                          errorListener: (p0) => Center(
                                              child: Icon(Icons.person_outline,
                                                  color: Colors.white,
                                                  size: 30.w))))),
                            )),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: CustomText(
                                    text: item.customer!.name ?? " ",
                                    fontWeight: FontWeight.w700,
                                    align: TextAlign.start,
                                    color: ColorManager.black2Color,
                                    fontSize: 16.sp),
                              ),
                              item.vehicleType == "car"
                                  ? Container(
                                      height: 50.h,
                                      width: 50.w,
                                      margin: EdgeInsets.symmetric(
                                          horizontal: 12.w),
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: const Color(0xFFFF1900))),
                                      child: Center(
                                          child: Image.asset(
                                              "assets/images/car.png")))
                                  : item.vehicleType == "van"
                                      ? Container(
                                          height: 50.h,
                                          width: 50.w,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 12.w),
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.white,
                                              border: Border.all(
                                                  color:
                                                      const Color(0xFFFF1900),
                                                  width: 1.w)),
                                          child: Center(
                                              child: Image.asset(
                                                  "assets/images/big_car.png")),
                                        )
                                      : item.vehicleType == "scooter"
                                          ? Container(
                                              height: 50.h,
                                              width: 50.w,
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 12.w),
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: const Color(
                                                          0xFFFF1900),
                                                      width: 1.w)),
                                              child: Center(
                                                  child: Image.asset(
                                                      "assets/images/bisclet.png")),
                                            )
                                          : Container(
                                              height: 50.h,
                                              width: 70.w,
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 12.w),
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: const Color(
                                                          0xFFFF1900),
                                                      width: 1.w)),
                                              child: Center(
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Image.asset(
                                                        "assets/images/car.png"),
                                                    SizedBox(width: 3.w),
                                                    Image.asset(
                                                        "assets/images/bisclet.png")
                                                  ],
                                                ),
                                              ),
                                            ),
                              if (isHistory)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CustomText(
                                        text: "المرسل",
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16.sp,
                                        color: ColorManager.blueColor),
                                    SizedBox(height: 10.h),
                                    CustomText(
                                        text: "المستلم",
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16.sp,
                                        color: ColorManager.blueColor),
                                  ],
                                ),
                              if (isHistory) SizedBox(width: 5.w),
                              if (isHistory)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    InkWell(
                                        onTap: () {
                                          launchUrlCustom(item == null
                                              ? " "
                                              : (AppCubit.get(context)
                                                          .accountType ==
                                                      3
                                                  ? "https://wa.me/${item.pickupPhone!.replaceAll("+", "")}"
                                                  : item.driver!.whatsappLink ??
                                                      " "));
                                        },
                                        child: Image.asset(
                                            "assets/images/whatsapp.png",
                                            height: 30.h,
                                            fit: BoxFit.cover)),
                                    if (isHistory) SizedBox(height: 10.h),
                                    if (isHistory)
                                      InkWell(
                                          onTap: () {
                                            launchUrlCustom(item == null
                                                ? " "
                                                : "https://wa.me/${item.deliveryPhone!.replaceAll("+", "") ?? ""}");
                                          },
                                          child: Image.asset(
                                              "assets/images/whatsapp.png",
                                              height: 30.h,
                                              fit: BoxFit.cover)),
                                  ],
                                ),
                              if (isHistory) SizedBox(width: 5.w),
                              if (isHistory)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    InkWell(
                                        onTap: () {
                                          launchUrlCustom(
                                              "tel:${item == null ? " " : (isHistory ? item.pickupPhone ?? " " : item.driver!.whatsappLink.toString().replaceAll("https://wa.me/", "") ?? " ")}");
                                        },
                                        child: const Icon(Icons.phone_outlined,
                                            color: Color(0xFFFF753A))),
                                    if (isHistory) SizedBox(height: 10.h),
                                    if (isHistory)
                                      InkWell(
                                          onTap: () {
                                            launchUrlCustom(
                                                "tel:${item == null ? " " : (item.deliveryPhone ?? "")}");
                                          },
                                          child: const Icon(
                                              Icons.phone_outlined,
                                              color: Color(0xFFFF753A)))
                                  ],
                                )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomText(
                          text: "حاله الطلب: ",
                          color: Colors.black.withOpacity(.8),
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500),
                      CustomText(
                          text: item.status ?? " ",
                          color: ColorManager.blueColor,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500),
                    ],
                  ),
                  CustomText(
                      text: "طلب #${item.id ?? " "}",
                      color: ColorManager.black2Color,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600),
                  Container(
                    padding:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 5.w),
                    margin:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 0.w),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: const Color(0xFFE4E4E4)),
                    child: Column(
                      children: [
                        Image.asset("assets/images/track.png",
                            height: 50.h, width: 1.sw, fit: BoxFit.cover),
                        SizedBox(height: 5.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                  text:
                                      "${item.deliveryCity} , ${item.deliveryArea}",
                                  color: Colors.black.withOpacity(.8),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400),
                              CustomText(
                                  text:
                                      "${item.pickupCity} , ${item.pickupArea}",
                                  color: Colors.black.withOpacity(.8),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400),
                            ],
                          ),
                        ),
                        SizedBox(height: 5.h),
                        Center(
                            child: Image.asset("assets/images/arrow.png",
                                height: 30.h,
                                width: .6.sw,
                                color: ColorManager.black2Color,
                                fit: BoxFit.cover)),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          CustomText(
                              text: "قيمة الطرد: ",
                              color: Colors.black.withOpacity(.8),
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500),
                          CustomText(
                              text: "${(item.price ?? "0")} دينار",
                              color: const Color(0xFFFF0000).withOpacity(.8),
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700),
                        ],
                      ),
                      SizedBox(width: 5.w),
                      if (isNotification == null)
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              MagicRouter.navigateTo(
                                  context,
                                  Scaffold(
                                      extendBody: true,
                                      extendBodyBehindAppBar: true,
                                      backgroundColor: const Color(0xFFFAFAFA),
                                      appBar: AppBar(
                                          elevation: 0,
                                          surfaceTintColor: Colors.transparent,
                                          scrolledUnderElevation: 0,
                                          backgroundColor: Colors.transparent,
                                          systemOverlayStyle:
                                              const SystemUiOverlayStyle(
                                                  statusBarColor:
                                                      Colors.transparent,
                                                  statusBarIconBrightness:
                                                      Brightness.dark),
                                          toolbarHeight: 0),
                                      drawerScrimColor: const Color(0xFF000000)
                                          .withOpacity(.59),
                                      body: KeyedSubtree(
                                          key: ValueKey(
                                              context.locale.toString()),
                                          child: Orders(
                                              isHistory: AppCubit.get(context)
                                                          .accountType ==
                                                      3
                                                  ? true
                                                  : false))));
                            },
                            child: Container(
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF055C94)),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 14.h, horizontal: 6.w),
                                child: Center(
                                    child: CustomText(
                                        text: "عرض",
                                        googlefont: "inter",
                                        color: Colors.white,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w700)),
                              ),
                            ),
                          ),
                        ),
                      SizedBox(width: 5.w),
                      Column(
                        children: [
                          CustomText(
                              text: "أجرة التوصيل: ",
                              color: Colors.black.withOpacity(.8),
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500),
                          CustomText(
                              text: "${item.deliveryFee ?? "0"} دينار",
                              color: const Color(0xFFFF0000).withOpacity(.8),
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700),
                        ],
                      )
                    ],
                  ),
                  Container(
                    padding:
                        EdgeInsets.only(top: 20.h, right: 10.w, bottom: 10.w),
                    decoration: BoxDecoration(color: Colors.white, boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(.08),
                          offset: const Offset(0, 12),
                          blurRadius: 26,
                          spreadRadius: 0)
                    ]),
                  ),
                ],
              ),
            ),
            SizedBox(height: 50.h),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const CircleAvatar(
                radius: 28,
                backgroundColor: Colors.red,
                child: Icon(Icons.close, color: Colors.white, size: 30),
              ),
            )
          ],
        ),
      );
    },
  );
}

Future<bool> startDeliveryDialog(BuildContext context, {TrackingModel? item}) {
  final List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());
  final List<TextEditingController> controllers =
      List.generate(4, (_) => TextEditingController());
  return showDialog<bool>(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: ColorManager.white,
          insetPadding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18.r)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                            radius: 24.r,
                            backgroundColor: Colors.transparent,
                            child: Center(
                                child: CachedNetworkImage(
                                    errorWidget: (context, url, error) =>
                                        Center(child: Icon(Icons.error)),
                                    imageUrl: item!.order!.driver!.image ?? " ",
                                    fit: BoxFit.cover))),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: .38.sw,
                                    child: CustomText(
                                        maxLines: 3,
                                        text: item.order!.driver!.name ?? " ",
                                        fontWeight: FontWeight.w700,
                                        color: ColorManager.black2Color,
                                        fontSize: 16.sp),
                                  ),
                                  CustomText(
                                    text:
                                        "${item.order!.driver!.rating ?? "0"}⭐️",
                                    fontWeight: FontWeight.w600,
                                    color: ColorManager.brawnColor,
                                  )
                                ],
                              ),
                              item.order!.vehicleType == "car"
                                  ? Container(
                                      height: 45.h,
                                      width: 45.w,
                                      margin: EdgeInsets.symmetric(
                                          horizontal: 12.w),
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: const Color(0xFFFF1900))),
                                      child: Center(
                                          child: Image.asset(
                                              "assets/images/car.png")))
                                  : item.order!.vehicleType == "van"
                                      ? Container(
                                          height: 45.h,
                                          width: 45.w,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 12.w),
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.white,
                                              border: Border.all(
                                                  color:
                                                      const Color(0xFFFF1900),
                                                  width: 1.w)),
                                          child: Center(
                                            child: Image.asset(
                                                "assets/images/big_car.png"),
                                          ),
                                        )
                                      : item.order!.vehicleType == "scooter"
                                          ? Container(
                                              height: 45.h,
                                              width: 45.w,
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 12.w),
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: const Color(
                                                          0xFFFF1900),
                                                      width: 1.w)),
                                              child: Center(
                                                  child: Image.asset(
                                                      "assets/images/bisclet.png")),
                                            )
                                          : Container(
                                              height: 45.h,
                                              width: 70.w,
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 12.w),
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: const Color(
                                                          0xFFFF1900),
                                                      width: 1.w)),
                                              child: Center(
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Image.asset(
                                                        "assets/images/car.png"),
                                                    SizedBox(width: 3.w),
                                                    Image.asset(
                                                        "assets/images/bisclet.png"),
                                                  ],
                                                ),
                                              ),
                                            ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 10.h, horizontal: 5.w),
                      margin:
                          EdgeInsets.symmetric(vertical: 10.h, horizontal: 0.w),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: const Color(0xFFE4E4E4)),
                      child: Column(
                        children: [
                          Image.asset("assets/images/track.png",
                              height: 50.h, width: 1.sw, fit: BoxFit.cover),
                          SizedBox(height: 5.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomText(
                                    text:
                                        "${item.order!.addresses![0].deliveryCity!} , ${item.order!.addresses![0].deliveryArea!}",
                                    color: Colors.black.withOpacity(.8),
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400),
                                CustomText(
                                    text:
                                        "${item.order!.addresses![0].pickupCity!} , ${item.order!.addresses![0].pickupArea!}",
                                    color: Colors.black.withOpacity(.8),
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400)
                              ],
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Center(
                              child: Image.asset("assets/images/arrow.png",
                                  height: 30.h,
                                  width: .6.sw,
                                  color: ColorManager.black2Color,
                                  fit: BoxFit.cover)),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CustomText(
                                text: "قيمة الطرد: ",
                                color: Colors.black.withOpacity(.8),
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500),
                            CustomText(
                                text: "${(item.order!.price ?? "0")} دينار",
                                color: const Color(0xFFFF0000).withOpacity(.8),
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w700),
                          ],
                        ),
                        Row(
                          children: [
                            CustomText(
                                text: "أجرة التوصيل: ",
                                color: Colors.black.withOpacity(.8),
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500),
                            CustomText(
                                text: "${item.order!.deliveryFee ?? "0"} دينار",
                                color: const Color(0xFFFF0000).withOpacity(.8),
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w700),
                          ],
                        )
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.only(top: 20.h, right: 10.w, bottom: 10.w),
                      decoration:
                          BoxDecoration(color: Colors.white, boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(.08),
                            offset: const Offset(0, 12),
                            blurRadius: 26,
                            spreadRadius: 0)
                      ]),
                      child: Column(
                        children: [
                          CustomText(
                              text:
                                  "للبدء في التوصيل، يرجى إدخال الكود المكوّن من 4 أرقام لتأكيد استلام الطرد.",
                              color: Colors.black,
                              fontSize: 20.sp,
                              googlefont: "montserrat",
                              align: TextAlign.center,
                              fontWeight: FontWeight.w500),
                          SizedBox(height: 10.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: StatefulBuilder(
                                    builder: (context, setState) => Container(
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 10.w),
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10.w),
                                          decoration: BoxDecoration(
                                              color: ColorManager.blueColor,
                                              borderRadius:
                                                  BorderRadius.circular(20.r)),
                                          child: Center(
                                            child: Directionality(
                                              textDirection: TextDirection.ltr,
                                              child: Padding(
                                                padding: EdgeInsets.only(
                                                    bottom: 20.h),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children:
                                                      List.generate(4, (index) {
                                                    return Container(
                                                      width: 30.w,
                                                      height: 50.h,
                                                      decoration:
                                                          UnderlineTabIndicator(
                                                              borderSide:
                                                                  BorderSide(
                                                                      color: Colors
                                                                          .white,
                                                                      width:
                                                                          2.w)),
                                                      child: Center(
                                                          child:
                                                              RawKeyboardListener(
                                                        focusNode: FocusNode(),
                                                        onKey: (event) {
                                                          if (event.isKeyPressed(
                                                                  LogicalKeyboardKey
                                                                      .backspace) &&
                                                              controllers[index]
                                                                  .text
                                                                  .isEmpty &&
                                                              index > 0) {
                                                            FocusScope.of(
                                                                    context)
                                                                .requestFocus(
                                                                    focusNodes[
                                                                        index -
                                                                            1]);
                                                          }
                                                        },
                                                        child: TextField(
                                                          controller:
                                                              controllers[
                                                                  index],
                                                          focusNode:
                                                              focusNodes[index],
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .digitsOnly
                                                          ],
                                                          textAlign:
                                                              TextAlign.center,
                                                          cursorColor:
                                                              Colors.white,
                                                          maxLength: 1,
                                                          style: GoogleFonts
                                                              .montserrat(
                                                            fontSize: 15.sp,
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                          decoration:
                                                              InputDecoration(
                                                            counterText: "",
                                                            contentPadding:
                                                                EdgeInsets
                                                                    .symmetric(
                                                                        vertical:
                                                                            10.h),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  const BorderSide(
                                                                      color: Colors
                                                                          .transparent),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12.r),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  const BorderSide(
                                                                      color: Colors
                                                                          .transparent),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12.r),
                                                            ),
                                                          ),
                                                          onChanged: (value) {
                                                            if (value
                                                                .isNotEmpty) {
                                                              if (index <
                                                                  focusNodes
                                                                          .length -
                                                                      1) {
                                                                FocusScope.of(
                                                                        context)
                                                                    .requestFocus(
                                                                        focusNodes[index +
                                                                            1]);
                                                              } else {
                                                                focusNodes[
                                                                        index]
                                                                    .unfocus();
                                                              }
                                                            }
                                                          },
                                                        ),
                                                      )),
                                                    );
                                                  }),
                                                ),
                                              ),
                                            ),
                                          ),
                                        )),
                              ),
                              BlocConsumer<TrackOrderCubit, TrackOrderState>(
                                builder: (context, state) {
                                  String enteredCode = controllers
                                      .map((controller) => controller.text)
                                      .join();

                                  return state is ConfirmPickupLoading
                                      ? Center(
                                          child: CircularProgressIndicator(
                                              color: ColorManager.blueColor))
                                      : CustomButton(
                                          text: "إبدا",
                                          width: .2.sw,
                                          onTap: () {
                                            TrackOrderCubit.get(context)
                                                .confirmPickup(item.order!.id,
                                                    enteredCode, context);
                                          },
                                          borderRadius: 20.r,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 10.w, vertical: 5.h),
                                        );
                                },
                                listener: (context, state) {},
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).then((value) => value ?? false);
}

void rateDialog(BuildContext context, id) {
  final TextEditingController controller = TextEditingController(text: "4");
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: ColorManager.white,
        insetPadding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18.r)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomText(
                      text:
                          "كيف كانت تجربتك مع الكابتن؟\nشاركنا رأيك لتحسين الخدمة",
                      color: Colors.black,
                      align: TextAlign.center,
                      fontWeight: FontWeight.w700,
                      fontSize: 24.sp),
                  SizedBox(height: 20.h),
                  StatefulBuilder(
                      builder: (context, setState) => Center(
                            child: RatingBar.builder(
                              initialRating: 4,
                              minRating: 1,
                              direction: Axis.horizontal,
                              allowHalfRating: false,
                              itemCount: 5,
                              itemPadding:
                                  EdgeInsets.symmetric(horizontal: 4.0),
                              itemBuilder: (context, _) =>
                                  Icon(Icons.star, color: Colors.amber),
                              onRatingUpdate: (rating) {
                                setState(() {
                                  controller.text =
                                      rating.toString().replaceAll(".0", "");
                                });
                              },
                            ),
                          )),
                  SizedBox(height: 20.h),
                  CustomButton(
                    text: "تقييم",
                    width: .6.sw,
                    onTap: () async {
                      await OrdersCubit.get(context).rate(
                          id, int.parse(controller.text.toString()), context);
                      MagicRouter.pop();
                      MagicRouter.pop();
                    },
                    borderRadius: 20.r,
                    margin:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}
