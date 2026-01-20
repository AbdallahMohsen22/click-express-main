import 'dart:io';
import 'package:android_intent_plus/android_intent.dart';
import 'package:click_express/features/balance/cubit/balance_cubit.dart';
import 'package:click_express/features/layout/layout.dart';
import 'package:click_express/features/orders/cubit/orders_cubit.dart';
import 'package:click_express/features/support/cubit/support_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'core/const/bloc_observer.dart';
import 'core/const/const.dart';
import 'core/data/local/cacheHelper.dart';
import 'core/keys/keys.dart';
import 'core/router/router.dart';
import 'features/auth/cubit/auth_cubit.dart';
import 'features/delivery_requests/cubit/delivery_requests_cubit.dart';
import 'features/layout/connect_cubit.dart';
import 'features/layout/cubit/app_cubit.dart';
import 'features/notification/cubit/notification_cubit.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'features/notification/servises.dart';
import 'features/splash/splash_view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'features/track_order/cubit/track_order_cubit.dart';
import 'firebase_options.dart';
import 'package:permission_handler/permission_handler.dart';

Future<bool> isBatteryOptimizationDisabled() async {
  if (!Platform.isAndroid) return true;

  try {
    final isIgnoring = await Permission.ignoreBatteryOptimizations.isGranted;
    return isIgnoring;
  } catch (e) {
    print("⚠️ Check battery optimization error: $e");
    return false;
  }
}

Future<void> openBatteryOptimizationSettings() async {
  if (!Platform.isAndroid) return;

  final intent = AndroidIntent(
      action: 'android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS');
  await intent.launch();
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Handling a background message: ${message.messageId}");
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = SimpleBlocObserver();
  await EasyLocalization.ensureInitialized();
  await Geolocator.isLocationServiceEnabled();
  await CacheHelper.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseMessaging.instance.setAutoInitEnabled(true);
  await _initServices();
  final shownBatteryDialog =
      CacheHelper.getBool(SharedKeys.batteryDialogShown) ?? false;

  if (!shownBatteryDialog && Platform.isAndroid) {
    final ignored = await isBatteryOptimizationDisabled();
    if (!ignored) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
          const SnackBar(
              content: Text(
                  '⚙️ من فضلك استثنِ التطبيق من تحسين البطارية ليعمل التحديث التلقائي دائمًا'),
              duration: Duration(seconds: 5)),
        );
      });

      await Future.delayed(const Duration(seconds: 2));
      await openBatteryOptimizationSettings();
      CacheHelper.putBool(SharedKeys.batteryDialogShown, true);
    }
  }

  if (!await Permission.systemAlertWindow.isGranted) {
    await Permission.systemAlertWindow.request();
  }

  token = CacheHelper.getString(SharedKeys.token);
  type = CacheHelper.getString(SharedKeys.type);
  remember = CacheHelper.getBool(SharedKeys.remember);
  id = CacheHelper.getString(SharedKeys.userId);
  // print(token);
  runApp(EasyLocalization(
      saveLocale: true,
      supportedLocales: const [Locale('en', ''), Locale('ar', '')],
      path: 'translations',
      fallbackLocale: const Locale('ar', ''),
      startLocale: const Locale('ar', ''),
      child: const MyApp()));
  @pragma('vm:entry-point')
  void not() {
    FirebaseMessaging.onMessageOpenedApp.listen((event) async {
      AppCubit.get(navigatorKey.currentContext!).currentIndex = 3;
      Navigator.push(navigatorKey.currentContext!,
          MaterialPageRoute(builder: (context) => AppLayout()));
    });
  }
}

Future<void> _initServices() async {
  try {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
            alert: true, badge: true, sound: true);

    await FirebaseService.initializeFirebase();
    // await FirebaseService.onBackgroundMsg();
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true);

    print('User granted permission: ${settings.authorizationStatus}');
    // print('${CacheHelper.getString(SharedKeys.userId)}');
    // print('${CacheHelper.getString(SharedKeys.userId) != ""}');
    var userId = await messaging.getToken();
    CacheHelper.putString(SharedKeys.userId, userId);
    id = CacheHelper.getString(SharedKeys.userId);
  } on SocketException {
    // print("No internet connection on init ❌");
  } catch (e) {
    // print("Init error: $e");
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AppCubit()),
        BlocProvider(
            create: (context) => CheckConnectCubit()..initialConnection()),
        BlocProvider(create: (context) => TrackOrderCubit()),
        BlocProvider(create: (context) => DeliveryRequestsCubit()),
        BlocProvider(create: (context) => BalanceCubit()),
        BlocProvider(create: (context) => OrdersCubit()),
        // BlocProvider(
        //   create: (context) => OrdersRealtimeCubit(
        //     context.read<OrdersCubit>(),
        //   )..init(token!),
        // ),
        BlocProvider(create: (context) => NotificationCubit()),
        BlocProvider(create: (context) => SupportCubit()),
        BlocProvider(
            create: (context) => AuthCubit()
              ..startAutoUpdate(context.read<AppCubit>().accountType, context)),
      ],
      child: ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (BuildContext context, Widget? child) {
            return MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: const TextScaler.linear(1.0)),
                child: MaterialApp(
                    restorationScopeId: "app",
                    debugShowCheckedModeBanner: false,
                    localizationsDelegates: context.localizationDelegates,
                    locale: context.locale,
                    supportedLocales: const [Locale('en'), Locale('ar')],
                    navigatorKey: navigatorKey,
                    home: const SplashScreen()));
          }),
    );
  }
}
