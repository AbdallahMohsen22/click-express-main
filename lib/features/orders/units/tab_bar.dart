part of '../view.dart';

String formatOrderDate(String createdAt, {order}) {
  DateTime dt = DateTime.parse(createdAt);

  String formattedDate = easy.DateFormat('d MMMM y', 'ar').format(dt);

  String formattedTime =
      easy.DateFormat('hh:mm a', order == "delivered" ? "en" : 'ar').format(dt);
  formattedTime = formattedTime
      .replaceAll('AM', order == "delivered" ? "AM" : 'ص')
      .replaceAll('PM', order == "delivered" ? "PM" : 'م');

  String weekday = easy.DateFormat('EEEE', 'ar').format(dt);

  return order == "notification"
      ? formattedTime
      : order == "delivered"
          ? "$formattedTime $formattedDate"
          : order == null
              ? "$formattedDate\n$formattedTime\n$weekday"
              : "$weekday , $formattedDate";
}

class TabBarOrders extends StatefulWidget {
  TabBarOrders(
      {super.key,
      this.isHistory,
      required this.pusher,
      required this.privateChannel});
  final bool? isHistory;
  final PusherService pusher;
  String privateChannel = "";
  @override
  State<TabBarOrders> createState() => _TabBarOrdersState();
}

class _TabBarOrdersState extends State<TabBarOrders>
    with TickerProviderStateMixin {
  TabController? controller;
  @override
  void initState() {
    super.initState();
    widget.isHistory!
        ? OrdersCubit.get(context).getOrdersHistory()
        : OrdersCubit.get(context).getOrders();
    controller = TabController(
        initialIndex: 2, length: widget.isHistory! ? 3 : 4, vsync: this);

    controller!.addListener(() {
      if (controller!.indexIsChanging == false) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.isHistory! ? 3 : 4,
      initialIndex: 0,
      child: Expanded(
        child: Column(
          children: [
            SizedBox(height: 10.h),
            SizedBox(
              height: 40.h,
              child: Center(
                child: TabBar(
                  dividerHeight: 0,
                  indicator: BoxDecoration(
                      color: const Color(0xFFF2F2F2),
                      border: Border.all(
                          color: (controller!.index == 2 && !widget.isHistory!)
                              ? Colors.orange
                              : controller!.index == 0
                                  ? ColorManager.primaryColor
                                  : controller!.index == 1
                                      ? ColorManager.redColor
                                      : ColorManager.blueColor,
                          width: 2.w),
                      borderRadius: BorderRadiusDirectional.circular(30.r)),
                  labelPadding: EdgeInsetsDirectional.zero,
                  dividerColor: Colors.transparent,
                  indicatorWeight: 0,
                  padding: EdgeInsets.zero,
                  indicatorPadding: EdgeInsets.zero,
                  labelStyle: GoogleFonts.inter(
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                      fontSize:
                          ScreenUtil().orientation == Orientation.landscape
                              ? 8.sp
                              : 14.sp),
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorColor: ColorManager.blueColor,
                  controller: controller,
                  unselectedLabelColor: Colors.black,
                  unselectedLabelStyle: GoogleFonts.inter(
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                      fontSize:
                          ScreenUtil().orientation == Orientation.landscape
                              ? 8.sp
                              : 12.sp),
                  tabs: [
                    Tab(
                        child: CustomText(
                            text: "تم التوصيل",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.black)),
                    Tab(
                        child: CustomText(
                            text: "ملغاة",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.black)),
                    if (!widget.isHistory!)
                      Tab(
                          child: CustomText(
                              text: "بالانتظار",
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Colors.black)),
                    Tab(
                        child: CustomText(
                            text: "قيد التوصيل",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.black)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.h),
            if (!widget.isHistory!)
              InkWell(
                onTap: () {
                  widget.pusher.unsubscribe(widget.privateChannel);
                  widget.privateChannel = "";
                  AppCubit.get(context).priceController.text = "";
                  AppCubit.get(context).priceController.clear();
                  MagicRouter.navigateAndPopAll(const CreateOrder());
                },
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CustomText(
                        text: "انشاء طلب جديد" "  ",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500),
                    Image.asset("assets/images/add.png")
                  ],
                ),
              ),
            SizedBox(height: 10.h),
            Expanded(
              child: TabBarView(
                controller: controller,
                children: [
                  BlocBuilder<OrdersCubit, OrdersState>(
                    builder: (context, state) {
                      final deliveredOrders = OrdersCubit.get(context)
                          .filterOrdersByStatus("delivered");
                      return widget.isHistory!
                          ? Delivered(
                              ordersHistory: OrdersCubit.get(context)
                                  .filterOrdersHistoryByStatus("delivered"),
                              isHistory: true)
                          : Delivered(
                              orders: deliveredOrders, isHistory: false);
                    },
                  ),
                  BlocBuilder<OrdersCubit, OrdersState>(
                    builder: (context, state) {
                      final cancelledOrders = OrdersCubit.get(context)
                          .filterOrdersByStatus("cancelled");
                      return widget.isHistory!
                          ? CancelledOrWaiting(true,
                              ordersHistory: OrdersCubit.get(context)
                                  .filterOrdersHistoryByStatus("cancelled"),
                              isHistory: true)
                          : CancelledOrWaiting(true,
                              orders: cancelledOrders, isHistory: false);
                    },
                  ),
                  if (!widget.isHistory!)
                    BlocBuilder<OrdersCubit, OrdersState>(
                      builder: (context, state) {
                        final pendingOrders = OrdersCubit.get(context)
                                .filterOrdersByStatus("pending") +
                            OrdersCubit.get(context)
                                .filterOrdersByStatus("no_driver_found");
                        return CancelledOrWaiting(false,
                            orders: pendingOrders, isHistory: false);
                      },
                    ),
                  BlocBuilder<OrdersCubit, OrdersState>(
                    builder: (context, state) {
                      final deliveringOrders = OrdersCubit.get(context)
                              .filterOrdersByStatus("accepted") +
                          OrdersCubit.get(context)
                              .filterOrdersByStatus("picked_up");
                      return widget.isHistory!
                          ? Delivery(
                              isHistory: true,
                              pusher: widget.pusher,
                              privateChannel: widget.privateChannel,
                              ordersHistory: OrdersCubit.get(context)
                                      .filterOrdersHistoryByStatus("accepted") +
                                  OrdersCubit.get(context)
                                      .filterOrdersHistoryByStatus("picked_up"))
                          : Delivery(
                              pusher: widget.pusher,
                              privateChannel: widget.privateChannel,
                              orders: deliveringOrders,
                              isHistory: false);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
