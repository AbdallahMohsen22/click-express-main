import 'dart:async';
import 'dart:ui';
import 'package:click_express/core/data/api/api.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geolocator/geolocator.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> checkAndStartLocationService(
    BuildContext context, int orderId, String token) async {
  // تحقق من إذن اللوكيشن
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission != LocationPermission.always) {
    await Geolocator.openAppSettings();
    return;
  }

  if (permission == LocationPermission.denied ||
      permission == LocationPermission.deniedForever) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("يجب السماح للتطبيق بالوصول إلى الموقع")),
      );
      return;
    }
  }
  if (permission == LocationPermission.whileInUse) {
    permission = await Geolocator.requestPermission();
  }
  bool isLocationEnabled = await Geolocator.isLocationServiceEnabled();
  if (!isLocationEnabled) {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("تشغيل الموقع"),
        content: const Text("الرجاء تفعيل خدمة الموقع (GPS) للمتابعة"),
        actions: [
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await Geolocator.openLocationSettings();
            },
            child: const Text("فتح الإعدادات"),
          ),
        ],
      ),
    );

    Timer.periodic(const Duration(seconds: 1), (timer) async {
      bool nowEnabled = await Geolocator.isLocationServiceEnabled();
      if (nowEnabled) {
        timer.cancel();
        if (context.mounted) {}
        await initializeService(orderId, token);
      }
    });

    return;
  }
  await initializeService(orderId, token);
}

Future<void> initializeService(int orderId, String token) async {
  final service = FlutterBackgroundService();

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'driver_location_channel', 'Driver Location Tracking',
      description: 'تتبع موقع السائق أثناء التوصيل',
      playSound: false,
      enableVibration: false,
      importance: Importance.max);

  const android = AndroidInitializationSettings('@mipmap/ic_launcher');
  const iOS = DarwinInitializationSettings();
  await flutterLocalNotificationsPlugin
      .initialize(const InitializationSettings(android: android, iOS: iOS));

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  await service.configure(
      androidConfiguration: AndroidConfiguration(
          onStart: onStart,
          isForegroundMode: true,
          autoStart: true,
          autoStartOnBoot: true,
          notificationChannelId: channel.id,
          foregroundServiceNotificationId: 888,
          foregroundServiceTypes: [AndroidForegroundType.location]),
      iosConfiguration: IosConfiguration(
          autoStart: false,
          onForeground: onStart,
          onBackground: onIosBackground));

  await service.startService();

  service.invoke("setData", {"orderId": orderId, "token": token});
}

// iOS Background handler
@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  return true;
}

@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  DartPluginRegistrant.ensureInitialized();

  if (service is AndroidServiceInstance) {
    service.setAsForegroundService();
    service.setAutoStartOnBootMode(true);
  }

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'driver_location_channel', 'Driver Location Tracking',
      description: '🚗 يتم تتبع موقعك الآن',
      importance: Importance.max,
      playSound: false,
      enableVibration: false);

  final androidDetails = AndroidNotificationDetails(
    channel.id,
    channel.name,
    channelDescription: channel.description,
    importance: Importance.max,
    priority: Priority.max,
    ongoing: true,
    autoCancel: false,
    playSound: false,
    enableVibration: false,
    showWhen: true,
  );

  final notificationDetails = NotificationDetails(android: androidDetails);

  await flutterLocalNotificationsPlugin.show(
      888, 'Click Express', '🚗 يتم تتبع موقعك الآن', notificationDetails);

  int? orderId;
  String? token;

  service.on("setData").listen((event) {
    orderId = event?["orderId"];
    token = event?["token"];
  });
  final dio = Dio();
  StreamSubscription<Position>? positionStream;

  positionStream = Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.bestForNavigation, distanceFilter: 30))
      .listen((position) async {
    if (orderId == null || token == null) return;

    try {
      await dio.post(
        '${baseUrl}driver/orders/$orderId/location',
        data: {"latitude": position.latitude, "longitude": position.longitude},
        options: Options(headers: {
          "Authorization": 'Bearer $token',
          "Accept": "application/json"
        }),
      );
      // print(res);
    } catch (_) {}
  });
  service.on("stopService").listen((event) async {
    await positionStream?.cancel();
    service.stopSelf();
  });
  // Timer.periodic(const Duration(seconds: 20), (timer) async {
  //   if (orderId == null || token == null) return;
  //
  //   try {
  //     final pos = await Geolocator.getCurrentPosition(
  //         desiredAccuracy: LocationAccuracy.high);
  //
  //     var res = await dio.post(
  //       '${baseUrl}driver/orders/$orderId/location',
  //       data: {"latitude": pos.latitude, "longitude": pos.longitude},
  //       options: Options(headers: {
  //         "Authorization": 'Bearer $token',
  //         "Accept": "application/json"
  //       }),
  //     );
  //     // print(res);
  //   } catch (e) {
  //     // print("❌ Failed to send location: $e");
  //   }
  // });
}

@pragma('vm:entry-point')
Future<void> stopBackgroundService() async {
  final service = FlutterBackgroundService();
  if (await service.isRunning()) {
    await flutterLocalNotificationsPlugin.cancel(888);
    service.invoke("stopService");
  }
}
