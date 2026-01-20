part of '../view.dart';

class CancelledOrWaiting extends StatelessWidget {
  CancelledOrWaiting(this.isCancelled,
      {super.key, this.orders, this.ordersHistory, this.isHistory});
  bool? isHistory;
  List<DataOrder>? orders = [];
  List<DataHistory>? ordersHistory = [];
  final bool? isCancelled;

  Future<bool> showCancelDialog(context, orderId) async {
    return await showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: CustomText(text: "تأكيد الإلغاء"),
            content: CustomText(text: "هل أنت متأكد من إلغاء الطلب؟"),
            actions: [
              TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: CustomText(text: "لا")),
              TextButton(
                  onPressed: () async {
                    await OrdersCubit.get(context)
                        .cancelOrder(orderId, context);
                    MagicRouter.pop();
                    MagicRouter.pop();
                  },
                  child: CustomText(text: "نعم", color: Colors.red)),
            ],
          ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: (isHistory! ? ordersHistory!.isEmpty : orders!.isEmpty)
          ? Center(
              child: CustomText(
                  text: "📦 لا يوجد طلبات",
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.blueColor))
          : ListView.builder(
              itemCount: isHistory! ? ordersHistory!.length : orders!.length,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Container(
                  color: const Color(0xFFF6F6F6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        alignment: AlignmentDirectional.topStart,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                                top: 10.h,
                                bottom: 10.h,
                                right: 10.w,
                                left: 10.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CustomText(
                                              text:
                                                  "طلب #${isHistory! ? ordersHistory![index].id : orders![index].id ?? " "}",
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w600,
                                              color: ColorManager.blueColor),
                                          CustomText(
                                              text:
                                                  "${isHistory! ? ordersHistory![index].addresses![0].deliveryCity : orders![index].deliveryCity ?? " "} , ${isHistory! ? ordersHistory![index].addresses![0].deliveryArea : orders![index].deliveryArea ?? " "}",
                                              fontSize: 15.sp,
                                              maxLines: 2,
                                              align: TextAlign.start,
                                              fontWeight: FontWeight.w500,
                                              color: const Color(0xFF4A4B4D))
                                        ],
                                      ),
                                    ),
                                    if (isCancelled!)
                                      InkWell(
                                        onTap: () {
                                          OrdersCubit.get(context)
                                              .getOrdersDetails(
                                                  isHistory!
                                                      ? ordersHistory![index].id
                                                      : orders![index].id,
                                                  context,
                                                  isHistory);
                                        },
                                        child: Center(
                                          child: Padding(
                                              padding:
                                                  const EdgeInsets.all(3.0),
                                              child: Icon(
                                                  Icons.visibility_outlined,
                                                  color: Colors.black)),
                                        ),
                                      ),
                                    if (!isCancelled!)
                                      Column(
                                        children: [
                                          CustomText(
                                              text: formatOrderDate(
                                                  "${isHistory! ? ordersHistory![index].createdAt : orders![index].createdAt ?? " "}",
                                                  order: "delivered"),
                                              color: const Color(0xFF616161),
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600),
                                          CustomText(
                                              text:
                                                  "${isHistory! ? ordersHistory![index].deliveryFee : orders![index].delivery_fee ?? " "} دينار",
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w600,
                                              color: ColorManager.primaryColor)
                                        ],
                                      ),
                                    if (!isCancelled!)
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              InkWell(
                                                  onTap: () {
                                                    MagicRouter.navigateTo(
                                                        context,
                                                        CreateOrder(
                                                            existingOrder:
                                                                orders![
                                                                    index]));
                                                  },
                                                  child: Icon(Icons.edit,
                                                      color: ColorManager
                                                          .greyColor)),
                                              SizedBox(width: 5.w),
                                              InkWell(
                                                  onTap: () {
                                                    showCancelDialog(
                                                      context,
                                                      isHistory!
                                                          ? ordersHistory![
                                                                  index]
                                                              .id
                                                          : orders![index].id,
                                                    );
                                                  },
                                                  child: Icon(
                                                      Icons.delete_outline,
                                                      color: Colors.red)),
                                            ],
                                          ),
                                          CustomText(
                                              text:
                                                  "${isHistory! ? ordersHistory![index].price : orders![index].price ?? " "} دينار",
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xFF4A4B4D)),
                                        ],
                                      )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Divider(
                            color: const Color(0xFF707070).withOpacity(.3),
                            height: 10.h),
                      )
                    ],
                  ),
                );
              },
            ),
    );
  }
}
