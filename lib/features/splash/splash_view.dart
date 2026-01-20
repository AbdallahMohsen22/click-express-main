import 'package:click_express/core/const/const.dart';
import 'package:click_express/features/layout/layout.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/app_images/app_images.dart';
import '../../core/data/local/cacheHelper.dart';
import '../../core/keys/keys.dart';
import '../../core/router/router.dart';
import '../auth/auth.dart';
import '../auth/cubit/auth_cubit.dart';
import '../layout/cubit/app_cubit.dart';
import '../notification/provider.dart';
import '../notification/servises.dart';
import '../onboarding/view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      Stream<RemoteMessage> stream = FirebaseMessaging.onMessageOpenedApp;
      stream.listen((RemoteMessage event) async {
        // NotificationCubit.get(navigatorKey.currentContext).getNotification();
        AppCubit.get(navigatorKey.currentContext).currentIndex = 3;
        MagicRouter.navigateAndPopAll(const AppLayout());
      });
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        RemoteMessage? message =
            await FirebaseService.firebaseMessaging.getInitialMessage();
        Future.delayed(const Duration(milliseconds: 1000), () async {
          if (message != null) {
            // NotificationCubit.get(navigatorKey.currentContext)
            //     .getNotification();
            AppCubit.get(navigatorKey.currentContext).currentIndex = 3;
            MagicRouter.navigateAndPopAll(const AppLayout());
          } else {}
        });
      });
      // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage event) async {
      //   AppCubit.get(navigatorKey.currentContext).currentIndex = 3;
      //   MagicRouter.navigateAndPopAll(const AppLayout());
      //   NotificationCubit.get(navigatorKey.currentContext).getNotification();
      // });

      WidgetsBinding.instance.addPostFrameCallback((_) {
        FCMProvider.setContext(context);
      });
      await Future.delayed(const Duration(seconds: 2));
      token = CacheHelper.getString(SharedKeys.token);
      if (token == null || token == "") {
        MagicRouter.navigateAndPopAll(const Onboarding());
        return;
      }
      final authCubit = AuthCubit.get(context);
      await authCubit.getUserData();

      final model = authCubit.getUserDataModel;

      if (model != null && model.data != null) {
        if (model.data!.isActive == 0) {
          MagicRouter.navigateAndPopAll(ConfirmCaptains());
        } else {
          MagicRouter.navigateAndPopAll(const AppLayout());
        }
      } else {
        MagicRouter.navigateAndPopAll(const Onboarding());
      }
    } catch (e) {
      MagicRouter.navigateAndPopAll(const Onboarding());
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.white,
              statusBarIconBrightness: Brightness.dark),
          leading: const SizedBox(),
          toolbarHeight: 0),
      body: Center(
        child: Image.asset(AppImages.logo,
            fit: BoxFit.contain, height: 200.h, width: 200.h),
      ),
    );
  }
}
