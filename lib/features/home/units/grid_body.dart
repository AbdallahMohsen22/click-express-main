part of '../view.dart';

class GridBody extends StatelessWidget {
  GridBody({super.key});
  final assets = [
    "assets/images/order.png",
    "assets/images/setting.png",
    "assets/images/my_orders.png",
    "assets/images/noti.png",
    "assets/images/reports.png",
    "assets/images/support.png",
  ];
  final titles = [
    "انشاء طلب",
    "الملف الشخصي",
    "سجل الطلبات",
    "الاشعارات",
    "التقارير",
    "الدعم الفني"
  ];
  //captains
  final assetsCaptain = [
    "assets/images/delivery_req.png",
    "assets/images/setting.png",
    "assets/images/my_orders.png",
    "assets/images/noti.png",
    "assets/images/order.png",
    "assets/images/balance.png",
    "assets/images/reports.png",
    "assets/images/support.png"
  ];
  final titlesCaptain = [
    "طلبات التوصيل",
    "الملف الشخصي",
    "سجل الطلبات",
    "الاشعارات",
    "انشاء طلب",
    "شحن الرصيد",
    "التقارير",
    "الدعم الفني"
  ];
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      itemCount: AppCubit.get(context).accountType == 3
          ? titlesCaptain.length
          : titles.length,
      padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 10.h),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisExtent: 100.h,
          crossAxisCount: 2,
          crossAxisSpacing: 25.w,
          mainAxisSpacing: 10.h),
      itemBuilder: (context, index) {
        return CustomItem(
            text: AppCubit.get(context).accountType == 3
                ? titlesCaptain[index]
                : titles[index],
            asset: AppCubit.get(context).accountType == 3
                ? assetsCaptain[index]
                : assets[index],
            onTap: AppCubit.get(context).accountType == 3
                ? () {
                    index == 0
                        ? MagicRouter.navigateTo(
                            context, const DeliveryRequests())
                        : index == 1
                            ? {
                                AppCubit.get(context).currentIndex = 4,
                                MagicRouter.navigateTo(
                                    context, const AppLayout())
                              }
                            : index == 2
                                ? {
                                    AppCubit.get(context).currentIndex = 1,
                                    MagicRouter.navigateTo(
                                        context,
                                        Scaffold(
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
                                                        statusBarColor:
                                                            Colors.transparent,
                                                        statusBarIconBrightness:
                                                            Brightness.dark),
                                                toolbarHeight: 0),
                                            drawerScrimColor:
                                                const Color(0xFF000000)
                                                    .withOpacity(.59),
                                            body: KeyedSubtree(
                                                key: ValueKey(
                                                    context.locale.toString()),
                                                child: const Orders(
                                                    isHistory: true))))
                                  }
                                : index == 3
                                    ? {
                                        AppCubit.get(context).currentIndex = 3,
                                        MagicRouter.navigateTo(
                                            context, const AppLayout())
                                      }
                                    : index == 4
                                        ? {
                                            AppCubit.get(context).price = "",
                                            AppCubit.get(context)
                                                .priceController
                                                .text = "",
                                            // AppCubit.get(context).accountType ==
                                            //             3 ||
                                            //         AppCubit.get(context)
                                            //                 .accountType ==
                                            //             2     ?
                                            {
                                              AppCubit.get(context)
                                                  .priceController
                                                  .clear(),
                                              MagicRouter.navigateTo(
                                                  context, const CreateOrder())
                                            }
                                            // : choseDialog(context)
                                          }
                                        : index == 5
                                            ? MagicRouter.navigateTo(
                                                context, const Balance())
                                            : index == 6
                                                ? MagicRouter.navigateTo(
                                                    context, const Reports())
                                                : index == 7
                                                    ? MagicRouter.navigateTo(
                                                        context,
                                                        const Support())
                                                    : "";
                  }
                : () {
                    index == 0
                        ? {
                            AppCubit.get(context).price = "",
                            AppCubit.get(context).priceController.text = "",
                            // AppCubit.get(context).accountType == 3 ||
                            //         AppCubit.get(context).accountType == 2 ?
                            {
                              AppCubit.get(context).priceController.clear(),
                              MagicRouter.navigateTo(
                                  context, const CreateOrder())
                            }
                            // : choseDialog(context)
                          }
                        : index == 1
                            ? {
                                AppCubit.get(context).currentIndex = 4,
                                MagicRouter.navigateTo(
                                    context, const AppLayout())
                              }
                            : index == 2
                                ? {
                                    AppCubit.get(context).currentIndex = 1,
                                    MagicRouter.navigateTo(
                                        context, const AppLayout())
                                  }
                                : index == 3
                                    ? {
                                        AppCubit.get(context).currentIndex = 3,
                                        MagicRouter.navigateTo(
                                            context, const AppLayout())
                                      }
                                    : index == 5
                                        ? MagicRouter.navigateTo(
                                            context, const Support())
                                        : index == 4
                                            ? MagicRouter.navigateTo(
                                                context, const Reports())
                                            : "";
                  });
      },
    );
  }
}

class CustomItem extends StatelessWidget {
  const CustomItem({super.key, this.asset, this.text, this.onTap});
  final String? asset;
  final String? text;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.r),
            boxShadow: [
              BoxShadow(
                  color: const Color(0xFF000000).withOpacity(.05),
                  offset: const Offset(0, 24),
                  blurRadius: 24,
                  spreadRadius: 0)
            ],
            color: Colors.white),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BlocConsumer<DeliveryRequestsCubit, DeliveryRequestsState>(
                listener: (context, state) {},
                builder: (context, state) {
                  final deliveryCubit = context.watch<DeliveryRequestsCubit>();
                  final delivery = deliveryCubit.getDeliveryRequestsModel ??
                      DeliveryRequestsModel();
                  return BlocConsumer<AuthCubit, AuthState>(
                    listener: (context, state) {},
                    builder: (context, state) {
                      final authCubit = context.watch<AuthCubit>();
                      final profile =
                          authCubit.getUserDataModel ?? UserProfile();
                      return text.toString() == "الاشعارات"
                          ? Stack(
                              alignment: AlignmentDirectional.topStart,
                              children: [
                                Image.asset(asset!,
                                    height: 70.h,
                                    width: 70.w,
                                    fit: BoxFit.cover),
                                PositionedDirectional(
                                    start: 5,
                                    top: 5,
                                    child: Container(
                                      height: 20.h,
                                      width: 20.w,
                                      decoration: BoxDecoration(
                                          color: (profile.data != null
                                              ? (profile.data!
                                                          .number_of_notification
                                                          .toString() ==
                                                      "0")
                                                  ? Colors.transparent
                                                  : Colors.red
                                              : Colors.transparent),
                                          shape: BoxShape.circle),
                                      child: Center(
                                        child: CustomText(
                                            text: profile.data != null
                                                ? (profile.data!
                                                            .number_of_notification
                                                            .toString() ==
                                                        "0"
                                                    ? ''
                                                    : profile.data!
                                                        .number_of_notification
                                                        .toString())
                                                : " ",
                                            color: Colors.white,
                                            fontSize: 10.sp),
                                      ),
                                    ))
                              ],
                            )
                          : text.toString() == "طلبات التوصيل"
                              ? Stack(
                                  alignment: AlignmentDirectional.topStart,
                                  children: [
                                    Image.asset(asset!,
                                        height: 70.h,
                                        width: 70.w,
                                        fit: BoxFit.cover),
                                    PositionedDirectional(
                                        start: 5,
                                        top: 5,
                                        child: Container(
                                          height: 20.h,
                                          width: 20.w,
                                          decoration: BoxDecoration(
                                              color: (delivery.data != null
                                                  ? (delivery.data!.orders!
                                                              .list!.length
                                                              .toString() ==
                                                          "0")
                                                      ? Colors.transparent
                                                      : Colors.red
                                                  : Colors.transparent),
                                              shape: BoxShape.circle),
                                          child: Center(
                                            child: CustomText(
                                                text: delivery.data != null
                                                    ? (delivery.data!.orders!
                                                                .list!.length
                                                                .toString() ==
                                                            "0"
                                                        ? ''
                                                        : delivery.data!.orders!
                                                            .list!.length
                                                            .toString())
                                                    : " ",
                                                color: Colors.white,
                                                fontSize: 10.sp),
                                          ),
                                        ))
                                  ],
                                )
                              : Image.asset(asset!,
                                  height: 70.h,
                                  width: 70.w,
                                  fit: text.toString() == "الملف الشخصي"
                                      ? BoxFit.contain
                                      : BoxFit.cover);
                    },
                  );
                },
              ),
              CustomText(
                  text: text,
                  googlefont: "inter",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w900,
                  color: Colors.black)
            ],
          ),
        ),
      ),
    );
  }
}
