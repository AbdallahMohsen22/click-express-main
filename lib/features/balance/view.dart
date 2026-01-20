import 'package:click_express/core/color_manager/color_manager.dart';
import 'package:click_express/core/models/balance_model.dart';
import 'package:click_express/widgets/custom_app_bar.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../support/cubit/support_cubit.dart';
import 'cubit/balance_cubit.dart';

class Balance extends StatefulWidget {
  const Balance({super.key});

  @override
  State<Balance> createState() => _BalanceState();
}

class _BalanceState extends State<Balance> {
  @override
  void initState() {
    BalanceCubit.get(context).getBalance();
    SupportCubit.get(context).getSupport();
    super.initState();
  }

  int? selectedPackageIndex;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BalanceCubit, BalanceState>(
      listener: (context, state) {},
      builder: (context, state) {
        final supportCubit = context.watch<SupportCubit>();
        final data = supportCubit.getSupportModel;
        var balance =
            context.watch<BalanceCubit>().getBalanceModel ?? BalanceModel();
        final monthlySub = balance.data?.monthlySubscription;
        final packageSub = balance.data?.packageSubscription;

        final packages = balance.data?.options?.packages;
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
            body: SafeArea(
              child: Column(
                children: [
                  const CustomAppBar(text: "شحن الرصيد"),
                  SizedBox(height: 20.h),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.only(start: 20.w, end: 20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                                text: "💳 الاشتراك الشهري",
                                googlefont: "montserrat",
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w900),
                            SizedBox(height: 20.h),
                            Container(
                              color: const Color(0xFFF6F6F6),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildRow(
                                      "🗓️ تاريخ التجديد القادم: ${monthlySub?.renewalDate ?? "------"}",
                                      "",
                                      ""),
                                  Divider(
                                      height: 8.h,
                                      color: const Color(0xFF707070)
                                          .withOpacity(.3)),
                                  _buildRow(
                                      "💵 سعر الاشتراك الشهري: ${monthlySub?.price ?? "----"}",
                                      "",
                                      ""),
                                  Divider(
                                      height: 8.h,
                                      color: const Color(0xFF707070)
                                          .withOpacity(.3))
                                ],
                              ),
                            ),
                            SizedBox(height: 20.h),
                            CustomText(
                                text:
                                    "🚗 رحلاتك المتبقية: ${packageSub?.remainingRides ?? "--"} من اخر حزمه مضافه ${packageSub?.totalRides ?? "--"}",
                                googlefont: "montserrat",
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w900),
                            SizedBox(height: 10.h),
                            CustomText(
                                text:
                                    "فتره صلاحيه الحزمه: ${packageSub?.renewalDate ?? "--"}",
                                googlefont: "montserrat",
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600),
                            SizedBox(height: 10.h),
                            CustomText(
                                text: packageSub?.note ?? "--",
                                googlefont: "montserrat",
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w500),
                            SizedBox(height: 20.h),
                            CustomText(
                                text: "💰 خيارات شحن الرصيد الشهري:",
                                googlefont: "montserrat",
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w900),
                            SizedBox(height: 20.h),
                            SizedBox(
                              height: 120.h,
                              child: packages == null || packages.isEmpty
                                  ? Center(
                                      child: CustomText(
                                          text: "لا توجد باقات متاحة حاليًا",
                                          fontSize: 17.sp,
                                          fontWeight: FontWeight.w700,
                                          color: ColorManager.blueColor))
                                  : ListView.builder(
                                      itemCount: packages.length,
                                      padding: EdgeInsets.zero,
                                      scrollDirection: Axis.horizontal,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        final price = packages[index]
                                            .price!
                                            .split(" ")[0]
                                            .toString();
                                        final rides = packages[index]
                                            .ridesCount!
                                            .split(" ")[0]
                                            .toString();
                                        final isSelected =
                                            selectedPackageIndex == index;
                                        return _cardBalance(
                                          price,
                                          rides,
                                          isSelected,
                                          () {
                                            setState(() {
                                              selectedPackageIndex = index;
                                              if (data != null) {
                                                launchUrlCustom(
                                                    "https://wa.me/${data.data!.publicPhone}");
                                              }
                                            });
                                          },
                                        );
                                      },
                                    ),
                            ),
                            SizedBox(height: 20.h)
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ));
      },
    );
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
              fontWeight: FontWeight.w900),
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

  Widget _cardBalance(
      String price, String journey, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsetsDirectional.only(end: 10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: AlignmentDirectional.topCenter,
              children: [
                Container(
                  width: 80.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: isSelected
                        ? const Color(0xFF4B90BC).withOpacity(0.15)
                        : Colors.transparent,
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF4B90BC)
                          : Colors.grey.shade300,
                      width: 2.w,
                    ),
                  ),
                  child: Image.asset("assets/images/card_balance.png",
                      width: 80.w),
                ),
                PositionedDirectional(
                  top: 10,
                  child: Container(
                    height: 22.h,
                    width: 22.w,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: ColorManager.redColor),
                    child: Center(
                        child: FittedBox(
                      child: CustomText(
                          text: journey,
                          googlefont: "montserrat",
                          fontSize: 14.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    )),
                  ),
                )
              ],
            ),
            CustomText(
                text: " $price دينار = $journey رحلات ",
                googlefont: "montserrat",
                fontSize: 12.sp,
                fontWeight: FontWeight.w700),
          ],
        ),
      ),
    );
  }
}
