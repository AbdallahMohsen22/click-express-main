import 'dart:convert';

import 'package:click_express/core/const/const.dart';
import 'package:click_express/features/layout/layout.dart';
import 'package:click_express/features/notification/servises.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart'
    show FirebaseMessaging, RemoteMessage;
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../core/data/local/cacheHelper.dart';
import '../../core/keys/keys.dart';
import '../../core/router/router.dart';
import '../../firebase_options.dart';
import '../layout/cubit/app_cubit.dart';

class FCMProvider {
  static BuildContext? _context;

  static void setContext(BuildContext context) {
    _context = context;
  }

  /// Tap on notification
  static Future<void> onTapNotification(
      {NotificationResponse? response, RemoteMessage? message}) async {
    if (_context == null) return;

    AppCubit.get(navigatorKey.currentContext).currentIndex = 3;
    token = CacheHelper.getString(SharedKeys.token);
    MagicRouter.navigateAndPopAll(AppLayout());
  }

  /// Background & Terminated
  @pragma('vm:entry-point')
  static Future<void> backgroundHandler(RemoteMessage message) async {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
    print(message.toMap());
    final String title =
        message.notification?.title ?? message.data['title'] ?? 'إشعار جديد';

    final String body =
        message.notification?.body ?? message.data['body'] ?? '';

    await FirebaseService.localNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      FirebaseService.notificationDetails(),
      payload: message.data.toString(),
    );
  }

  /// Foreground
  static Future<void> onMessage() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      final String title =
          message.notification?.title ?? message.data['title'] ?? 'إشعار جديد';

      final String body =
          message.notification?.body ?? message.data['body'] ?? '';

      await FirebaseService.localNotificationsPlugin.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title,
        body,
        FirebaseService.notificationDetails(),
        payload: message.data.toString(),
      );
    });
  }
}
