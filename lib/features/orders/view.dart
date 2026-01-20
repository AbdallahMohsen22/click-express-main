import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:click_express/core/models/orders_model.dart';
import 'package:click_express/core/router/router.dart';
import 'package:click_express/features/auth/cubit/auth_cubit.dart';
import 'package:click_express/features/delivery_requests/units/show_order_dialog.dart';
import 'package:click_express/features/layout/cubit/app_cubit.dart';
import 'package:click_express/features/layout/layout.dart';
import 'package:click_express/features/support/cubit/support_cubit.dart';
import 'package:click_express/features/support/view.dart';
import 'package:click_express/widgets/custom_app_bar.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/color_manager/color_manager.dart';
import '../../core/const/const.dart';
import '../../core/models/orders_history.dart';
import '../../widgets/custom_button.dart';
import '../setting/view.dart';
import 'cubit/orders_cubit.dart';
part 'units/delivered.dart';
part 'units/create_order.dart';
part 'units/cancelled_waiting.dart';
part 'units/delivery.dart';
part 'units/tab_bar.dart';

class Orders extends StatefulWidget {
  const Orders({super.key, this.isHistory});
  final bool? isHistory;

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  String privateChannel = "";
  late final PusherService pusher;
  @override
  void initState() {
    widget.isHistory!
        ? OrdersCubit.get(context).getOrdersHistory()
        : OrdersCubit.get(context).getOrders();
    WidgetsBinding.instance.addObserver(this);
    pusher = PusherService.instance;
    _listenToPusher();
    super.initState();
  }

  void _listenToPusher() async {
    privateChannel = !widget.isHistory!
        ? "private-user-orders.${AuthCubit.get(context).getUserDataModel!.data!.id}"
        : "private-driver-orders.${AuthCubit.get(context).getUserDataModel!.data!.id}";
    pusher.bearerToken = token;
    await pusher.connect();
    await pusher.subscribe(privateChannel, (eventName, data) {
      // print("statusssssssssssssssssssss");
      // if (eventName == "user.order.status.changed" ||
      //     eventName == "driver.order.status.changed") {
      //   OrdersCubit.get(navigatorKey.currentContext)
      //       .changeOrderStatus("status");
      // }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (privateChannel.isNotEmpty) {
      pusher.unsubscribe(privateChannel);
      privateChannel = "";
    }

    super.dispose();
  }

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      if (privateChannel.isEmpty) return;

      print("🔄 App resumed → reconnect Pusher");

      await pusher.disconnect(); // مهم جدًا
      await pusher.connect();
      privateChannel = !widget.isHistory!
          ? "private-user-orders.${AuthCubit.get(context).getUserDataModel!.data!.id}"
          : "private-driver-orders.${AuthCubit.get(context).getUserDataModel!.data!.id}";
      await pusher.subscribe(privateChannel, (eventName, data) {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // if (privateChannel.isNotEmpty) {
        //   pusher.unsubscribe(privateChannel);
        //   privateChannel = "";
        // }
        AppCubit.get(context).currentIndex = 0;
        MagicRouter.navigateAndPopAll(const AppLayout());
        return true;
      },
      child: BlocConsumer<OrdersCubit, OrdersState>(
        listener: (context, state) {
          if (state is ChangeOrderStatus &&
              (state.event == "user.order.status.changed" ||
                  state.event == "driver.order.status.changed")) {
            // print("state.event");
            // print(state.event);
            widget.isHistory!
                ? OrdersCubit.get(context).getOrdersHistory()
                : OrdersCubit.get(context).getOrders();
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              CustomAppBar(
                  text: widget.isHistory!
                      ? "سجل الطلبات"
                      : (AppCubit.get(context).accountType == 3
                          ? "الطلبات المنشأه من الكابتن"
                          : "الطلبات"),
                  isIcon: widget.isHistory!,
                  onPressed: () {
                    AppCubit.get(context).currentIndex = 0;
                    MagicRouter.navigateAndPopAll(const AppLayout());
                  },
                  top: widget.isHistory! ? 20.h : 0),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: 20.w, left: 20.w, top: 16.h),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                              margin: EdgeInsetsDirectional.only(end: 5.w),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: const Color(0xFFE70104),
                                      width: 6.w)),
                              height: 20.h,
                              width: 20.w),
                          Expanded(
                              child: CustomText(
                                  text: widget.isHistory!
                                      ? "يُرجى قراءة الملاحظة بعناية والالتزام بها أثناء عملية\nالتوصيل، فهي جزء أساسي من الطلب"
                                      : "اذا لم يتم حجز طلبك من قبل اي كابتن يرجى تغير\n اجور التوصيل",
                                  color: Colors.black,
                                  fontSize: 15.sp,
                                  maxLines: 5,
                                  fontWeight: FontWeight.w500))
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          InkWell(
                              onTap: () {
                                widget.isHistory!
                                    ? OrdersCubit.get(context)
                                        .getOrdersHistory()
                                    : OrdersCubit.get(context).getOrders();
                              },
                              child: CustomText(
                                  text: "تحديث",
                                  color: ColorManager.blueColor,
                                  decorationColor: ColorManager.blueColor,
                                  textDecoration: TextDecoration.underline,
                                  fontSize: 18.sp,
                                  maxLines: 5,
                                  fontWeight: FontWeight.w500)),
                        ],
                      ),
                      TabBarOrders(
                          isHistory: widget.isHistory,
                          pusher: pusher,
                          privateChannel: privateChannel)
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
