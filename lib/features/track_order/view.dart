import 'dart:convert';
import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:click_express/core/color_manager/color_manager.dart';
import 'package:click_express/core/dialoges/toast.dart';
import 'package:click_express/core/models/tracking_model.dart';
import 'package:click_express/core/router/router.dart';
import 'package:click_express/features/auth/cubit/auth_cubit.dart';
import 'package:click_express/features/delivery_requests/units/show_order_dialog.dart';
import 'package:click_express/features/layout/cubit/app_cubit.dart';
import 'package:click_express/features/support/cubit/support_cubit.dart';
import 'package:click_express/features/track_order/units/background_location_service.dart';
import 'package:click_express/widgets/custom_button.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import '../../core/const/const.dart';
import '../../core/data/local/cacheHelper.dart';
import '../../core/keys/keys.dart';
import '../../widgets/custom_text_form.dart';
import '../layout/layout.dart';
import '../orders/cubit/orders_cubit.dart';
import 'package:latlong2/latlong.dart' as latlng;

import '../orders/view.dart';
import '../setting/view.dart';
part 'units/change_dialog.dart';

class LatLngTween extends Tween<LatLng> {
  LatLngTween({required LatLng begin, required LatLng end})
      : super(begin: begin, end: end);

  @override
  LatLng lerp(double t) => LatLng(
      begin!.latitude + (end!.latitude - begin!.latitude) * t,
      begin!.longitude + (end!.longitude - begin!.longitude) * t);
}

class TrackingMapScreen extends StatefulWidget {
  const TrackingMapScreen({super.key});

  @override
  State<TrackingMapScreen> createState() => _TrackingMapScreenState();
}

class _TrackingMapScreenState extends State<TrackingMapScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  LatLng? _driver;
  LatLng? _startPoint;
  LatLng? _endPoint;
  LatLng? _previousDriver;

  DateTime _lastMapUpdate = DateTime.fromMillisecondsSinceEpoch(0);
  TrackingModel? trackingModel;
  AnimationController? _rippleController;
  late Animation<double> _rippleAnimation;
  String privateChannel = "";
  String? currentStatus = "";
  bool? isActive = false;
  final MapController _mapController = MapController();
  late OrdersCubit ordersCubit;
  late final PusherService pusher;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    ordersCubit = OrdersCubit.get(context);
    pusher = PusherService.instance;
    isActive = false;
    trackingModel = null;
    _initRippleAnimation();
    _initActiveOrder();
  }

  void _initRippleAnimation() {
    _rippleController =
        AnimationController(vsync: this, duration: const Duration(seconds: 3))
          ..repeat();
    _rippleAnimation = Tween<double>(begin: 50, end: 160).animate(
      CurvedAnimation(parent: _rippleController!, curve: Curves.easeOut),
    );
  }

  AnimationController? _panController;
  bool _isDisposed = false;
  void animateMapPanTo(LatLng target,
      {Duration duration = const Duration(milliseconds: 500)}) {
    if (!_isMapReady || _isDisposed) return;

    final currentCenter = _mapController.camera.center;
    final currentZoom = _mapController.camera.zoom;

    if (_panController != null) {
      _panController!.stop();
      _panController!.dispose();
      _panController = null;
    }

    _panController = AnimationController(vsync: this, duration: duration);

    final latTween = Tween(begin: currentCenter.latitude, end: target.latitude);
    final lngTween =
        Tween(begin: currentCenter.longitude, end: target.longitude);
    final animation =
        CurvedAnimation(parent: _panController!, curve: Curves.easeInOut);

    _panController!.addListener(() {
      if (_isDisposed) return;
      final lat = latTween.evaluate(animation);
      final lng = lngTween.evaluate(animation);
      _mapController.move(LatLng(lat, lng), currentZoom);
    });

    _panController!.forward();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    _isDisposed = true;

    try {
      _panController?.stop();
    } catch (_) {}

    try {
      _panController?.dispose();
    } catch (_) {}
    if (_rippleController != null) {
      _rippleController?.stop();
      _rippleController?.dispose();
      _rippleController = null;
    }

    if (privateChannel.isNotEmpty) {
      pusher.unsubscribe(privateChannel);
      privateChannel = "";
    }

    ordersCubit.activeOrder = null;

    super.dispose();
  }

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      if (privateChannel.isEmpty) return;

      print("🔄 App resumed → reconnect Pusher");

      await pusher.disconnect();
      await pusher.connect();

      final token = CacheHelper.getString(SharedKeys.token);
      pusher.bearerToken = token;
      await pusher.subscribe(privateChannel, (eventName, data) async {
        // if (eventName == "driver-location-updated") {
        //   final data2 = jsonDecode(data);
        //
        //   WidgetsBinding.instance.addPostFrameCallback((_) {
        //     currentStatus = data2["order"]["status"] ?? "";
        //     final newModel = TrackingModel.fromJson(data2);
        //     final newDriver = LatLng(
        //         double.parse(newModel.driverLatitude!.toString()),
        //         double.parse(newModel.driverLongitude!.toString()));
        //     _previousDriver = _driver;
        //     _driver = newDriver;
        //
        //     trackingModel = newModel;
        //     print("status=========== ${data2["order"]["status"]}");
        //     OrdersCubit.get(navigatorKey.currentContext)
        //         .changeOrderStatus(data2["order"]["status"], model: newModel);
        //     isActive = true;
        //
        //     _endPoint = LatLng(
        //       double.parse(
        //           newModel.order!.addresses![0].deliveryLatitude ?? "0"),
        //       double.parse(
        //           newModel.order!.addresses![0].deliveryLongitude ?? "0"),
        //     );
        //     _startPoint = LatLng(
        //       double.parse(newModel.order!.addresses![0].pickupLatitude ?? "0"),
        //       double.parse(
        //           newModel.order!.addresses![0].pickupLongitude ?? "0"),
        //     );
        //
        //     if (_driver != null) {
        //       _fitMapToBounds();
        //     }
        //   });
        // }
      });
    }
  }

  void _listenToPusher(int orderId) async {
    await pusher.subscribe(privateChannel, (eventName, data) async {
      // if (eventName == "driver-location-updated") {
      //   final data2 = jsonDecode(data);
      //
      //   WidgetsBinding.instance.addPostFrameCallback((_) {
      //     currentStatus = data2["order"]["status"] ?? "";
      //     final newModel = TrackingModel.fromJson(data2);
      //     final newDriver = LatLng(
      //         double.parse(newModel.driverLatitude!.toString()),
      //         double.parse(newModel.driverLongitude!.toString()));
      //     _previousDriver = _driver;
      //     _driver = newDriver;
      //
      //     trackingModel = newModel;
      //     print("status=========== ${data2["order"]["status"]}");
      //     // OrdersCubit.get(navigatorKey.currentContext)
      //     //     .changeOrderStatus(data2["order"]["status"], model: newModel);
      //     isActive = true;
      //     //
      //     // _endPoint = LatLng(
      //     //     double.parse(
      //     //         newModel.order!.addresses![0].deliveryLatitude ?? "0"),
      //     //     double.parse(
      //     //         newModel.order!.addresses![0].deliveryLongitude ?? "0"));
      //     // _startPoint = LatLng(
      //     //     double.parse(newModel.order!.addresses![0].pickupLatitude ?? "0"),
      //     //     double.parse(
      //     //         newModel.order!.addresses![0].pickupLongitude ?? "0"));
      //     //
      //     // if (_driver != null) {
      //     //   _fitMapToBounds();
      //     // }
      //   });
      // }
    });
  }

  void _fitMapToBounds() {
    if (!_isMapReady || _driver == null) return;

    final camera = _mapController.camera;
    final point = camera.project(_driver!);
    final shiftedPoint = point - const Point(5, -150);
    final shiftedLatLng = camera.unproject(shiftedPoint);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      animateMapPanTo(shiftedLatLng,
          duration: const Duration(milliseconds: 500));
    });
  }

  int userType = 0;
  bool isDriver = false;
  Future<void> _initActiveOrder() async {
    final ordersCubit = OrdersCubit.get(context);
    if (!mounted) return;

    if (ordersCubit.activeOrder != null &&
        ordersCubit.activeOrder!.data!.hasActiveOrder == true) {
      final orderId = ordersCubit.activeOrder!.data!.orderId!.toInt();
      final type = ordersCubit.activeOrder!.data!.userType;
      isDriver = ordersCubit.activeOrder!.data!.isDriver!;
      setState(() {
        trackingModel = TrackingModel.fromJson(
            ordersCubit.activeOrder!.data!.tracking!.toJson());
        OrdersCubit.get(context).trackingModel = TrackingModel.fromJson(
            ordersCubit.activeOrder!.data!.tracking!.toJson());
        currentStatus = trackingModel!.order!.status;
        isActive = true;

        _driver = LatLng(double.parse(trackingModel!.driverLatitude!),
            double.parse(trackingModel!.driverLongitude!));
        _endPoint = LatLng(
            double.parse(
                trackingModel!.order!.addresses![0].deliveryLatitude ?? "0"),
            double.parse(
                trackingModel!.order!.addresses![0].deliveryLongitude ?? "0"));
        _startPoint = LatLng(
            double.parse(
                trackingModel!.order!.addresses![0].pickupLatitude ?? "0"),
            double.parse(
                trackingModel!.order!.addresses![0].pickupLongitude ?? "0"));
        if (_driver != null) {
          if (DateTime.now().difference(_lastMapUpdate) >
              const Duration(seconds: 1)) {
            _fitMapToBounds();
            _lastMapUpdate = DateTime.now();
          }
        }
      });
      userType = (type == "customer"
          ? 0
          : type == "vendor"
              ? 1
              : type == "management_producers"
                  ? 2
                  : type == "driver"
                      ? 3
                      : 0);
      final token = CacheHelper.getString(SharedKeys.token);
      if (!mounted) return;
      if ((isDriver)) {
        bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (!serviceEnabled) await Geolocator.openLocationSettings();

        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          permission = await Geolocator.requestPermission();
          if (permission == LocationPermission.denied ||
              permission == LocationPermission.deniedForever) {
            return;
          }
        }

        await startRippleAndListen(orderId);
        await initializeService(orderId, token);
        final service = FlutterBackgroundService();
        await service.startService();
      } else {
        await startRippleAndListen(orderId);
      }
    } else {
      if (!mounted) return;
      setState(() => isActive = false);
    }
  }

  Future<void> startRippleAndListen(int orderId) async {
    final token = CacheHelper.getString(SharedKeys.token);
    pusher.bearerToken = token;
    await pusher.connect();
    privateChannel = "private-location.$orderId";

    _listenToPusher(orderId);
  }

  double _currentZoom = 12.5;

  bool _isMapReady = false;

  final reasonController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _rippleController?.stop();
        _rippleController?.dispose();
        _rippleController = null;
        _panController!.stop();
        _panController!.dispose();
        _panController = null;

        if ((privateChannel.isNotEmpty)) {
          pusher.unsubscribe(privateChannel);
          privateChannel = "";
        }
        AppCubit.get(context).currentIndex = 0;
        MagicRouter.navigateAndPopAll(const AppLayout());
        ordersCubit.activeOrder = null;
        return true;
      },
      child: BlocConsumer<OrdersCubit, OrdersState>(
        listener: (context, state) {
          if (state is ChangeOrderStatus &&
              state.event == "driver-location-updated") {
            setState(() {
              currentStatus = state.status;
              currentStatus == state.status;
              if (currentStatus == "cancelled" || currentStatus == "pending") {
                privateChannel = "";
                showCancelDialog(
                    title: isDriver
                        ? (currentStatus == "cancelled"
                            ? "تم الغاء الطلب"
                            : "تم تغيرك  من قبل صاحب الطلب")
                        : currentStatus == "cancelled"
                            ? "تم الغاء الطلب من قبل الكابتن"
                            : "الطلب في الانتظار لتعيين كابتن اخر",
                    content: " ",
                    isTap: "tap",
                    onTap: () async {
                      pusher.unsubscribe(privateChannel);
                      privateChannel = "";

                      if (isDriver) {
                        await stopBackgroundService();
                      }
                      AppCubit.get(context).currentIndex = 0;
                      MagicRouter.navigateAndPopAll(AppLayout());
                    },
                    context: context);
              } else {
                final newModel = state.model;
                final newDriver = LatLng(
                    double.parse(newModel!.driverLatitude!.toString()),
                    double.parse(newModel.driverLongitude!.toString()));
                _previousDriver = _driver;
                _driver = newDriver;
                _endPoint = LatLng(
                    double.parse(
                        newModel.order!.addresses![0].deliveryLatitude ?? "0"),
                    double.parse(
                        newModel.order!.addresses![0].deliveryLongitude ??
                            "0"));
                _startPoint = LatLng(
                    double.parse(
                        newModel.order!.addresses![0].pickupLatitude ?? "0"),
                    double.parse(
                        newModel.order!.addresses![0].pickupLongitude ?? "0"));
              }

              if (_driver != null) {
                _fitMapToBounds();
              }
            });
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                  child: (isActive == false || trackingModel == null)
                      ? _showCurrentLocationMap()
                      : _trackingMapWidget(reasonController)),
            ],
          );
        },
      ),
    );
  }

  Widget _showCurrentLocationMap() {
    LatLng userLatLng = LatLng(AuthCubit.get(context).lat ?? 31.9539,
        AuthCubit.get(context).lng ?? 35.9106);

    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
          initialCenter: userLatLng,
          onPositionChanged: (position, hasGesture) {
            _currentZoom = position.zoom;
          },
          initialZoom: _currentZoom),
      children: [
        TileLayer(
            urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png"),
        MarkerLayer(
          markers: [
            Marker(
              point: userLatLng,
              width: 50,
              height: 50,
              child: Container(
                  decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2)),
                  child: const Icon(Icons.location_pin,
                      color: Colors.white, size: 30)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _trackingMapWidget(reasonController) {
    return Stack(
      alignment: AlignmentDirectional.bottomCenter,
      children: [
        if (currentStatus == "arrived" ||
            currentStatus == "delivered" ||
            currentStatus == "complain")
          Positioned.fill(child: _backgroundImage())
        else
          Positioned.fill(child: _mapWithRipple()),
        _orderDetailsPanel(reasonController)
      ],
    );
  }

  Widget _backgroundImage() {
    return Container(
      height: 1.sh,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/images/bg.png"), fit: BoxFit.cover)),
    );
  }

  Widget _mapWithRipple() {
    return AnimatedBuilder(
      animation: _rippleAnimation,
      builder: (context, _) {
        return FlutterMap(
          mapController: _mapController,
          options: MapOptions(
              onMapReady: () {
                _isMapReady = true;
                Future.delayed(const Duration(milliseconds: 200), () {
                  if (_driver != null) _fitMapToBounds();
                });
              },
              initialCenter: _driver ??
                  LatLng(AuthCubit.get(context).lat ?? 0,
                      AuthCubit.get(context).lng ?? 0),
              initialZoom: _currentZoom),
          children: [
            TileLayer(
                urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png"),
            if (isDriver ||
                userType == 2 ||
                userType == 3 ||
                userType == 1 ||
                userType == 0)
              MarkerLayer(markers: [if (_driver != null) _driverMarker()])
            else ...[
              if (_startPoint != null && _endPoint != null && _driver != null)
                PolylineLayer(polylines: [
                  Polyline(
                      points: [_startPoint!, _driver!, _endPoint!],
                      strokeWidth: 5,
                      color: Colors.blue)
                ]),
              if (_driver != null)
                TweenAnimationBuilder<LatLng>(
                  tween: LatLngTween(
                      begin: _previousDriver ?? _driver!, end: _driver!),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  builder: (context, value, child) {
                    return MarkerLayer(markers: [_driverMarkerAt(value)]);
                  },
                ),
              if (_startPoint != null && _endPoint != null)
                MarkerLayer(markers: [
                  _buildMarker(_startPoint!, Colors.green, 20),
                  _buildMarker(_endPoint!, Colors.red, 30,
                      icon: Icons.location_on),
                ]),
            ]
          ],
        );
      },
    );
  }

  Marker _driverMarkerAt(LatLng position) {
    return Marker(
      point: position,
      width: 70.h,
      height: 70.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: _rippleAnimation.value,
            height: _rippleAnimation.value,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFEB97A).withOpacity(0.3),
                border: Border.all(
                    color: const Color(0xFFFEB97A).withOpacity(0.5), width: 2)),
          ),
          Container(
            width: 40.h,
            height: 40.w,
            decoration: BoxDecoration(
                color: ColorManager.blueColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3)),
            child: const Icon(Icons.delivery_dining, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Marker _buildMarker(LatLng point, Color color, double size,
      {IconData? icon}) {
    return Marker(
        point: point,
        width: size.h,
        height: size.w,
        child: icon == null
            ? Container(
                decoration: BoxDecoration(color: color, shape: BoxShape.circle))
            : Icon(icon, color: color));
  }

  Marker _driverMarker() {
    return Marker(
      point: _driver!,
      width: 70.h,
      height: 70.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: _rippleAnimation.value,
            height: _rippleAnimation.value,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFEB97A).withOpacity(0.3),
                border: Border.all(
                    color: const Color(0xFFFEB97A).withOpacity(0.5), width: 2)),
          ),
          Container(
            width: 40.h,
            height: 40.w,
            decoration: BoxDecoration(
                color: ColorManager.blueColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3)),
            child: const Icon(Icons.delivery_dining, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _orderDetailsPanel(reasonController) {
    return Positioned(
      bottom: 40.h,
      left: 0,
      right: 0,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              if (currentStatus != "delivered" &&
                  currentStatus != "arrived" &&
                  currentStatus != "complete" &&
                  currentStatus != "complain")
                _statusWidget(),
              SizedBox(height: 15.h),
              _orderInfoCard(reasonController),
              SizedBox(height: 15.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 14.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(72.r),
            border: Border.all(color: const Color(0xFFF9F9F9), width: 1.w),
            boxShadow: const [
              BoxShadow(
                  color: Color(0xFFD6D6D6),
                  offset: Offset(0, 2.28),
                  blurRadius: 6.84)
            ],
          ),
          child: Row(
            children: [
              CustomText(
                  text: (isDriver)
                      ? "المستلم بانتظارك"
                      : (currentStatus == "accepted"
                          ? "الكابتن في طريقه اليك"
                          : currentStatus == "picked_up"
                              ? "طلبك في الطريق"
                              : ""),
                  color: const Color(0xFF616161),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500),
              SizedBox(width: 10.w),
              Container(
                height: 18.h,
                width: 18.w,
                decoration: BoxDecoration(
                    color: const Color(0xFF04BB00),
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: const Color(0xFFAFED49), width: 1.w)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _orderInfoCard(reasonController) {
    return Container(
      decoration: BoxDecoration(
          color: const Color(0xFF96E6DD),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r))),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: !isDriver
                  ? MainAxisAlignment.spaceBetween
                  : MainAxisAlignment.center,
              children: [
                CustomText(
                    text:
                        "Order # ${trackingModel == null ? ".." : trackingModel!.order!.id}",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: ColorManager.black2Color),
                if (!isDriver)
                  CustomText(
                      text:
                          "Code # ${trackingModel == null ? ".." : trackingModel!.order!.trackingCode}",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: ColorManager.blueColor),
              ],
            ),
            SizedBox(height: 10.h),
            _driverCard(reasonController),
            SizedBox(height: 8.h),
            if (currentStatus == "accepted")
              _startOrReassignButton(trackingModel),
            if (currentStatus == "picked_up" && (isDriver)) _arrivedButton(),
            SizedBox(height: 20.h)
          ],
        ),
      ),
    );
  }

  Widget _driverCard(reasonController) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.only(
          bottom: currentStatus == "arrived" ||
                  currentStatus == "delivered" ||
                  currentStatus == "complete"
              ? 50.h
              : 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 25.h, horizontal: 7.w),
        child: Column(
          children: [
            Directionality(
                textDirection: TextDirection.ltr,
                child: ListTile(
                    leading: CircleAvatar(
                      radius: 35.r,
                      backgroundImage: CachedNetworkImageProvider(
                          trackingModel == null
                              ? ""
                              : (((isDriver)
                                      ? trackingModel!.order!.customer!.image ??
                                          " "
                                      : trackingModel!.order!.driver!.image) ??
                                  ""),
                          errorListener: (p0) =>
                              Center(child: Icon(Icons.error))),
                    ),
                    title: CustomText(
                        text: trackingModel == null
                            ? "----"
                            : ((isDriver)
                                    ? trackingModel!.order!.customer!.name ??
                                        " "
                                    : trackingModel!.order!.driver!.name) ??
                                "----",
                        color: const Color(0xFF5F5F5F),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500),
                    subtitle: CustomText(
                        text:
                            "${trackingModel == null ? "----" : ((isDriver) ? trackingModel!.order!.customer!.rating ?? " " : trackingModel!.order!.driver!.rating ?? "0")} ️⭐️"),
                    trailing: (currentStatus == "delivered" ||
                            currentStatus == "complete")
                        ? SizedBox()
                        : _contactButtons())),
            if (currentStatus == "arrived" ||
                currentStatus == "delivered" ||
                currentStatus == "complete" ||
                currentStatus == "complain")
              _deliveryCompleteSection(reasonController),
            if (currentStatus != "delivered" &&
                currentStatus != "arrived" &&
                currentStatus != "complete" &&
                currentStatus != "complain")
              _trackingInfoWidget()
          ],
        ),
      ),
    );
  }

  Widget _contactButtons() {
    // print(currentStatus);
    // print(trackingModel!.order!.addresses![0].pickupPhone!);
    // print(trackingModel!.order!.addresses![0].deliveryPhone!);
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (((isDriver) &&
            userType != 3 &&
            userType != 2 &&
            userType != 1 &&
            userType != 0))
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                  text: "المرسل",
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                  color: ColorManager.blueColor),
              SizedBox(height: 10.h),
              if (currentStatus != "accepted")
                CustomText(
                    text: "المستلم",
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                    color: ColorManager.blueColor),
            ],
          ),
        SizedBox(width: 5.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
                onTap: () {
                  launchUrlCustom(trackingModel == null
                      ? " "
                      : (currentStatus != "accepted" && (isDriver))
                          ? "https://wa.me/${trackingModel!.order!.addresses![0].deliveryPhone!.replaceAll("+", "")}"
                          : (isDriver
                              ? "https://wa.me/${trackingModel!.order!.addresses![0].pickupPhone!.replaceAll("+", "")}"
                              : (trackingModel!.order!.driver!.whatsappLink) ??
                                  " "));
                },
                child: Image.asset("assets/images/whatsapp.png",
                    height: 30.h, fit: BoxFit.cover)),
            if (((isDriver) &&
                    userType != 3 &&
                    userType != 2 &&
                    userType != 1 &&
                    userType != 0) &&
                currentStatus != "accepted")
              SizedBox(height: 10.h),
            if (((isDriver) &&
                    userType != 3 &&
                    userType != 2 &&
                    userType != 1 &&
                    userType != 0) &&
                currentStatus != "accepted")
              InkWell(
                  onTap: () {
                    launchUrlCustom(trackingModel == null
                        ? " "
                        : "https://wa.me/${trackingModel!.order!.addresses![0].deliveryPhone!.replaceAll("+", "") ?? ""}");
                  },
                  child: Image.asset("assets/images/whatsapp.png",
                      height: 30.h, fit: BoxFit.cover)),
          ],
        ),
        SizedBox(width: 5.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            InkWell(
                onTap: () {
                  launchUrlCustom(
                      "tel:${trackingModel == null ? " " : (currentStatus != "accepted" && isDriver) ? trackingModel!.order!.addresses![0].deliveryPhone ?? " " : (isDriver ? trackingModel!.order!.addresses![0].pickupPhone ?? " " : trackingModel!.order!.driver!.phone ?? " ")}");
                },
                child:
                    const Icon(Icons.phone_outlined, color: Color(0xFFFF753A))),
            if (((isDriver) &&
                    userType != 3 &&
                    userType != 2 &&
                    userType != 1 &&
                    userType != 0) &&
                currentStatus != "accepted")
              SizedBox(height: 10.h),
            if (((isDriver) &&
                    userType != 3 &&
                    userType != 2 &&
                    userType != 1 &&
                    userType != 0) &&
                currentStatus != "accepted")
              InkWell(
                  onTap: () {
                    launchUrlCustom(
                        "tel:${trackingModel == null ? " " : (trackingModel!.order!.addresses![0].deliveryPhone ?? "")}");
                  },
                  child: const Icon(Icons.phone_outlined,
                      color: Color(0xFFFF753A)))
          ],
        )
      ],
    );
  }

  Widget _deliveryCompleteSection(TextEditingController reasonController) {
    // print(currentStatus);
    return StatefulBuilder(builder: (context, setState1) {
      TextEditingController? rate = TextEditingController(text: "4");
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomText(
              text: currentStatus == "arrived"
                  ? "تم وصول الموقع بنجاح!"
                  : currentStatus == "complain"
                      ? "سبب الرفض"
                      : currentStatus == "complete"
                          ? ((isDriver)
                              ? "كيف كانت تجربتك مع ${trackingModel == null ? " " : (trackingModel!.order!.customer!.name ?? "")}؟ شاركنا رأيك لتحسين الخدمة"
                              : "كيف كانت تجربتك مع الكابتن؟\nشاركنا رأيك لتحسين الخدمة")
                          : "تم توصيل الطلب بنجاح!",
              color: Colors.black,
              align: TextAlign.center,
              fontWeight: FontWeight.w500,
              fontSize: 24.sp),
          if (currentStatus == "complete")
            Center(
              child: RatingBar.builder(
                initialRating: 4,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: false,
                itemCount: 5,
                itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                itemBuilder: (context, _) =>
                    Icon(Icons.star, color: Colors.amber),
                onRatingUpdate: (rating) {
                  setState1(() {
                    rate.text = rating.toString();
                    // print(rate.text);
                  });
                },
              ),
            ),
          if (currentStatus == "complain")
            CustomTextFormField(
                controller: reasonController,
                enabled: true,
                validator: (value) {
                  if (reasonController.text.isEmpty) {
                    return 'أدخل السبب';
                  }
                  return null;
                },
                keyboardType: TextInputType.text,
                fillColor: Colors.white,
                borderColor: ColorManager.greyColor),
          if (currentStatus != "complain" && currentStatus != "complete")
            CustomText(
                text: currentStatus == "arrived"
                    ? "بانتظار المستلم لاستلام الطرد،\nيرجى البقاء بالموقع حتى تأكيد التسليم"
                    : "نشكرك على استخدامك\n كليك اكسبريس",
                color: Colors.black,
                align: TextAlign.center,
                fontWeight: FontWeight.w400,
                fontSize: 16.sp),
          if (currentStatus == "arrived") _priceAndFeeRow(),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            child: Column(
              children: [
                CustomButton(
                    width: .5.sw,
                    text: currentStatus == "delivered"
                        ? "تم"
                        : currentStatus == "complain"
                            ? "إرجاع الطرد"
                            : currentStatus == "complete"
                                ? "ارسال"
                                : "تأكيد التسليم",
                    fontSize: 20.sp,
                    onTap: () async {
                      if (currentStatus == "delivered") {
                        setState(() {
                          currentStatus = "complete";
                        });
                      } else if (currentStatus == "complain") {
                        if (reasonController.text.isEmpty) {
                          showToast(
                              msg: "أدخل سبب الرفض",
                              state: ToastedStates.ERROR);
                        } else {
                          if (isDriver) await stopBackgroundService();
                          await OrdersCubit.get(context).complainOrder(
                              trackingModel!.order!.id,
                              reasonController.text.trim(),
                              context);

                          if (privateChannel.isNotEmpty) {
                            pusher.unsubscribe(privateChannel);
                            privateChannel = "";
                          }
                          isDriver
                              ? OrdersCubit.get(context).getOrdersHistory()
                              : OrdersCubit.get(context).getOrders();
                          (isDriver)
                              ? MagicRouter.navigateTo(
                                  context,
                                  Scaffold(
                                      extendBody: true,
                                      extendBodyBehindAppBar: true,
                                      backgroundColor: const Color(0xFFFAFAFA),
                                      appBar: AppBar(
                                          elevation: 0,
                                          surfaceTintColor: Colors.transparent,
                                          scrolledUnderElevation: 0,
                                          backgroundColor: Colors.transparent,
                                          systemOverlayStyle:
                                              const SystemUiOverlayStyle(
                                                  statusBarColor:
                                                      Colors.transparent,
                                                  statusBarIconBrightness:
                                                      Brightness.dark),
                                          toolbarHeight: 0),
                                      drawerScrimColor: const Color(0xFF000000)
                                          .withOpacity(.59),
                                      body: KeyedSubtree(
                                          key: ValueKey(
                                              context.locale.toString()),
                                          child:
                                              const Orders(isHistory: true))))
                              : {
                                  AppCubit.get(context).currentIndex = 1,
                                  MagicRouter.navigateAndPopAll(AppLayout())
                                };
                          // setState(() {
                          //   currentStatus = "cancelled";
                          // });
                        }
                      } else if (currentStatus == "complete") {
                        // print(rate.text);
                        await OrdersCubit.get(context).rate(
                            trackingModel!.order!.id,
                            int.parse(rate.text.toString()),
                            context);

                        if (privateChannel.isNotEmpty) {
                          pusher.unsubscribe(privateChannel);
                          privateChannel = "";
                        }

                        isDriver
                            ? OrdersCubit.get(context).getOrdersHistory()
                            : OrdersCubit.get(context).getOrders();
                        AppCubit.get(context).currentIndex = 1;
                        (isDriver)
                            ? MagicRouter.navigateAndPopUntilFirstPage(Scaffold(
                                extendBody: true,
                                extendBodyBehindAppBar: true,
                                backgroundColor: const Color(0xFFFAFAFA),
                                appBar: AppBar(
                                    elevation: 0,
                                    surfaceTintColor: Colors.transparent,
                                    scrolledUnderElevation: 0,
                                    backgroundColor: Colors.transparent,
                                    systemOverlayStyle:
                                        const SystemUiOverlayStyle(
                                            statusBarColor: Colors.transparent,
                                            statusBarIconBrightness:
                                                Brightness.dark),
                                    toolbarHeight: 0),
                                drawerScrimColor:
                                    const Color(0xFF000000).withOpacity(.59),
                                body: KeyedSubtree(
                                    key: ValueKey(context.locale.toString()),
                                    child: const Orders(isHistory: true))))
                            : MagicRouter.navigateAndPopUntilFirstPage(
                                AppLayout());
                      } else {
                        await OrdersCubit.get(context)
                            .completeDriver(trackingModel!.order!.id, context);
                        setState(() {
                          currentStatus = "delivered";
                        });
                      }
                    },
                    color: ColorManager.blueColor,
                    borderRadius: 20.r,
                    vertical: 15.h,
                    colorText: const Color(0xFFFAFAFA)),
                if (currentStatus != "delivered" &&
                    currentStatus != "complain" &&
                    currentStatus != "complete" &&
                    (isDriver))
                  CustomButton(
                      width: .5.sw,
                      margin: EdgeInsets.symmetric(vertical: 10.h),
                      text: "لم يتم التسليم",
                      fontSize: 20.sp,
                      onTap: () async {
                        setState(() {
                          currentStatus = "complain";
                        });
                      },
                      color: ColorManager.blueColor,
                      borderRadius: 20.r,
                      vertical: 15.h,
                      colorText: const Color(0xFFFAFAFA))
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _priceAndFeeRow() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      "${trackingModel == null ? " " : trackingModel!.order!.price ?? "0"} دينار",
                  color: const Color(0xFFFF0000).withOpacity(.8),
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
                      "${trackingModel == null ? " " : trackingModel!.order!.deliveryFee ?? "0"} دينار",
                  color: const Color(0xFFFF0000).withOpacity(.8),
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700),
            ],
          ),
        ],
      ),
    );
  }

  Widget _trackingInfoWidget() {
    if (trackingModel == null || _driver == null) {
      return Container(
          padding: EdgeInsets.all(10.h),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: const Color(0xFFE4E4E4)),
          child: Center(child: CircularProgressIndicator()));
    }
    final startLat =
        double.parse(trackingModel!.order!.addresses![0].pickupLatitude ?? "0");
    final startLng = double.parse(
        trackingModel!.order!.addresses![0].pickupLongitude ?? "0");
    final endLat = double.parse(
        trackingModel!.order!.addresses![0].deliveryLatitude ?? "0");
    final endLng = double.parse(
        trackingModel!.order!.addresses![0].deliveryLongitude ?? "0");

    double driverLat = _driver!.latitude;
    double driverLng = _driver!.longitude;

    final distance = latlng.Distance();
    final totalDistance = distance.as(latlng.LengthUnit.Meter,
        latlng.LatLng(startLat, startLng), latlng.LatLng(endLat, endLng));
    final currentDistance = distance.as(latlng.LengthUnit.Meter,
        latlng.LatLng(startLat, startLng), latlng.LatLng(driverLat, driverLng));

    double progress = (currentDistance / totalDistance).clamp(0.0, 1.0);
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 5.w),
      margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: const Color(0xFFE4E4E4)),
      child: Column(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final height = 50.h;
              return TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: progress),
                duration: const Duration(seconds: 1),
                curve: Curves.easeInOut,
                builder: (context, value, child) {
                  return SizedBox(
                    width: width,
                    height: height,
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        Image.asset("assets/images/track.png",
                            width: width, height: height, fit: BoxFit.cover)
                      ],
                    ),
                  );
                },
              );
            },
          ),
          SizedBox(height: 5.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                    text:
                        ("${trackingModel!.order!.addresses![0].deliveryCity ?? "---"} , ${trackingModel!.order!.addresses![0].deliveryArea ?? "--"}"),
                    color: Colors.black.withOpacity(.8),
                    fontSize: 12.sp),
                CustomText(
                    text:
                        ("${trackingModel!.order!.addresses![0].pickupCity ?? "---"} , ${trackingModel!.order!.addresses![0].pickupArea ?? "--"}"),
                    color: Colors.black.withOpacity(.8),
                    fontSize: 12.sp),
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
    );
  }

  Widget _startOrReassignButton(TrackingModel? item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomButton(
              width: .35.sw,
              text: (isDriver) ? "تم إستلام ( الطرد )" : "تغيير الكابتن",
              fontSize: 16.sp,
              onTap: () async {
                if ((isDriver)) {
                  var result = await startDeliveryDialog(context, item: item);
                  if (result) {
                    setState(() {
                      currentStatus = "picked_up";
                    });
                  }
                } else {
                  showCancelDialog(
                      title: "تغيير الكابتن",
                      content: "هل أنت متأكد من تغيير الكابتن؟",
                      onTap: () async {
                        if (privateChannel.isNotEmpty) {
                          pusher.unsubscribe(privateChannel);
                          privateChannel = "";
                        }
                        await OrdersCubit.get(context)
                            .reassignDriver(trackingModel!.order!.id, context);

                        AppCubit.get(context).currentIndex = 1;
                        MagicRouter.navigateAndPopAll(AppLayout());
                      },
                      context: context);
                }
              },
              color: const Color(0xFFFAFAFA),
              borderRadius: 20.r,
              vertical: 15.h,
              colorText: Colors.blue),
          CustomButton(
              width: .35.sw,
              text: "إلغاء الطلب",
              fontSize: 16.sp,
              onTap: () async {
                showCancelDialog(
                    title: "إلغاء الطلب",
                    content: "هل أنت متأكد من إلغاء الطلب؟",
                    onTap: () async {
                      if (privateChannel.isNotEmpty) {
                        pusher.unsubscribe(privateChannel);
                        privateChannel = "";
                      }
                      await OrdersCubit.get(context).cancelOrder(
                          trackingModel!.order!.id, context,
                          isDriver: isDriver ? "sss" : null);
                      if (isDriver) {
                        await stopBackgroundService();
                      }

                      AppCubit.get(context).currentIndex = 1;
                      MagicRouter.navigateAndPopAll(isDriver
                          ? Scaffold(
                              extendBody: true,
                              extendBodyBehindAppBar: true,
                              backgroundColor: const Color(0xFFFAFAFA),
                              appBar: AppBar(
                                  elevation: 0,
                                  surfaceTintColor: Colors.transparent,
                                  scrolledUnderElevation: 0,
                                  backgroundColor: Colors.transparent,
                                  systemOverlayStyle:
                                      const SystemUiOverlayStyle(
                                          statusBarColor: Colors.transparent,
                                          statusBarIconBrightness:
                                              Brightness.dark),
                                  toolbarHeight: 0),
                              drawerScrimColor:
                                  const Color(0xFF000000).withOpacity(.59),
                              body: KeyedSubtree(
                                  key: ValueKey(context.locale.toString()),
                                  child: const Orders(isHistory: true)))
                          : AppLayout());
                    },
                    context: context);
              },
              color: const Color(0xFFFAFAFA),
              borderRadius: 20.r,
              vertical: 15.h,
              colorText: Colors.blue),
        ],
      ),
    );
  }

  Widget _arrivedButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CustomButton(
            width: .5.sw,
            text: "وصلت",
            fontSize: 16.sp,
            onTap: () {
              setState(() {
                currentStatus = "arrived";
                trackingModel!.order!.status == "arrived";
                OrdersCubit.get(context).trackingModel!.order!.status ==
                    "arrived";
              });
            },
            color: const Color(0xFFFAFAFA),
            borderRadius: 20.r,
            vertical: 15.h,
            colorText: ColorManager.blueColor),
      ],
    );
  }
}

class _AnimatedPulseIcon extends StatefulWidget {
  const _AnimatedPulseIcon();

  @override
  State<_AnimatedPulseIcon> createState() => _AnimatedPulseIconState();
}

class _AnimatedPulseIconState extends State<_AnimatedPulseIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: false);

    _animation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
                width: 40 * _animation.value + 20,
                height: 40 * _animation.value + 20,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue.withOpacity(1 - _animation.value))),
            Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2)),
                child: const Icon(Icons.delivery_dining,
                    color: Colors.white, size: 16)),
          ],
        );
      },
    );
  }
}
