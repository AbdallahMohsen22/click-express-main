part of '../view.dart';

List<String> cities = [
  'الكل',
  'عمان',
  'الزرقاء',
  'إربد',
  'العقبة',
  'المفرق',
  'مادبا',
  'الكرك',
  'جرش',
  'عجلون',
  'الطفيلة',
  'معان',
  'البَلقاء',
  'الرصيفة',
  'السلط'
];
List<String> citiesOrders = [
  'عمان',
  'الزرقاء',
  'إربد',
  'العقبة',
  'المفرق',
  'مادبا',
  'الكرك',
  'جرش',
  'عجلون',
  'الطفيلة',
  'معان',
  'البَلقاء',
  'الرصيفة',
  'السلط'
];

class RequestsDetails extends StatefulWidget {
  const RequestsDetails(this.list, this.type, {super.key});

  final List<ListData>? list;
  final String? type;

  @override
  State<RequestsDetails> createState() => _RequestsDetailsState();
}

class _RequestsDetailsState extends State<RequestsDetails>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  String privateChannel = "";
  late final PusherService pusher;
  @override
  void initState() {
    super.initState();
    list = List.from(widget.list ?? []);
    allOrders = List.from(widget.list ?? []);
    WidgetsBinding.instance.addObserver(this);
    pusher = PusherService.instance;
    pusher.bearerToken = token;
    _listenToPusher();
  }

  void _listenToPusher() async {
    privateChannel = "orders";
    pusher.bearerToken = token;
    await pusher.connect();

    await pusher.subscribe(privateChannel, (eventName, data) {
      // print("eventName== $eventName");
      // print("eventName== $data");
      // if (eventName == "order.created") {
      //   OrdersCubit.get(context).changeOrderStatus("created", data: data);
      // } else if (eventName == "order.accepted") {
      //   OrdersCubit.get(context).changeOrderStatus("deleted", data: data);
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

    privateChannel = "";
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      if (privateChannel.isEmpty) return;

      print("🔄 App resumed → reconnect Pusher");

      await pusher.disconnect();
      await pusher.connect();
      final token = CacheHelper.getString(SharedKeys.token);
      pusher.bearerToken = token;
      privateChannel = "orders";
      await pusher.subscribe(privateChannel, (eventName, data) {});
    }
  }

  late List<ListData> list;
  late List<ListData> allOrders;
  bool isReloading = false;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if ((privateChannel.isNotEmpty)) {
          pusher.unsubscribe(privateChannel);
          privateChannel = "";
        }
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        appBar: AppBar(
            elevation: 0,
            backgroundColor: const Color(0xFF4B90BC),
            systemOverlayStyle: const SystemUiOverlayStyle(
                statusBarColor: Colors.transparent,
                statusBarIconBrightness: Brightness.dark),
            leading: const SizedBox(),
            toolbarHeight: 0),
        body: BlocConsumer<OrdersCubit, OrdersState>(
          listener: (context, state) {
            if (state is ChangeOrderStatus &&
                (state.event == "order.created" ||
                    state.event == "order.accepted")) {
              if (state.status == "created") {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  final decoded = jsonDecode(state.data);
                  setState(() {
                    final newOrder =
                        ListData.fromJson(decoded["orders"]["list"]);
                    // print(decoded["orders"]["list"]);
                    list.add(newOrder);

                    list.sort((a, b) => a.id!.compareTo(b.id!));
                    list = list;
                  });
                });
              } else if (state.status == "deleted") {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  final decoded = jsonDecode(state.data);
                  final orderId = decoded["order_id"];

                  // final index = list.indexWhere(
                  //     (element) => element.id.toString() == orderId.toString());

                  // if (index != -1) {
                  setState(() {
                    // list.removeAt(index);
                    allOrders.removeWhere((e) => e.id == orderId);
                    list.removeWhere((e) => e.id == orderId);
                  });
                  // } else {}
                });
              }
            }
          },
          builder: (context, state) {
            return BlocConsumer<DeliveryRequestsCubit, DeliveryRequestsState>(
              listener: (context, state) {},
              builder: (context, state) {
                return SafeArea(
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
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Column(
                            children: [
                              InkWell(
                                onTap: () async {
                                  setState(() => isReloading = true);
                                  await DeliveryRequestsCubit.get(context)
                                      .getDeliveryRequests(refresh: "refresh");
                                  var newRequests =
                                      await DeliveryRequestsCubit.get(context)
                                          .getDeliveryRequests(
                                              refresh: "refresh");

                                  if (newRequests != null) {
                                    setState(() {
                                      if (widget.type == "الكل") {
                                        list = list = List.from(
                                            newRequests.data?.orders?.list ??
                                                []);
                                      } else if (widget.type == "متجر") {
                                        list = list
                                            .where(
                                                (e) => e.userType == "vendor")
                                            .toList();
                                      } else if (widget.type == "مستخدم") {
                                        list = list
                                            .where(
                                                (e) => e.userType == "customer")
                                            .toList();
                                      } else if (widget.type ==
                                          "منتجى الإداره") {
                                        list = list
                                            .where((e) =>
                                                e.userType ==
                                                "management_producers")
                                            .toList();
                                      } else if (widget.type == "كابتن") {
                                        list = list
                                            .where(
                                                (e) => e.userType == "driver")
                                            .toList();
                                      }
                                    });
                                  }
                                  setState(() => isReloading = false);
                                },
                                child: isReloading
                                    ? CircularProgressIndicator(
                                        color: ColorManager.blueColor)
                                    : CustomText(
                                        text: "تنشيط الصفحه",
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w700,
                                        textDecoration:
                                            TextDecoration.underline,
                                        color: ColorManager.blueColor,
                                        decorationColor: ColorManager.blueColor,
                                      ),
                              ),
                              SizedBox(height: 10.h),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      height: 55.h,
                                      child: CustomDropDown(
                                        hintText: widget.type,
                                        colorText: Colors.white,
                                        fillColor: Color(0xFF0666A3),
                                        iconColor: Colors.transparent,
                                        borderColor: ColorManager.white,
                                        hintColor: Colors.white,
                                        decoration: BoxDecoration(
                                          color: ColorManager.blueColor,
                                          border: Border.all(
                                              color: ColorManager.blueColor,
                                              width: 1.w),
                                          borderRadius:
                                              BorderRadius.circular(9.r),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: SizedBox(
                                      height: 55.h,
                                      child: CustomDropDown(
                                        hintText: "من محافظة",
                                        types: cities,
                                        onChanged: (val) {
                                          setState(() {
                                            if (val == 'الكل') {
                                              list = List.from(allOrders);
                                            } else {
                                              list = allOrders
                                                  .where((element) =>
                                                      element.pickupCity == val)
                                                  .toList();
                                            }
                                          });
                                        },
                                        iconColor: Colors.white,
                                        borderColor: Colors.white,
                                        fillColor: Color(0xFF999999),
                                        hintColor: Colors.white,
                                        colorText: Colors.white,
                                        decoration: BoxDecoration(
                                            color: const Color(0xFF999999),
                                            border: Border.all(
                                                color: const Color(0xFF737373),
                                                width: 1.w),
                                            borderRadius:
                                                BorderRadius.circular(9.r)),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: SizedBox(
                                      height: 55.h,
                                      child: CustomDropDown(
                                        types: cities,
                                        fillColor: Color(0xFF999999),
                                        colorText: Colors.white,
                                        onChanged: (val) {
                                          setState(() {
                                            if (val == 'الكل') {
                                              list = List.from(allOrders);
                                            } else {
                                              list = allOrders
                                                  .where((element) =>
                                                      element.deliveryCity ==
                                                      val)
                                                  .toList();
                                            }
                                          });
                                        },
                                        hintText: "الي محافظة",
                                        iconColor: Colors.white,
                                        hintColor: Colors.white,
                                        borderColor: Colors.white,
                                        decoration: BoxDecoration(
                                            color: const Color(0xFF999999),
                                            border: Border.all(
                                                color: const Color(0xFF737373),
                                                width: 1.w),
                                            borderRadius:
                                                BorderRadius.circular(9.r)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              list.isEmpty
                                  ? Expanded(
                                      child: Center(
                                          child: CustomText(
                                              text: "📦 لا يوجد طلبات",
                                              fontSize: 17.sp,
                                              fontWeight: FontWeight.w700,
                                              color: ColorManager.blueColor)))
                                  : Expanded(
                                      child: SingleChildScrollView(
                                        child: Column(
                                          children: [
                                            SizedBox(height: 10.h),
                                            OrderList(list)
                                          ],
                                        ),
                                      ),
                                    )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
