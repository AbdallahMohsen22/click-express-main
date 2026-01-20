part of '../view.dart';

Future<bool> showCancelDialog(
    {title,
    content,
    isTap,
    required void Function()? onTap,
    required BuildContext context}) async {
  return await showDialog(
        context: context,
        barrierDismissible: false,
        barrierColor: Colors.white70.withOpacity(.1),
        builder: (context) => WillPopScope(
          onWillPop: isTap == null
              ? () async {
                  return true;
                }
              : () async {
                  AppCubit.get(context).currentIndex = 0;
                  MagicRouter.navigateAndPopAll(AppLayout());
                  return false;
                },
          child: AlertDialog(
            contentPadding: EdgeInsets.all(5),
            shape: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.r),
                borderSide: BorderSide(color: Colors.black, width: 2.w)),
            title: CustomText(text: title ?? "تأكيد الحذف"),
            content: content == " "
                ? SizedBox()
                : CustomText(text: content ?? "هل أنت متأكد من حذف الطلب؟"),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (isTap == null)
                    TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: CustomText(text: "لا")),
                  Center(
                    child: TextButton(
                      onPressed: onTap ?? () {},
                      child: CustomText(
                          text: isTap != null ? "تم" : "نعم",
                          color: Colors.red),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ) ??
      false;
}

class OrderDetail extends StatefulWidget {
  const OrderDetail({super.key, required this.orderId});
  final orderId;

  @override
  State<OrderDetail> createState() => _OrderDetailState();
}

class _OrderDetailState extends State<OrderDetail>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  String privateChannel = "";
  String? currentStatus = "";
  Timer? _timer;
  bool? isPending = false;
  int remainingSeconds = 20;
  DateTime? startTime;
  late final PusherService pusher;
  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs";
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    currentStatus = "";
    // pusher = PusherService();
    //
    // _listenToPusher();
    _startTimer();
  }

  // void _listenToPusher() async {
  //   privateChannel = "order.${widget.orderId}";
  //   pusher.bearerToken = token;
  //
  //   await pusher.connect();
  //
  //   await pusher.subscribe(privateChannel, (eventName, data) {
  //     if (eventName == "order-status-updated") {
  //       final data2 = jsonDecode(data);
  //       print(
  //           "statttttttttttttttttttttttttttttttttttttttttttttttttttttttt${data2["status"]}");
  //       // final status = data2["status"] ?? "";
  //       // OrdersCubit.get(navigatorKey.currentContext).changeOrderStatus(status);
  //     }
  //   });
  // }

  @override
  void dispose() {
    _timer?.cancel();
    _acceptedCountdown?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    // if (privateChannel.isNotEmpty) {
    //   pusher.unsubscribe(privateChannel);
    //   privateChannel = "";
    // }
    super.dispose();
  }

  int acceptedTimer = 5;
  Timer? _acceptedCountdown;
  double acceptedProgress = 1.0;

  // void _startAcceptedCountdown() {
  //   acceptedTimer = 5;
  //   acceptedProgress = 1.0;
  //
  //   _acceptedCountdown?.cancel();
  //
  //   _acceptedCountdown = Timer.periodic(Duration(seconds: 1), (timer) async {
  //     if (!mounted) return;
  //
  //     setState(() {
  //       acceptedTimer--;
  //       acceptedProgress = acceptedTimer / 5;
  //     });
  //
  //     if (acceptedTimer == 0) {
  //       // pusher.unsubscribe(privateChannel);
  //       // privateChannel = "";
  //       await OrdersCubit.get(context).checkActiveOrder(widget.orderId);
  //       timer.cancel();
  //
  //       AppCubit.get(context).currentIndex = 1;
  //       MagicRouter.navigateAndPopAll(const AppLayout());
  //     }
  //   });
  // }

  void _startTimer() {
    startTime = DateTime.now();
    remainingSeconds = 20;

    _timer?.cancel();

    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (!mounted) return;

      final passed = DateTime.now().difference(startTime!).inSeconds;
      final newRemaining = 20 - passed;

      if (newRemaining > 0) {
        setState(() {
          remainingSeconds = newRemaining;
        });
      } else {
        _timer?.cancel();
        remainingSeconds = 0;
        // currentStatus = "no_driver_found";
        // isPending = true;
        AppCubit.get(context).currentIndex = 1;
        MagicRouter.navigateAndPopAll(const AppLayout());
      }
    });
  }

  // @override
  // void didChangeAppLifecycleState(AppLifecycleState state) async {
  //   if (state == AppLifecycleState.resumed) {
  //     if (privateChannel.isEmpty) return;
  //
  //     print("🔄 App resumed → reconnect Pusher");
  //
  //     await pusher.disconnect(); // مهم جدًا
  //     await pusher.connect();
  //
  //     privateChannel = "order.${widget.orderId}";
  //     await pusher.subscribe(privateChannel, (eventName, data) {});
  //   }
  //
  //   if (state == AppLifecycleState.resumed && startTime != null) {
  //     final passed = DateTime.now().difference(startTime!).inSeconds;
  //     remainingSeconds = 20 - passed;
  //
  //     if (remainingSeconds <= 0) {
  //       _timer?.cancel();
  //       setState(() async {
  //         remainingSeconds = 0;
  //         // currentStatus = "no_driver_found";
  //         // isPending = true;
  //
  //         await OrdersCubit.get(context).getOrders();
  //         AppCubit.get(context).currentIndex = 1;
  //         MagicRouter.navigateAndPopAll(const AppLayout());
  //       });
  //     } else {
  //       setState(() {});
  //     }
  //   }
  // }

  var priceController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _timer?.cancel();
        _acceptedCountdown?.cancel();

        MagicRouter.navigateAndPopAll(AppLayout());
        return false;
      },
      child: BlocConsumer<OrdersCubit, OrdersState>(
        listener: (context, state) {
          // if (state is ChangeOrderStatus &&
          //     state.event == "order-status-updated") {
          //   setState(() {
          //     currentStatus = state.status;
          //     currentStatus == state.status;
          //     if (currentStatus == "accepted" || currentStatus == "picked_up") {
          //       _startAcceptedCountdown();
          //     }
          //     if (currentStatus == "delivered") {
          //       showToast(
          //           msg: "تم تنفيذ الطلب من قبل السائق",
          //           state: ToastedStates.SUCCESS);
          //       AppCubit.get(context).currentIndex = 1;
          //       MagicRouter.navigateAndPopAll(AppLayout());
          //     }
          //     if (currentStatus == "cancelled") {
          //       // pusher.unsubscribe(privateChannel);
          //       // privateChannel = "";
          //       showCancelDialog(
          //           title: "تم إلغاء الطلب",
          //           content: " ",
          //           onTap: () async {
          //             _timer?.cancel();
          //             _acceptedCountdown?.cancel();
          //             AppCubit.get(context).currentIndex = 0;
          //             MagicRouter.navigateAndPopAll(AppLayout());
          //           },
          //           context: context);
          //     }
          //     if (currentStatus == "pending") {
          //       showToast(
          //           msg: "تم تغيير حالة الطلب إلى قيد الإنتظار",
          //           state: ToastedStates.WARNING);
          //       setState(() {
          //         currentStatus = "";
          //       });
          //     }
          //   });
          // }
        },
        builder: (context, state) {
          return Scaffold(
            extendBody: true,
            extendBodyBehindAppBar: true,
            backgroundColor: const Color(0xFFFAFAFA),
            appBar: AppBar(
                elevation: 0,
                backgroundColor: Colors.transparent,
                systemOverlayStyle: const SystemUiOverlayStyle(
                    statusBarColor: Color(0xFF4B90BC),
                    statusBarIconBrightness: Brightness.dark),
                leading: const SizedBox(),
                toolbarHeight: 0),
            body: SafeArea(
              child: Container(
                height: 1.sh,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/images/bg.png"),
                        fit: BoxFit.cover)),
                child: Column(
                  children: [
                    CustomAppBar(
                        text: "طلب رقم ${widget.orderId} #",
                        widget: IconButton(
                            onPressed: () {
                              // pusher.unsubscribe(privateChannel);
                              // privateChannel = "";
                              MagicRouter.navigateAndPopAll(AppLayout());
                            },
                            icon: Icon(Icons.home_outlined,
                                color: Colors.white, size: 35.w))),
                    SizedBox(height: 70.h),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Container(
                          width: 1.sw,
                          padding: EdgeInsets.symmetric(horizontal: 10.w
                              // horizontal: (isPending! ||
                              //         currentStatus == "no_driver_found")
                              //     ? 10.w
                              //     : 40.w
                              ),
                          color: Colors.white,
                          child: Column(
                            children: [
                              // if (currentStatus != "no_driver_found" &&
                              //     currentStatus != "picked_up" &&
                              //     currentStatus != "accepted")
                              CustomText(
                                  text: _formatTime(remainingSeconds),
                                  fontSize: 40.sp,
                                  fontWeight: FontWeight.bold,
                                  color: ColorManager.primaryColor),
                              // if (currentStatus == "accepted" ||
                              //     currentStatus == "picked_up")
                              //   Column(
                              //     children: [
                              //       SizedBox(height: 10.h),
                              //       Stack(
                              //         alignment: Alignment.center,
                              //         children: [
                              //           SizedBox(
                              //             height: 70.h,
                              //             width: 70.w,
                              //             child: CircularProgressIndicator(
                              //                 value: acceptedProgress,
                              //                 strokeWidth: 6.w,
                              //                 color: Colors.red,
                              //                 backgroundColor:
                              //                     Colors.grey.shade300),
                              //           ),
                              //           CustomText(
                              //               text:
                              //                   "${acceptedTimer < 0 ? 0 : acceptedTimer}",
                              //               fontSize: 22.sp,
                              //               fontWeight: FontWeight.bold,
                              //               color: Colors.red)
                              //         ],
                              //       ),
                              //       SizedBox(height: 10),
                              //       Text(
                              //           "سيتم نقلك تلقائياً خلال ${acceptedTimer < 0 ? 0 : acceptedTimer} ثانية الى سجل الطلبات ",
                              //           style: TextStyle(
                              //               fontSize: 18,
                              //               fontWeight: FontWeight.w600)),
                              //     ],
                              //   ),
                              Image.asset(
                                  "assets/images/order_detail${currentStatus == "no_driver_found" ? "3" : currentStatus == "accepted" ? "4" : isPending! ? "1" : "2"}.png",
                                  height: 320.h,
                                  fit: BoxFit.contain),
                              CustomText(
                                  text: "جارى تثبيت الطلب...",
                                  // text: currentStatus == "no_driver_found"
                                  //     ? "نعتذر لم يتم تعين كابتن ...."
                                  //     : currentStatus == "accepted" ||
                                  //             currentStatus == "picked_up"
                                  //         ? "تم تعيين الكابتن !"
                                  //         : "جاري تعيين الكابتن...",
                                  color: Colors.black,
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w600),
                              SizedBox(height: 10.h),
                              Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20.w
                                      // horizontal: (isPending! ||
                                      //         currentStatus ==
                                      //             "no_driver_found")
                                      //     ? 0
                                      //     : 40.w
                                      ),
                                  child: CustomText(
                                      text:
                                          "جارى تعيين أقرب كابتن وسيتم تحويلك إلى سجل الطلبات لمتابعه الطلب وتتبع الكابتن",
                                      // text: currentStatus == "no_driver_found"
                                      //     ? "لم يتم العثور على كابتن لتوصيل طلبك في الوقت الحالي. يُرجى زيادة أجور التوصيل أو الانتظار حتى يتوفر كابتن قريب."
                                      //     : currentStatus == "accepted" ||
                                      //             currentStatus == "picked_up"
                                      //         ? "تم العثور على أقرب كابتن لطلبك، وهو الآن في طريقه إليك...."
                                      //         : isPending!
                                      //             ? "اذا لم يتم حجز طلبك بعد من قبل اي كابتن يرجى زياده اجور التوصيل او الانتظار لحين قبول طلبك لاحقا ...."
                                      //             : "نجهّز لك أقرب سائق لتوصيل الطلب بأقصى سرعة! ابق معنا، نحن على بعد لحظات من الانطلاق...",
                                      color: Colors.black,
                                      fontSize: 20.sp,
                                      align: TextAlign.center,
                                      fontWeight: FontWeight.w500)),
                              SizedBox(height: 10.h),
                              // currentStatus == "no_driver_found"
                              //     ? Padding(
                              //         padding: EdgeInsets.symmetric(
                              //             horizontal: 20.w),
                              //         child: Column(
                              //           crossAxisAlignment:
                              //               CrossAxisAlignment.center,
                              //           children: [
                              //             BlocConsumer<OrdersCubit,
                              //                 OrdersState>(
                              //               listener: (context, state) {
                              //                 if (state is IncreaseFeeSuccess) {
                              //                   pusher.unsubscribe(
                              //                       privateChannel);
                              //                   privateChannel = "";
                              //
                              //                   AppCubit.get(context)
                              //                       .currentIndex = 1;
                              //                   MagicRouter.navigateAndPopAll(
                              //                       AppLayout());
                              //                 }
                              //               },
                              //               builder: (context, state) {
                              //                 return CustomButton(
                              //                     text: "زيادة اجور الطلب",
                              //                     vertical: 18.h,
                              //                     color: ColorManager.blueColor,
                              //                     onTap: () async {
                              //                       await showDialog(
                              //                         context: context,
                              //                         barrierDismissible: false,
                              //                         builder: (context) {
                              //                           return IncreaseFeeDialog(
                              //                               orderId:
                              //                                   widget.orderId,
                              //                               priceController:
                              //                                   priceController);
                              //                         },
                              //                       );
                              //                     });
                              //               },
                              //             ),
                              //             SizedBox(height: 10.h),
                              //             CustomButton(
                              //                 text: "إلغاء الطلب",
                              //                 vertical: 18.h,
                              //                 color: ColorManager.primaryColor,
                              //                 onTap: () async {
                              //                   showCancelDialog(
                              //                       title: "إلغاء الطلب",
                              //                       content:
                              //                           "هل أنت متأكد من إلغاء الطلب؟",
                              //                       onTap: () async {
                              //                         pusher.unsubscribe(
                              //                             privateChannel);
                              //                         privateChannel = "";
                              //
                              //                         await OrdersCubit.get(
                              //                                 context)
                              //                             .cancelOrder(
                              //                                 widget.orderId,
                              //                                 context);
                              //                         AppCubit.get(context)
                              //                             .currentIndex = 1;
                              //                         MagicRouter
                              //                             .navigateAndPopAll(
                              //                                 AppLayout());
                              //                       },
                              //                       context: context);
                              //                 }),
                              //             SizedBox(height: 10.h),
                              //             CustomButton(
                              //                 text: "البحث عن سائق اخر",
                              //                 vertical: 18.h,
                              //                 color: Color(0xFF3590C9),
                              //                 onTap: () async {
                              //                   pusher.unsubscribe(
                              //                       privateChannel);
                              //                   privateChannel = "";
                              //
                              //                   await OrdersCubit.get(context)
                              //                       .reassignDriver(
                              //                           widget.orderId,
                              //                           context);
                              //                   AppCubit.get(context)
                              //                       .currentIndex = 1;
                              //                   MagicRouter.navigateAndPopAll(
                              //                       AppLayout());
                              //                 }),
                              //             SizedBox(height: 20.h)
                              //           ],
                              //         ),
                              //       )
                              //     : currentStatus == "accepted" ||
                              //             currentStatus == "picked_up"
                              //         ? Padding(
                              //             padding: EdgeInsets.symmetric(
                              //                 horizontal: 20.w),
                              //             child: CustomButton(
                              //                 text: "معلومات السائق",
                              //                 vertical: 18.h,
                              //                 onTap: () async {
                              //                   pusher.unsubscribe(
                              //                       privateChannel);
                              //                   privateChannel = "";
                              //                   await OrdersCubit.get(context)
                              //                       .checkActiveOrder(
                              //                           widget.orderId);
                              //                   if (context.mounted) {
                              //                     Future.delayed(
                              //                         const Duration(
                              //                             milliseconds: 100),
                              //                         () {
                              //                       if (!context.mounted) {
                              //                         return;
                              //                       }
                              //                       AppCubit.get(context)
                              //                           .currentIndex = 2;
                              //                       MagicRouter
                              //                           .navigateAndPopAll(
                              //                               const AppLayout());
                              //                     });
                              //                   }
                              //                 }),
                              //           )
                              //         :
                              Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 20.w),
                                  child: CustomButton(
                                      text: "إنشاء طلب جديد",
                                      vertical: 18.h,
                                      onTap: () async {
                                        AppCubit.get(context).currentIndex = 0;
                                        MagicRouter.navigateAndPopAll(
                                            const AppLayout());
                                      }))
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
