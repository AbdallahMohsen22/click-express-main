import 'dart:async';
import 'dart:convert';
import 'package:click_express/core/dialoges/toast.dart';
import 'package:click_express/core/models/active_order.dart';
import 'package:click_express/core/models/orders_history.dart';
import 'package:click_express/features/delivery_requests/units/show_order_dialog.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/color_manager/color_manager.dart';
import '../../../core/const/const.dart';
import '../../../core/data/api/api.dart';
import '../../../core/data/local/cacheHelper.dart';
import '../../../core/keys/keys.dart';
import '../../../core/models/deliverypricing.dart';
import '../../../core/models/order_details.dart';
import '../../../core/models/orders_model.dart';
import '../../../core/models/tracking_model.dart';
import '../../../core/router/router.dart';
import '../../setting/view.dart';
import '../../track_order/view.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:http/http.dart' as http;

part 'orders_state.dart';

class PusherService {
  // -------------------- Singleton --------------------
  static final PusherService instance = PusherService._internal();
  factory PusherService() => instance;
  PusherService._internal();

  // -------------------- State --------------------
  WebSocketChannel? _channel;
  String? socketId;
  Timer? _pingTimer;
  bool _isConnecting = false;
  bool _manualDisconnect = false;
  bool _reconnectScheduled = false;

  // channel → callback(eventName, data)
  final Map<String, Function(String, dynamic)> _subscribedCallbacks = {};
  final Map<String, int> _channelRefCount = {}; // 🔁 Reference counting

  String? bearerToken;

  final StreamController<Map<String, dynamic>> _eventStreamController =
      StreamController.broadcast();
  Stream<Map<String, dynamic>> get eventStream => _eventStreamController.stream;
// -------------------- Auto Reconnect Monitor --------------------
  Timer? _connectionMonitor;

  void startAutoReconnectMonitor() {
    stopAutoReconnectMonitor();
    _connectionMonitor = Timer.periodic(const Duration(seconds: 10), (_) async {
      // لو الاتصال مقطوع أو الـ socketId null → حاول تعيد الاتصال
      if (!isConnected &&
          !_isConnecting &&
          !_manualDisconnect &&
          !_reconnectScheduled) {
        print("🩺 Connection lost, trying to reconnect...");
        await connect();
      }
    });
  }

  void stopAutoReconnectMonitor() {
    _connectionMonitor?.cancel();
    _connectionMonitor = null;
  }

  // -------------------- Config --------------------
  String get _wsUrl =>
      "wss://admin.clickexpress.delivery:443/app/awjiipj9btrfo3tuw9uu?client=flutter&version=1.0&protocol=7";

  String get _authUrl =>
      "https://admin.clickexpress.delivery/broadcasting/auth";

  // -------------------- Helpers --------------------
  bool get isConnected => _channel != null && socketId != null;

  // -------------------- Connect --------------------
  Future<void> connect() async {
    if (isConnected || _isConnecting) return;
    _isConnecting = true;
    _manualDisconnect = false;

    final completer = Completer<void>();

    try {
      _channel = WebSocketChannel.connect(Uri.parse(_wsUrl));

      _channel!.stream.listen((raw) async {
        try {
          final msg = jsonDecode(raw);
          final event = msg["event"];
          final channelName = msg["channel"];
          final data = msg["data"];

          if (event == "pusher:connection_established") {
            final dataMap = jsonDecode(data);
            socketId = dataMap["socket_id"];
            _isConnecting = false;
            startPing();

            if (!completer.isCompleted) completer.complete();

            await _resubscribeAll();
            print("✔ Connected to Pusher socket_id=$socketId");
            return;
          }
          // if (event == "driver-location-updated") {
          //   final data2 = jsonDecode(msg["data"]);
          //   final newModel = TrackingModel.fromJson(data2);
          //   OrdersCubit.get(navigatorKey.currentContext).changeOrderStatus(
          //       event, data2["order"]["status"],
          //       model: newModel);
          // } else if (event == "order-status-updated") {
          //   final data = jsonDecode(msg["data"]);
          //   final status = data["status"] ?? "";
          //   OrdersCubit.get(navigatorKey.currentContext)
          //       .changeOrderStatus(event, status);
          // } else if (event == "user.order.status.changed" ||
          //     event == "driver.order.status.changed") {
          //   OrdersCubit.get(navigatorKey.currentContext)
          //       .changeOrderStatus(event, "status");
          // } else if (event == "order.created") {
          //   OrdersCubit.get(navigatorKey.currentContext)
          //       .changeOrderStatus(event, "created", data: data);
          // } else if (event == "order.accepted") {
          //   OrdersCubit.get(navigatorKey.currentContext)
          //       .changeOrderStatus(event, "deleted", data: data);
          // }
          if (event == "pusher:ping") return;

          _eventStreamController
              .add({"channel": channelName, "event": event, "data": data});

          if (channelName != null &&
              _subscribedCallbacks.containsKey(channelName)) {
            _subscribedCallbacks[channelName]!(event, data);
          }
        } catch (e) {
          print("⚠️ WS parse error: $e");
        }
      }, onError: (err) {
        print("❌ WebSocket Error: $err");
        _isConnecting = false;
        if (!_manualDisconnect) _scheduleReconnect();
      }, onDone: () {
        print("⚠️ Connection closed");
        _isConnecting = false;
        if (!_manualDisconnect) _scheduleReconnect();
      });
    } catch (e) {
      print("❌ Connect exception: $e");
      _isConnecting = false;
      if (!_manualDisconnect) _scheduleReconnect();
    }
    startAutoReconnectMonitor();

    return completer.future;
  }

  // -------------------- Reconnect --------------------
  Future<void> _scheduleReconnect() async {
    if (_reconnectScheduled) return;
    _reconnectScheduled = true;

    stopPing();
    await Future.delayed(const Duration(seconds: 3));
    _reconnectScheduled = false;

    if (_manualDisconnect) return;
    print("🔁 Reconnecting to Pusher...");
    await connect();
  }

  // -------------------- Subscribe --------------------
  Future<void> subscribe(
      String channelName, Function(String, dynamic) callback) async {
    _channelRefCount[channelName] = (_channelRefCount[channelName] ?? 0) + 1;
    _subscribedCallbacks[channelName] = callback;

    await connect();
    if (!isConnected || socketId == null) {
      print("⚠ Cannot subscribe, no active socket");
      return;
    }

    try {
      final auth = await _generateAuthorizer(channelName, socketId!);

      final msg = {
        "event": "pusher:subscribe",
        "data": {
          "channel": channelName,
          "auth": auth["auth"],
          "socket_id": socketId
        }
      };

      _channel?.sink.add(jsonEncode(msg));
      print("✅ Subscribed to $channelName");
    } catch (e) {
      print("❌ Subscribe error: $e");
      _scheduleReconnect();
    }
  }

  // -------------------- Unsubscribe --------------------
  void unsubscribe(String channelName) {
    if (!_channelRefCount.containsKey(channelName)) return;

    _channelRefCount[channelName] = _channelRefCount[channelName]! - 1;

    if (_channelRefCount[channelName]! > 0) {
      print(
          "ℹ $channelName still in use by another screen (${_channelRefCount[channelName]})");
      return;
    }

    _channelRefCount.remove(channelName);
    _subscribedCallbacks.remove(channelName);

    try {
      if (_channel == null || socketId == null) return;

      final msg = {
        "event": "pusher:unsubscribe",
        "data": {"channel": channelName}
      };

      _channel!.sink.add(jsonEncode(msg));
      print("➖ Unsubscribed from $channelName");
    } catch (e) {
      print("⚠ Unsubscribe error: $e");
    }
  }

  // -------------------- Resubscribe All --------------------
  Future<void> _resubscribeAll() async {
    if (_manualDisconnect) return;
    if (_subscribedCallbacks.isEmpty) return;

    print("🔄 Resubscribing all active channels...");
    final entries =
        Map<String, Function(String, dynamic)>.from(_subscribedCallbacks);
    for (var entry in entries.entries) {
      try {
        await subscribe(entry.key, entry.value);
      } catch (e) {
        print("⚠ Failed to resubscribe ${entry.key}: $e");
      }
    }
  }

  // -------------------- Auth --------------------
  Future<Map<String, String>> _generateAuthorizer(
      String channelName, String socketId) async {
    if (bearerToken == null) throw Exception("Missing bearerToken");

    final response = await http.post(Uri.parse(_authUrl), headers: {
      "Authorization": "Bearer $bearerToken",
      "Accept": "application/json"
    }, body: {
      "socket_id": socketId,
      "channel_name": channelName
    });

    if (response.statusCode != 200) {
      print("❌ Auth failed: ${response.body}");
      throw Exception("Auth error ${response.statusCode}");
    }

    final data = jsonDecode(response.body);
    return {"auth": data["auth"]};
  }

  // -------------------- Ping --------------------
  void startPing() {
    stopPing();
    _pingTimer = Timer.periodic(const Duration(seconds: 20), (_) {
      try {
        _channel?.sink.add(jsonEncode({"event": "pusher:ping"}));
      } catch (_) {}
    });
  }

  void stopPing() {
    _pingTimer?.cancel();
    _pingTimer = null;
  }

  // -------------------- Disconnect --------------------
  Future<void> disconnect() async {
    _manualDisconnect = true;
    stopPing();

    try {
      await _channel?.sink.close();
    } catch (_) {}

    _channel = null;
    socketId = null;
    _subscribedCallbacks.clear();
    _channelRefCount.clear();
    _isConnecting = false;
    stopAutoReconnectMonitor();

    print("⛔ Disconnected from Pusher");
  }
}
// class OrdersRealtimeCubit extends Cubit<void> {
//   OrdersRealtimeCubit(this._ordersCubit) : super(null) {
//     _listen();
//   }
//
//   final PusherService _pusher = PusherService();
//   final OrdersCubit _ordersCubit;
//
//   void init(String bearerToken) async {
//     _pusher.bearerToken = token;
//     await _pusher.connect();
//   }
//
//   void _listen() {
//     _pusher.eventStream.listen((event) {
//       final String eventName = event["event"];
//       final String? channel = event["channel"];
//       final dynamic rawData = event["data"];
//
//       if (rawData == null) return;
//
//       final data2 = jsonDecode(rawData);
//
//       // ✅ هنا مكان الكود بتاعك
//       if (eventName == "driver-location-updated") {
//         final newModel = TrackingModel.fromJson(data2);
//
//         _ordersCubit.changeOrderStatus(
//           data2["order"]["status"],
//           model: newModel,
//         );
//
//       } else if (eventName == "order-status-updated") {
//         final status = data2["status"] ?? "";
//         _ordersCubit.changeOrderStatus(status);
//
//       } else if (eventName == "user.order.status.changed" ||
//           eventName == "driver.order.status.changed") {
//         _ordersCubit.changeOrderStatus("status");
//
//       } else if (eventName == "order.created") {
//         _ordersCubit.changeOrderStatus(
//           "created",
//           data: rawData,
//         );
//
//       } else if (eventName == "order.accepted") {
//         _ordersCubit.changeOrderStatus(
//           "deleted",
//           data: rawData,
//         );
//       }
//     });
//   }
// }

class OrdersCubit extends Cubit<OrdersState> {
  late final StreamSubscription _pusherSub;

  OrdersCubit() : super(OrdersInitial()) {
    _listenToPusher();
  }
  static OrdersCubit get(context) => BlocProvider.of(context);
  void _listenToPusher() {
    _pusherSub = PusherService.instance.eventStream.listen((event) {
      final eventName = event["event"];
      final data = event["data"];

      print("...............");
      print("event====== $eventName");
      // print("event====== ${data}");
      if (eventName == "driver-location-updated") {
        final json = jsonDecode(data);
        final model = TrackingModel.fromJson(json);

        emit(ChangeOrderStatus(
            event: eventName, status: json["order"]["status"], model: model));
      }

      if (eventName == "order-status-updated") {
        final json = jsonDecode(data);
        emit(ChangeOrderStatus(event: eventName, status: json["status"]));
      }

      if (eventName == "user.order.status.changed" ||
          eventName == "driver.order.status.changed") {
        OrdersCubit.get(navigatorKey.currentContext)
            .changeOrderStatus(eventName, "status");
      }

      if (eventName == "order.created") {
        OrdersCubit.get(navigatorKey.currentContext)
            .changeOrderStatus(eventName, "created", data: data);
      }
      if (eventName == "order.accepted") {
        OrdersCubit.get(navigatorKey.currentContext)
            .changeOrderStatus(eventName, "deleted", data: data);
      }
    });
  }

  @override
  Future<void> close() {
    _pusherSub.cancel();
    return super.close();
  }

  Connectivity connectivity = Connectivity();
  int? orderId;
  TrackingModel? trackingModel;
  OrdersModel? getOrdersModel;
  Future<void> changeOrderStatus(event, status,
      {TrackingModel? model, var data}) async {
    emit(ChangeOrderStatus(
        event: event, status: status, model: model, data: data));
  }

  Future<void> getOrders() async {
    emit(GetOrdersLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        token = CacheHelper.getString(SharedKeys.token);
        var response = Api().getHttp(
            url: 'orders/index',
            authToken: CacheHelper.getString(SharedKeys.token));
        response
            .then((value) => {
                  getOrdersModel = OrdersModel.fromJson(value),
                  emit(GetOrdersSuccess(getOrdersModel)),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(GetOrdersFailed(error)),
                });
      }
    });
  }

  OrderDetails? getOrdersDetailsModel;
  Future<void> getOrdersDetails(id, context, isHistory) async {
    emit(GetOrdersDetailsLoading());
    showDialog(
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          return Dialog(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(horizontal: 100.w),
              shape: const OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Colors.transparent)),
              child: Center(
                  child: CircularProgressIndicator(
                      color: ColorManager.primaryColor)));
        });
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response = Api().getHttp(url: 'orders/$id/show', authToken: token);
        response
            .then((value) => {
                  MagicRouter.pop(),
                  getOrdersDetailsModel = OrderDetails.fromJson(value),
                  showOrderDetailsDialog(context, getOrdersDetailsModel!.data!,
                      isNotification: "isNotification", isHistory: isHistory),
                  emit(GetOrdersDetailsSuccess(getOrdersDetailsModel)),
                })
            .onError((error, stackTrace) => {
                  // print(error),
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  MagicRouter.pop(),
                  emit(GetOrdersDetailsFailed(error)),
                });
      }
    });
  }

  OrdersHistory? getOrdersHistoryModel;
  Future<void> getOrdersHistory() async {
    emit(GetOrdersHistoryLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();
      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response =
            Api().getHttp(url: 'driver/orders/currentorder', authToken: token);
        response
            .then((value) => {
                  getOrdersHistoryModel = OrdersHistory.fromJson(value),
                  emit(GetOrdersHistorySuccess(getOrdersHistoryModel)),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(GetOrdersHistoryFailed(error)),
                });
      }
    });
  }

  Future<void> deleteOrder(id, context, {isHistory}) async {
    emit(DeleteOrderLoading());
    showDialog(
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          return Dialog(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(horizontal: 100.w),
              shape: const OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Colors.transparent)),
              child: Center(
                  child: CircularProgressIndicator(
                      color: ColorManager.primaryColor)));
        });
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response =
            Api().deleteHttp(url: 'orders/$id/destroy', authToken: token);
        response
            .then((value) async => {
                  // print('orders/$id/destroy'),
                  // print(value),
                  isHistory ? await getOrdersHistory() : await getOrders(),
                  MagicRouter.pop(),
                  // AppCubit.get(context).currentIndex = 1,
                  // MagicRouter.navigateTo(context, AppLayout()),
                  emit(DeleteOrderSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(DeleteOrderFailed(error)),
                });
      }
    });
  }

  Future<void> complainOrder(id, reason, context) async {
    emit(ComplainOrderLoading());
    showDialog(
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          return Dialog(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(horizontal: 100.w),
              shape: const OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Colors.transparent)),
              child: Center(
                  child: CircularProgressIndicator(
                      color: ColorManager.primaryColor)));
        });
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response = Api().postHttp(
            url: 'driver/orders/$id/complain',
            data: {"reason": reason},
            authToken: token);
        response
            .then((value) async => {
                  // MagicRouter.pop(),
                  await getOrders(),
                  emit(ComplainOrderSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  MagicRouter.pop(),
                  emit(ComplainOrderFailed(error)),
                });
      }
    });
  }

  Future<void> complainOrderDelivered(id, reason, context) async {
    emit(ComplainOrderDeliveredLoading());
    showDialog(
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          return Dialog(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(horizontal: 100.w),
              shape: const OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Colors.transparent)),
              child: Center(
                  child: CircularProgressIndicator(
                      color: ColorManager.primaryColor)));
        });
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response = Api().postHttp(
            url: 'driver/order/$id/complainorder',
            data: {"reason": reason},
            authToken: token);
        response
            .then((value) async => {
                  await getOrders(),
                  showToast(
                      msg: "تم تسجيل الاعتراض على السعر بنجاح",
                      state: ToastedStates.SUCCESS),
                  MagicRouter.pop(),
                  MagicRouter.pop(),
                  emit(ComplainOrderDeliveredSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  showToast(
                      msg: error.toString(), state: ToastedStates.WARNING),
                  MagicRouter.pop(),
                  emit(ComplainOrderDeliveredFailed(error)),
                });
      }
    });
  }

  Future<void> rate(id, rate, context) async {
    emit(RateLoading());
    showDialog(
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          return Dialog(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(horizontal: 100.w),
              shape: const OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Colors.transparent)),
              child: Center(
                  child: CircularProgressIndicator(
                      color: ColorManager.primaryColor)));
        });
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response = Api()
            .postHttp(url: 'rate/$id', data: {"rate": rate}, authToken: token);
        response
            .then((value) async => {
                  await getOrders(),
                  showToast(
                      msg: "تم التقييم بنجاح", state: ToastedStates.SUCCESS),
                  emit(RateSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  // MagicRouter.pop(),
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  emit(RateFailed(error)),
                });
      }
    });
  }

  Future<void> cancelOrder(id, context, {isDriver}) async {
    emit(CancelOrderLoading());
    showDialog(
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          return Dialog(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(horizontal: 100.w),
              shape: const OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Colors.transparent)),
              child: Center(
                  child: CircularProgressIndicator(
                      color: ColorManager.primaryColor)));
        });
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response =
            Api().postHttp(url: 'orders/$id/cancel', authToken: token);
        response
            .then((value) async => {
                  // print(isDriver),
                  isDriver != null
                      ? await getOrdersHistory()
                      : await getOrders(),
                  emit(CancelOrderSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  // MagicRouter.pop(),
                  emit(CancelOrderFailed(error)),
                });
      }
    });
  }

  Future<void> reassignDriver(id, context) async {
    emit(ReassignDriverLoading());
    showDialog(
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          return Dialog(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(horizontal: 100.w),
              shape: const OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Colors.transparent)),
              child: Center(
                  child: CircularProgressIndicator(
                      color: ColorManager.primaryColor)));
        });
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response =
            Api().postHttp(url: 'orders/$id/reassign-driver', authToken: token);
        response
            .then((value) async => {
                  showToast(
                      msg: "جاى البحث عن سائق أخر",
                      state: ToastedStates.SUCCESS),
                  emit(ReassignDriverSuccess())
                })
            .onError((error, stackTrace) => {
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  print(error),
                  emit(ReassignDriverFailed(error)),
                });
      }
    });
  }

  Future<void> completeDriver(id, context) async {
    emit(CompleteDriverLoading());
    showDialog(
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          return Dialog(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(horizontal: 100.w),
              shape: const OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Colors.transparent)),
              child: Center(
                  child: CircularProgressIndicator(
                      color: ColorManager.primaryColor)));
        });
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response =
            Api().postHttp(url: 'driver/orders/$id/complete', authToken: token);
        response
            .then((value) async => {
                  MagicRouter.pop(),
                  showToast(
                      msg: "تم تأكيد التسليم بنجاح",
                      state: ToastedStates.SUCCESS),
                  emit(CompleteDriverSuccess())
                })
            .onError((error, stackTrace) => {
                  MagicRouter.pop(),
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  emit(CompleteDriverFailed(error)),
                });
      }
    });
  }

  Future<void> updateLocationDriver(id, latitude, longitude) async {
    emit(UpdateLocationDriverLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response = Api().postHttp(
            url: 'driver/orders/$id/location',
            data: {"latitude": latitude, "longitude": longitude},
            authToken: token);
        response
            .then((value) async => {emit(UpdateLocationDriverSuccess())})
            .onError((error, stackTrace) => {
                  print(error),
                  emit(UpdateLocationDriverFailed(error)),
                });
      }
    });
  }

  Future<void> increaseFee(id, newPrice, context) async {
    emit(IncreaseFeeLoading());
    showDialog(
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          return Dialog(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(horizontal: 100.w),
              shape: const OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Colors.transparent)),
              child: Center(
                  child: CircularProgressIndicator(
                      color: ColorManager.primaryColor)));
        });
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response = Api().postHttp(
            url: 'orders/$id/increase-fee',
            authToken: token,
            data: {"new_price": newPrice});
        response
            .then((value) async => {
                  MagicRouter.pop(),
                  Navigator.of(context).pop(true),
                  showToast(msg: value["msg"], state: ToastedStates.SUCCESS),
                  emit(IncreaseFeeSuccess())
                })
            .onError((error, stackTrace) => {
                  print(error),
                  MagicRouter.pop(),
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  emit(IncreaseFeeFailed(error)),
                });
      }
    });
  }

  Future<void> settlementRequest(context) async {
    showDialog(
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          return Dialog(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(horizontal: 100.w),
              shape: const OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Colors.transparent)),
              child:
                  CircularProgressIndicator(color: ColorManager.primaryColor));
        });
    emit(SettlementRequestLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();
      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response =
            Api().postHttp(url: 'settlement/request', authToken: token);
        response
            .then((value) => {
                  MagicRouter.pop(),
                  MagicRouter.pop(),
                  showDialog(
                      context: context,
                      builder: (context) =>
                          const ChangeDialog(text: "تم ارسال الطلب بنجاح!")),
                  emit(SettlementRequestSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(SettlementRequestFailed(error)),
                });
      }
    });
  }

  DeliveryPricing? deliveryPricingData;
  Future<void> deliveryPricing(type) async {
    emit(GetDeliveryPricingLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        // print('delivery-pricings${type != null ? "?vehicle_type=van" : ""}');
        var response = Api().getHttp(
            url: 'delivery-pricings${type != null ? "?vehicle_type=van" : ""}',
            authToken: token);
        response
            .then((value) => {
                  deliveryPricingData = DeliveryPricing.fromJson(value),
                  emit(GetDeliveryPricingSuccess(deliveryPricingData)),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(GetDeliveryPricingFailed(error)),
                });
      }
    });
  }

  ActiveOrder? activeOrder;
  Future<ActiveOrder?> checkActiveOrder(id) async {
    emit(CheckActiveOrderLoading());
    final result = await connectivity.checkConnectivity();
    if (result.contains(ConnectivityResult.none)) {
      emit(NetworkFailed("Check your internet connection and try again"));
      return null;
    }
    try {
      final response = await Api()
          .getHttp(url: 'active-order-check?order_id=$id', authToken: token);
      // print(response);
      activeOrder = ActiveOrder.fromJson(response);
      emit(CheckActiveOrderSuccess());
      return activeOrder;
    } catch (error) {
      print(error);
      emit(CheckActiveOrderFailed(error));
      return null;
    }
  }

  Future<void> addOrder(
      orderType,
      deliveryType,
      price,
      deliveryFee,
      pickupCity,
      pickupArea,
      pickupPhone,
      deliveryCity,
      deliveryArea,
      deliveryPhone,
      vehicleType,
      pickupLatitude,
      pickupLongitude,
      deliveryLatitude,
      deliveryLongitude,
      notes,
      packageImage,
      context) async {
    emit(AddOrderLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        // print({
        //   "order_type": orderType,
        //   "delivery_type": deliveryType,
        //   "price": price,
        //   "delivery_fee": deliveryFee,
        //   "vehicle_type": vehicleType,
        //   "pickup_city": pickupCity,
        //   "pickup_area": pickupArea,
        //   "pickup_phone": pickupPhone,
        //   "delivery_city": deliveryCity,
        //   "delivery_area": deliveryArea,
        //   "delivery_phone": deliveryPhone,
        //   "pickup_latitude": pickupLatitude,
        //   "pickup_longitude": pickupLongitude,
        //   "delivery_latitude": deliveryLatitude,
        //   "delivery_longitude": deliveryLongitude,
        //   "notes": notes,
        //   if (packageImage != null)
        //     "package_image": await MultipartFile.fromFile(packageImage.path,
        //         filename: packageImage.path.split('/').last),
        // });
        FormData formData;
        formData = FormData.fromMap({
          "order_type": orderType,
          "delivery_type": deliveryType,
          "price": price,
          "delivery_fee": deliveryFee,
          "vehicle_type": vehicleType,
          "pickup_city": pickupCity,
          "pickup_area": pickupArea,
          "pickup_phone": pickupPhone,
          "delivery_city": deliveryCity,
          "delivery_area": deliveryArea,
          "delivery_phone": deliveryPhone,
          if (pickupLatitude != null) "pickup_latitude": pickupLatitude,
          if (pickupLongitude != null) "pickup_longitude": pickupLongitude,
          if (deliveryLatitude != null) "delivery_latitude": deliveryLatitude,
          if (deliveryLongitude != null)
            "delivery_longitude": deliveryLongitude,
          "notes": notes,
          if (packageImage != null)
            "package_image": await MultipartFile.fromFile(packageImage.path,
                filename: packageImage.path.split('/').last),
        });
        var response = Api()
            .postFormDataHttp(url: 'orders', data: formData, authToken: token);
        response
            .then((value) => {
                  emit(AddOrderSuccess()),
                  MagicRouter.navigateAndPopAll(
                      OrderDetail(orderId: value["data"]["id"])),
                  getOrders()
                })
            .onError((error, stackTrace) => {
                  print(error),
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  emit(AddOrderFailed(error)),
                });
      }
    });
  }

  Future<void> editOrder(
      id,
      orderType,
      deliveryType,
      price,
      deliveryFee,
      pickupCity,
      pickupArea,
      pickupPhone,
      deliveryCity,
      deliveryArea,
      deliveryPhone,
      vehicleType,
      pickupLatitude,
      pickupLongitude,
      deliveryLatitude,
      deliveryLongitude,
      notes,
      packageImage,
      context) async {
    emit(EditOrderLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        print('orders/$id/update');
        print({
          if (orderType != null) "order_type": orderType,
          if (deliveryType != null) "delivery_type": deliveryType,
          if (price != null) "price": price,
          if (deliveryFee != null) "delivery_fee": deliveryFee,
          if (vehicleType != null) "vehicle_type": vehicleType,
          if (pickupCity != null) "pickup_city": pickupCity,
          if (pickupArea != null) "pickup_area": pickupArea,
          if (pickupPhone != null) "pickup_phone": pickupPhone,
          if (deliveryCity != null) "delivery_city": deliveryCity,
          if (deliveryArea != null) "delivery_area": deliveryArea,
          if (deliveryPhone != null) "delivery_phone": deliveryPhone,
          if (pickupLatitude != null) "pickup_latitude": pickupLatitude,
          if (pickupLongitude != null) "pickup_longitude": pickupLongitude,
          if (deliveryLatitude != null) "delivery_latitude": deliveryLatitude,
          if (deliveryLongitude != null)
            "delivery_longitude": deliveryLongitude,
          if (notes != null) "notes": notes,
          if (packageImage != null)
            "package_image": packageImage.toString().contains("https:")
                ? packageImage
                : await MultipartFile.fromFile(packageImage.path,
                    filename: packageImage.path.split('/').last)
        });
        FormData formData;
        formData = FormData.fromMap({
          if (orderType != null) "order_type": orderType,
          if (deliveryType != null) "delivery_type": deliveryType,
          if (price != null) "price": price,
          if (deliveryFee != null) "delivery_fee": deliveryFee,
          if (vehicleType != null) "vehicle_type": vehicleType,
          if (pickupCity != null) "pickup_city": pickupCity,
          if (pickupArea != null) "pickup_area": pickupArea,
          if (pickupPhone != null) "pickup_phone": pickupPhone,
          if (deliveryCity != null) "delivery_city": deliveryCity,
          if (deliveryArea != null) "delivery_area": deliveryArea,
          if (deliveryPhone != null) "delivery_phone": deliveryPhone,
          if (pickupLatitude != null) "pickup_latitude": pickupLatitude,
          if (pickupLongitude != null) "pickup_longitude": pickupLongitude,
          if (deliveryLatitude != null) "delivery_latitude": deliveryLatitude,
          if (deliveryLongitude != null)
            "delivery_longitude": deliveryLongitude,
          if (notes != null) "notes": notes,
          if (packageImage != null)
            "package_image": packageImage.toString().contains("https:")
                ? packageImage
                : await MultipartFile.fromFile(packageImage.path,
                    filename: packageImage.path.split('/').last)
        });
        var response = Api().postFormDataHttp(
            url: 'orders/$id/update?_method=PUT',
            data: formData,
            authToken: token);
        response
            .then((value) async => {
                  print(value), MagicRouter.pop(),
                  await getOrders(),
                  showToast(
                      msg: "تم التعديل بنجاح", state: ToastedStates.SUCCESS),
                  emit(EditOrderSuccess()),
                  // showDialog(
                  //     context: context,
                  //     builder: (context) =>
                  //         ConfirmOrderDialog(orderId: value["data"]["id"])),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  emit(EditOrderFailed(error)),
                });
      }
    });
  }

  List<DataOrder> filterOrdersByStatus(String status) {
    if (getOrdersModel == null || getOrdersModel!.data == null) return [];
    return getOrdersModel!.data!
        .where((order) => order.status == status)
        .toList();
  }

  List<DataHistory> filterOrdersHistoryByStatus(String status) {
    if (getOrdersHistoryModel == null || getOrdersHistoryModel!.data == null) {
      return [];
    }
    return getOrdersHistoryModel!.data!
        .where((order) => order.status == status)
        .toList();
  }
}
