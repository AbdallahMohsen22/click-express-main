part of '../view.dart';

class Delivered extends StatelessWidget {
  Delivered({super.key, this.orders, this.ordersHistory, this.isHistory});
  bool? isHistory;
  List<DataOrder>? orders = [];
  List<DataHistory>? ordersHistory = [];
  @override
  Widget build(BuildContext context) {
    return (isHistory! ? ordersHistory!.isEmpty : orders!.isEmpty)
        ? Center(
            child: CustomText(
                text: "📦 لا يوجد طلبات",
                fontSize: 17.sp,
                fontWeight: FontWeight.w700,
                color: ColorManager.blueColor))
        : ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            shrinkWrap: true,
            itemCount: isHistory! ? ordersHistory!.length : orders!.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(top: 5.h, bottom: 5.h),
                child: Card(
                  color: ColorManager.redColor.withOpacity(.4),
                  shape: RoundedRectangleBorder(
                      side: BorderSide(
                          color: ColorManager.black2Color, width: 2.w),
                      borderRadius: BorderRadius.circular(18.r)),
                  margin: EdgeInsets.zero,
                  elevation: 0,
                  child: Slidable(
                    key: ValueKey(isHistory!
                        ? ordersHistory![index].id
                        : orders![index].id),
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
                                        await OrdersCubit.get(context)
                                            .deleteOrder(
                                                isHistory!
                                                    ? ordersHistory![index].id
                                                    : orders![index].id,
                                                context,
                                                isHistory: isHistory);
                                        MagicRouter.pop();
                                      },
                                      context: context);
                                },
                                child: Center(
                                    child: Image.asset(
                                        "assets/images/delete.png")),
                              )),
                        )
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18.r),
                          color: Colors.white),
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: Column(
                          children: [
                            ListTile(
                              contentPadding: EdgeInsetsDirectional.only(
                                  end: 10.w, start: 5.w),
                              leading: CircleAvatar(
                                  radius: 35.r,
                                  backgroundColor: Colors.grey,
                                  backgroundImage: CachedNetworkImageProvider(
                                      isHistory!
                                          ? ordersHistory![index]
                                                  .customer!
                                                  .image ??
                                              " "
                                          : orders![index]
                                                  .driver!
                                                  .profileImage ??
                                              "",
                                      maxHeight: 70,
                                      maxWidth: 70,
                                      errorListener: (p0) => Center(
                                          child: Icon(Icons.person_outline,
                                              color: Colors.white,
                                              size: 30.w)))),
                              title: CustomText(
                                  text: isHistory!
                                      ? ordersHistory![index].customer!.name ??
                                          " "
                                      : orders![index].driver!.name,
                                  color: const Color(0xFF5F5F5F),
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500),
                              subtitle: InkWell(
                                onTap: () {
                                  if (!isHistory!) {
                                    if (orders![index].canRate!) {
                                      rateDialog(context, orders![index].id);
                                    }
                                  }
                                },
                                child: CustomText(
                                    text:
                                        "${isHistory! ? ordersHistory![index].customer!.rating ?? " " : orders![index].driver!.rate} ⭐️"),
                              ),
                              trailing: InkWell(
                                  onTap: () {
                                    MagicRouter.navigateTo(
                                        context, const Support());
                                  },
                                  child: Image.asset(
                                      "assets/images/support_order.png")),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CustomText(
                                        text: "موجز الطلب",
                                        color: const Color(0xFF121212),
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w500),
                                    CustomText(
                                        text:
                                            "${isHistory! ? ordersHistory![index].addresses![0].pickupCity ?? " " : orders![index].pickupCity ?? " "} ${isHistory! ? ordersHistory![index].addresses![0].pickupArea ?? " " : orders![index].pickupArea ?? " "}",
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w500),
                                  ],
                                ),
                                SizedBox(width: 20.w),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Directionality(
                                      textDirection: TextDirection.rtl,
                                      child: CustomText(
                                          text: formatOrderDate(isHistory!
                                              ? ordersHistory![index]
                                                      .createdAt ??
                                                  " "
                                              : orders![index].createdAt!),
                                          color: const Color(0xFF121212),
                                          fontSize: 14.sp,
                                          align: TextAlign.center,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20.w, vertical: 10.h),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CustomText(
                                      text:
                                          "دينار ${isHistory! ? ordersHistory![index].price ?? " " : orders![index].price ?? " "}",
                                      color: const Color(0xFF483649),
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.bold),
                                  CustomText(
                                      text:
                                          "Order #${isHistory! ? ordersHistory![index].id ?? " " : orders![index].id ?? " "}",
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold)
                                ],
                              ),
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
  }
}
