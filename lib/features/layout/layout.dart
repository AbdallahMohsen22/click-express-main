import 'package:click_express/core/app_images/app_images.dart';
import 'package:click_express/features/orders/cubit/orders_cubit.dart';
import 'package:click_express/features/track_order/view.dart';
import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/color_manager/color_manager.dart';
import '../../core/const/const.dart';
import '../home/view.dart';
import '../notification/view.dart';
import '../orders/view.dart';
import '../setting/view.dart';
import 'cubit/app_cubit.dart';

// ignore: must_be_immutable
class AppLayout extends StatefulWidget {
  const AppLayout({super.key});

  @override
  State<AppLayout> createState() => _AppLayoutState();
}

class _AppLayoutState extends State<AppLayout> {
  @override
  void initState() {
    AppCubit.get(context).setType(type);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          extendBody: AppCubit.get(context).currentIndex == 2 ? true : false,
          extendBodyBehindAppBar:
              AppCubit.get(context).currentIndex == 2 ? true : false,
          backgroundColor: const Color(0xFFFAFAFA),
          appBar: AppBar(
              elevation: 0,
              surfaceTintColor: Colors.transparent,
              scrolledUnderElevation: 0,
              backgroundColor: AppCubit.get(context).currentIndex == 0 ||
                      AppCubit.get(context).currentIndex == 1
                  ? const Color(0xFF4B90BC)
                  : AppCubit.get(context).currentIndex == 2
                      ? Colors.transparent
                      : AppCubit.get(context).currentIndex == 4
                          ? const Color(0xFFFAFAFA)
                          : const Color(0xFF4B90BC),
              systemOverlayStyle: const SystemUiOverlayStyle(
                  statusBarColor: Colors.transparent,
                  statusBarIconBrightness: Brightness.dark),
              toolbarHeight: 0),
          drawerScrimColor: const Color(0xFF000000).withOpacity(.59),
          body: KeyedSubtree(
              key: ValueKey(context.locale.toString()),
              child: AppCubit.get(context).currentIndex == 0
                  ? const Home()
                  : AppCubit.get(context).currentIndex == 1
                      ? const Orders(isHistory: false)
                      : AppCubit.get(context).currentIndex == 2
                          ? TrackingMapScreen(key: ValueKey('tracking_map'))
                          : AppCubit.get(context).currentIndex == 3
                              ? const Notifications()
                              : AppCubit.get(context).currentIndex == 4
                                  ? const Profile()
                                  : const SizedBox()),
          floatingActionButton: const SizedBox(),
          bottomNavigationBar: Directionality(
            textDirection: TextDirection.ltr,
            child: Stack(
              alignment: AlignmentDirectional.topCenter,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 25.h),
                  child: SizedBox(
                    height: 75.h,
                    child: ClipRRect(
                      child: BottomNavigationBar(
                        onTap: (index) {
                          AppCubit.get(context).changeBottom(index);
                        },
                        unselectedItemColor: Colors.white,
                        selectedItemColor: ColorManager.primaryColor,
                        currentIndex: AppCubit.get(context).currentIndex,
                        showSelectedLabels: false,
                        selectedLabelStyle: const TextStyle(fontSize: 0),
                        showUnselectedLabels: false,
                        type: BottomNavigationBarType.fixed,
                        backgroundColor: const Color(0xFF4B90BC),iconSize: 50.h,
                        items: [
                          BottomNavigationBarItem(
                              label: " ",
                              icon: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Image.asset("assets/images/home.png",
                                      width: 60.w, height: 60.h, fit: BoxFit.contain
                                      // color: AppCubit.get(context).currentIndex == 0
                                      //     ? ColorManager.primaryColor
                                      //     : Colors.white
                                      ),
                                ],
                              )),
                          BottomNavigationBarItem(
                              label: " ",
                              icon: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Image.asset(
                                      AppCubit.get(context).accountType == 3
                                          ? "assets/images/order_captain.png"
                                          : "assets/images/my_orders.png",
                                      width: 50.w,
                                      height: 50.h,
                                      fit: BoxFit.contain),
                                ],
                              )),
                          const BottomNavigationBarItem(
                              label: " ", icon: SizedBox()),
                          BottomNavigationBarItem(
                              label: " ",
                              icon: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Image.asset("assets/images/noti.png",
                                      width: 50.w,
                                      height: 50.h,
                                      fit: BoxFit.contain),
                                ],
                              )),
                          BottomNavigationBarItem(
                            label: " ",
                            icon: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Image.asset("assets/images/setting1.png",
                                    width: 50.w,
                                    height: 50.h,
                                    fit: BoxFit.contain),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    OrdersCubit.get(context).activeOrder = null;
                    AppCubit.get(context).changeBottom(2);
                  },
                  child: Container(
                    height: 80.h,
                    width: 80.w,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        // border: Border.all(
                        //     color: AppCubit.get(context).currentIndex == 2
                        //         ? const Color(0xFF1DCEBA)
                        //         : Colors.white,
                        //     width: 4.w),
                        color: const Color((0xFFDBD2D2))),
                    child: Center(
                      child: Image.asset(
                        AppImages.logo2,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
