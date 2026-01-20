part of '../view.dart';

class OrderList extends StatelessWidget {
  OrderList(this.orders, {super.key});
  List<ListData>? orders;
  @override
  Widget build(BuildContext context) {
    return orders!.isEmpty
        ? SizedBox(
            height: .7.sh,
            child: Center(
                child: CustomText(
                    text: "📦 لا يوجد طلبات",
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorManager.blueColor)),
          )
        : ListView.builder(
            padding: EdgeInsets.only(bottom: 10.h),
            itemCount: orders!.length,
            physics: BouncingScrollPhysics(),
            shrinkWrap: true,
            reverse: true,
            itemBuilder: (context, index) {
              final item = orders![index];
              return Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                    side:
                        BorderSide(color: ColorManager.black2Color, width: 2.w),
                    borderRadius: BorderRadius.circular(18.r)),
                child: Slidable(
                  key: ValueKey(orders![index].id),
                  endActionPane: ActionPane(
                    motion: const ScrollMotion(),
                    extentRatio: 0.25,
                    children: [
                      Expanded(
                        child: Container(
                            height: 1.sh,
                            decoration: BoxDecoration(
                                color: ColorManager.redColor.withOpacity(.4),
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(18.r),
                                    bottomLeft: Radius.circular(18.r))),
                            child: InkWell(
                              onTap: () {
                                showCancelDialog(
                                    onTap: () async {
                                      await DeliveryRequestsCubit.get(context)
                                          .ignoreOrder(
                                              orders![index].id, context);
                                      MagicRouter.pop();
                                    },
                                    context: context);
                              },
                              child: Center(
                                  child:
                                      Image.asset("assets/images/delete.png")),
                            )),
                      )
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                                text: formatOrderDate(item.createdAt!,
                                    order: "delivered"),
                                color: const Color(0xFF616161),
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold),
                            CustomText(
                                text: "Order #${item.id ?? " "}",
                                color: ColorManager.blueColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold)
                          ],
                        ),
                        Container(
                            width: 1.sw,
                            margin: EdgeInsets.symmetric(vertical: 5.h),
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: ColorManager.black2Color,
                                    width: .5.w))),
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Row(
                            children: [
                              Container(
                                height: 60.h,
                                width: 60.w,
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
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                            width: .4.sw,
                                            child: CustomText(
                                                text: item.userName ?? " ",
                                                fontWeight: FontWeight.w700,
                                                color: ColorManager.black2Color,
                                                fontSize: 16.sp)),
                                        CustomText(
                                            text:
                                                "${item.userAverageRating ?? "0"}⭐️",
                                            fontWeight: FontWeight.w600,
                                            color: ColorManager.brawnColor)
                                      ],
                                    ),
                                    Expanded(
                                        child: item.vehicleType == "car"
                                            ? Container(
                                                height: 50.h,
                                                width: 50.w,
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: 12.w),
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                        color: const Color(
                                                            0xFFFF1900))),
                                                child: Center(
                                                    child: Image.asset(
                                                        "assets/images/car.png")))
                                            : item.vehicleType == "van"
                                                ? Container(
                                                    height: 50.h,
                                                    width: 50.w,
                                                    margin:
                                                        EdgeInsets.symmetric(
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
                                                          "assets/images/big_car.png"),
                                                    ),
                                                  )
                                                : item.vehicleType == "scooter"
                                                    ? Container(
                                                        height: 50.h,
                                                        width: 50.w,
                                                        margin: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    12.w),
                                                        decoration: BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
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
                                                        margin: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    12.w),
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
                                                              SizedBox(
                                                                  width: 3.w),
                                                              Image.asset(
                                                                  "assets/images/bisclet.png"),
                                                            ],
                                                          ),
                                                        ),
                                                      ))
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 10.h, horizontal: 5.w),
                          margin: EdgeInsets.symmetric(
                              vertical: 10.h, horizontal: 0.w),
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                        text:
                                            "${item.deliveryCity!} , ${item.deliveryArea!}",
                                        color: Colors.black.withOpacity(.8),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600),
                                    CustomText(
                                        text:
                                            "${item.pickupCity!} , ${item.pickupArea!}",
                                        color: Colors.black.withOpacity(.8),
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
                                    color:
                                        const Color(0xFFFF0000).withOpacity(.8),
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w700),
                              ],
                            ),
                            SizedBox(width: 5.w),
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  showOrderDialog(context, item);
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
                                    color:
                                        const Color(0xFFFF0000).withOpacity(.8),
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w700),
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
  }
}
