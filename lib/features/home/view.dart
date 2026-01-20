import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:click_express/core/router/router.dart';
import 'package:click_express/features/auth/cubit/auth_cubit.dart';
import 'package:click_express/features/delivery_requests/cubit/delivery_requests_cubit.dart';
import 'package:click_express/features/layout/cubit/app_cubit.dart';
import 'package:click_express/features/layout/layout.dart';
import 'package:click_express/features/setting/view.dart';
import 'package:click_express/features/support/cubit/support_cubit.dart';
import 'package:click_express/features/support/view.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../core/color_manager/color_manager.dart';
import '../../core/models/ads.dart';
import '../../core/models/delivery_requests_model.dart';
import '../../core/models/user_profile.dart';
import '../balance/view.dart';
import '../delivery_requests/view.dart';
import '../orders/view.dart';
import '../reports/view.dart';
part 'units/tap_bar.dart';
part 'units/grid_body.dart';
part 'units/offer.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    AuthCubit.get(context).getUserData();
    if (AppCubit.get(context).accountType == 3) {
      DeliveryRequestsCubit.get(context).getDeliveryRequests();
    }
    SupportCubit.get(context).getAds();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TapBar(onTap: () {
          AppCubit.get(context).currentIndex = 4;
          MagicRouter.navigateAndPopAll(AppLayout());
        }),
        Expanded(
            child: SingleChildScrollView(
          child: Column(
            children: [
              GridBody(),
              BlocConsumer<SupportCubit, SupportState>(
                listener: (context, state) {},
                builder: (context, state) {
                  return state is GetAdsSuccess
                      ? FoodOfferCard(getAdsModel: state.data)
                      : SupportCubit.get(context).getAdsModel != null
                          ? FoodOfferCard(
                              getAdsModel:
                                  SupportCubit.get(context).getAdsModel)
                          : Skeletonizer(enabled: true, child: FoodOfferCard());
                },
              )
            ],
          ),
        )),
      ],
    );
  }
}
