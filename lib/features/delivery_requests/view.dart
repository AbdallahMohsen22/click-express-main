import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:click_express/core/color_manager/color_manager.dart';
import 'package:click_express/features/delivery_requests/cubit/delivery_requests_cubit.dart';
import 'package:click_express/features/delivery_requests/units/show_order_dialog.dart';
import 'package:click_express/features/home/view.dart';
import 'package:click_express/features/layout/cubit/app_cubit.dart';
import 'package:click_express/features/layout/layout.dart';
import 'package:click_express/features/orders/view.dart';
import 'package:click_express/widgets/custom_drop_down.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../../core/const/const.dart';
import '../../core/data/local/cacheHelper.dart';
import '../../core/keys/keys.dart';
import '../../core/models/delivery_requests_model.dart';
import '../../core/router/router.dart';
import '../orders/cubit/orders_cubit.dart';
import '../setting/view.dart';
part 'units/requests_details.dart';
part 'units/body.dart';
part 'units/order_list.dart';

class DeliveryRequests extends StatefulWidget {
  const DeliveryRequests({super.key});

  @override
  State<DeliveryRequests> createState() => _DeliveryRequestsState();
}

class _DeliveryRequestsState extends State<DeliveryRequests> {
  @override
  void initState() {
    DeliveryRequestsCubit.get(context).getDeliveryRequests();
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
        body: SafeArea(
          child: Column(
            children: [
              TapBar(
                  arrow: IconButton(
                      onPressed: () {
                        MagicRouter.navigateAndPopAll(AppLayout());
                      },
                      icon: Icon(Icons.arrow_back_outlined,
                          color: Colors.white, size: 35.w)),
                  widgetCenter: CustomText(
                      text: "طلبات التوصيل",
                      color: Colors.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700)),
              SizedBox(height: 20.h),
              Expanded(child: Body())
            ],
          ),
        ));
  }
}
