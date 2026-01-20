import 'package:click_express/features/orders/cubit/orders_cubit.dart';
import 'package:click_express/features/support/cubit/support_cubit.dart';
import 'package:click_express/widgets/custom_app_bar.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/models/reposts_model.dart';
import '../layout/cubit/app_cubit.dart';
import '../track_order/view.dart';

class Reports extends StatefulWidget {
  const Reports({super.key});

  @override
  State<Reports> createState() => _ReportsState();
}

class _ReportsState extends State<Reports> {
  @override
  void initState() {
    SupportCubit.get(context).getReports(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        backgroundColor: const Color(0xFFFAFAFA),
        appBar: AppBar(
            elevation: 0,
            backgroundColor: const Color(0xFF4B90BC),
            systemOverlayStyle: const SystemUiOverlayStyle(
                statusBarColor: Colors.transparent,
                statusBarIconBrightness: Brightness.dark),
            leading: const SizedBox(),
            toolbarHeight: 0),
        body: BlocConsumer<SupportCubit, SupportState>(
          listener: (context, state) {},
          builder: (context, state) {
            var reports =
                context.watch<SupportCubit>().getReportsModel ?? ReportsModel();
            return SafeArea(
              child: Column(
                children: [
                  const CustomAppBar(text: "التقارير"),
                  SizedBox(height: 20.h),
                  Expanded(
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.only(start: 20.w, end: 20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                              text: AppCubit.get(context).accountType == 3
                                  ? "📊 تقارير السائق"
                                  : "إحصائيات نشاطك",
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w900),
                          SizedBox(height: 10.h),
                          if (AppCubit.get(context).accountType == 3)
                            CustomText(
                                text: "💰 ملخص الأرباح",
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w900),
                          Container(
                            color: const Color(0xFFF6F6F6),
                            child: AppCubit.get(context).accountType == 3
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10.h),
                                      _buildRow(
                                          "📦 اليوم: ",
                                          "${reports.data != null ? reports.data!.earnings!.today ?? "0" : "0"} دينار",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                      _buildRow(
                                          "🕒 هذا الأسبوع: ",
                                          "${reports.data != null ? reports.data!.earnings!.thisWeek ?? "0" : "0"} دينار",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                      _buildRow(
                                          "💬 هذا الشهر: ",
                                          "${reports.data != null ? reports.data!.earnings!.thisMonth ?? "0" : "0"} دينار",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                      _buildRow(
                                          "📝إجمالي الأرباح: ",
                                          "${reports.data != null ? reports.data!.driver!.totalEarnings ?? "0" : "0"} رحلة دينار",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                    ],
                                  )
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildRow(
                                          "📦 عدد الطلبات المكتملة:",
                                          "${reports.data != null ? reports.data!.completedOrders ?? "0" : "0"} طلب",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                      _buildRow(
                                          "آخر طلب تم توصيله:",
                                          reports.data != null
                                              ? reports.data!
                                                      .lastOrderDeliveredDate ??
                                                  "-----"
                                              : "-----",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                      _buildRow(
                                          "💬 تقييماتك للسائقين:",
                                          "${reports.data != null ? reports.data!.driversRating ?? "0" : "0"} / 5",
                                          "⭐"),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                    ],
                                  ),
                          ),
                          SizedBox(height: 20.h),
                          CustomText(
                              text: AppCubit.get(context).accountType == 3
                                  ? "📦 عدد الرحلات المكتملة"
                                  : "ملخص نشاطك",
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w900),
                          SizedBox(height: 10.h),
                          Container(
                            color: const Color(0xFFF6F6F6),
                            child: AppCubit.get(context).accountType == 3
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10.h),
                                      _buildRow(
                                          "📦 اليوم: ",
                                          "${reports.data != null ? reports.data!.completedRides!.today ?? "0" : "0"} رحله",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                      _buildRow(
                                          "🕒 هذا الأسبوع: ",
                                          "${reports.data != null ? reports.data!.completedRides!.thisWeek ?? "0" : "0"} رحله",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                      _buildRow(
                                          "💬 هذا الشهر: ",
                                          "${reports.data != null ? reports.data!.completedRides!.thisMonth ?? "0" : "0"} رحله",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                      _buildRow(
                                          "📝إجمالي الأرباح: ",
                                          " ${reports.data != null ? reports.data!.driver!.totalRides ?? "0" : "0"} رحله",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                    ],
                                  )
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildRow(
                                          "🔄 طلبات تم إلغاؤها:",
                                          "${reports.data != null ? reports.data!.canceledOrders ?? "0" : "0"}",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                      _buildRow(
                                          "⏳ طلبات قيد الانتظار:",
                                          "${reports.data != null ? reports.data!.pendingOrders ?? "0" : "0"}",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                      _buildRow(
                                          "⭐ تم تقييم ${reports.data != null ? reports.data!.reviewsCount ?? "0" : "0"}",
                                          "",
                                          ""),
                                      Divider(
                                          height: 8.h,
                                          color: const Color(0xFF707070)
                                              .withOpacity(.3)),
                                    ],
                                  ),
                          ),
                          if (AppCubit.get(context).accountType == 2)
                            Padding(
                              padding: EdgeInsets.only(top: 10.h),
                              child: Row(
                                children: [
                                  CustomText(
                                      text:
                                          "طلب تصفير الطلبات المنجزة وسحب العمولة  ",
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w900),
                                  InkWell(
                                    onTap: () {
                                      showDialog(
                                          context: context,
                                          builder: (context) => ChangeDialog(
                                                text:
                                                    "هل ترغب بإرسال\nتصفير الطلبات؟",
                                                onTap: () {
                                                  OrdersCubit.get(context)
                                                      .settlementRequest(
                                                          context);
                                                },
                                              ));
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8.h, horizontal: 10.w),
                                      decoration: BoxDecoration(
                                          color: const Color(0xFF4B90BC),
                                          borderRadius:
                                              BorderRadius.circular(20.r)),
                                      child: Center(
                                          child: CustomText(
                                              text: "طلب تصفير",
                                              color: Colors.white,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700)),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          SizedBox(height: 40.h),
                          if (AppCubit.get(context).accountType != 3)
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 30.h, horizontal: 15.w),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.black.withOpacity(.08),
                                        offset: const Offset(0, 12),
                                        blurRadius: 26)
                                  ],
                                  borderRadius: BorderRadius.circular(18.r)),
                              child: CustomText(
                                  text:
                                      "📌 نصيحة: راجع سجل الطلبات لتفاصيل كل عملية، وقيّم الكباتن لتحسين تجربتك.",
                                  fontSize: 16.sp,
                                  googlefont: "montserrat",
                                  fontWeight: FontWeight.w400),
                            )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ));
  }

  Widget _buildRow(String title, String value, String icon) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h, top: 10.h),
      child: Row(
        children: [
          CustomText(
              text: title,
              fontSize: 13.sp,
              googlefont: "montserrat",
              fontWeight: title == "⭐ تم تقييم 10 من أصل 12 طلبًا"
                  ? FontWeight.w500
                  : FontWeight.w900),
          SizedBox(width: 6.w),
          CustomText(
              text: icon,
              googlefont: "montserrat",
              fontSize: 13.sp,
              fontWeight: FontWeight.w400),
          if (value.isNotEmpty)
            Expanded(
              child: CustomText(
                  text: value,
                  googlefont: "inter",
                  fontSize: 13.sp,
                  color: Colors.black54),
            ),
        ],
      ),
    );
  }
}
