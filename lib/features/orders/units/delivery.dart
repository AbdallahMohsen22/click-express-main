part of '../view.dart';

class Delivery extends StatelessWidget {
  Delivery(
      {super.key,
      this.orders,
      this.ordersHistory,
      this.isHistory,
      required this.pusher,
      required this.privateChannel});
  bool? isHistory;
  List<DataOrder>? orders = [];
  List<DataHistory>? ordersHistory = [];
  final PusherService pusher;
  String privateChannel = "";
  @override
  Widget build(BuildContext context) {
    // print(jsonEncode(orders!));
    return (isHistory! ? ordersHistory!.isEmpty : orders!.isEmpty)
        ? Center(
            child: CustomText(
                text: "📦 لا يوجد طلبات",
                fontSize: 17.sp,
                fontWeight: FontWeight.w700,
                color: ColorManager.blueColor))
        : ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: isHistory! ? ordersHistory!.length : orders!.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () async {
                  // pusher.unsubscribe(privateChannel);
                  await OrdersCubit.get(context).checkActiveOrder(isHistory!
                      ? ordersHistory![index].id
                      : orders![index].id);
                  if (context.mounted) {
                    Future.delayed(const Duration(milliseconds: 100), () {
                      if (!context.mounted) return;
                      AppCubit.get(context).currentIndex = 2;
                      MagicRouter.navigateAndPopAll(AppLayout());
                    });
                  }
                },
                child: Card(
                  shape: RoundedRectangleBorder(
                      side: BorderSide(
                          color: ColorManager.black2Color, width: 2.w),
                      borderRadius: BorderRadius.circular(18.r)),
                  margin: EdgeInsets.symmetric(vertical: 8.h),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                                radius: 35.r,
                                backgroundColor: Colors.grey,
                                backgroundImage: CachedNetworkImageProvider(
                                    isHistory!
                                        ? ordersHistory![index]
                                                .customer!
                                                .image ??
                                            " "
                                        : orders![index].driver!.profileImage ??
                                            " ",
                                    maxHeight: 70,
                                    maxWidth: 70,
                                    errorListener: (p0) => Center(
                                        child: Icon(Icons.person_outline,
                                            color: Colors.white, size: 30.w)))),
                            title: CustomText(
                                text: isHistory!
                                    ? ordersHistory![index].customer!.name ??
                                        " "
                                    : (orders![index].driver!.name ?? " "),
                                color: const Color(0xFF5F5F5F),
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w400),
                            horizontalTitleGap: 0,
                            subtitle: CustomText(
                                text:
                                    "⭐️${isHistory! ? ordersHistory![index].customer!.rating ?? " " : orders![index].driver!.rate ?? " "}"),
                            trailing: Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                ((isHistory!
                                            ? ordersHistory![index].vehicleType
                                            : orders![index]
                                                .driver!
                                                .vehicleType) ==
                                        "car")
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
                                    : (isHistory!
                                                ? ordersHistory![index]
                                                    .vehicleType
                                                : orders![index]
                                                    .driver!
                                                    .vehicleType) ==
                                            "van"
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
                                        : (isHistory!
                                                    ? ordersHistory![index]
                                                        .vehicleType
                                                    : orders![index]
                                                        .driver!
                                                        .vehicleType) ==
                                                "scooter"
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
                                                          "assets/images/bisclet.png"),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                InkWell(
                                    onTap: () {
                                      launchUrlApp(isHistory!
                                          ? "https://wa.me/${ordersHistory![index].addresses![0].pickupPhone}"
                                          : orders![index]
                                              .driver!
                                              .whatsappLink!);
                                    },
                                    child: Image.asset(
                                        "assets/images/whatsapp.png")),
                                SizedBox(width: 5.w),
                                InkWell(
                                    onTap: () {
                                      launchUrlCustom(
                                          "tel:${isHistory! ? ordersHistory![index].addresses![0].pickupPhone ?? "" : orders![index].driver!.whatsappLink!.replaceAll("https://wa.me/", "") ?? ''}");
                                    },
                                    child: const Icon(Icons.phone_outlined,
                                        color: Color(0xFFFF753A)))
                              ],
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 10.h, horizontal: 10.w),
                          margin: EdgeInsets.symmetric(
                              vertical: 10.h, horizontal: 10.w),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              color: const Color(0xFFE4E4E4).withOpacity(.5)),
                          child: Column(
                            children: [
                              Image.asset("assets/images/track.png",
                                  height: 50.h, width: 1.sw, fit: BoxFit.cover),
                              SizedBox(height: 5.h),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5.w),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                        text:
                                            "${(isHistory! ? ordersHistory![index].addresses![0].deliveryCity ?? " " : orders![index].deliveryCity)!} , ${(isHistory! ? ordersHistory![index].addresses![0].deliveryArea ?? " " : orders![index].deliveryArea)!}",
                                        color: Colors.black.withOpacity(.6),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600),
                                    CustomText(
                                        text:
                                            "${(isHistory! ? ordersHistory![index].addresses![0].pickupCity ?? " " : orders![index].pickupCity)!} , ${(isHistory! ? ordersHistory![index].addresses![0].pickupArea ?? " " : orders![index].pickupArea)!}",
                                        color: Colors.black.withOpacity(.6),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600)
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
                        if (isHistory!)
                          Center(
                              child: CustomText(
                                  text:
                                      "طلب ${isHistory! ? ordersHistory![index].id!.toString() : orders![index].id!.toString()}#",
                                  color: ColorManager.blueColor,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600)),
                        SizedBox(height: 10.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: isHistory!
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        CustomText(
                                            text: "قيمة الطرد: ",
                                            color: Colors.black.withOpacity(.8),
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w500),
                                        CustomText(
                                            text:
                                                "${isHistory! ? ordersHistory![index].price ?? " " : orders![index].price}دينار",
                                            color: const Color(0xFFFF0000)
                                                .withOpacity(.8),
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
                                            text:
                                                "${isHistory! ? ordersHistory![index].deliveryFee ?? " " : orders![index].delivery_fee ?? " "}دينار",
                                            color: const Color(0xFFFF0000)
                                                .withOpacity(.8),
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w700)
                                      ],
                                    ),
                                  ],
                                )
                              : Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    CustomText(
                                        text:
                                            "Order #${isHistory! ? ordersHistory![index].id ?? " " : orders![index].id ?? " "}",
                                        color: const Color(0xFF616161),
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold),
                                    CustomText(
                                        text:
                                            "Code #${isHistory! ? ordersHistory![index].trackingCode ?? " " : orders![index].trackingCode ?? " "}",
                                        color: const Color(0xFF616161),
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold)
                                  ],
                                ),
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          );
  }
}
