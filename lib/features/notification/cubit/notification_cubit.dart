import 'dart:async';
import 'package:click_express/core/const/const.dart';
import 'package:click_express/core/router/router.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/color_manager/color_manager.dart';
import '../../../core/data/api/api.dart';
import '../../../core/data/local/cacheHelper.dart';
import '../../../core/keys/keys.dart';
import '../../../core/models/notification_model.dart' as prefix;
part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationInitial());
  static NotificationCubit get(context) => BlocProvider.of(context);

  Connectivity connectivity = Connectivity();

  prefix.NotificationModel? getNotificationModel;
  Future<void> getNotification() async {
    emit(GetNotificationLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();
      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        token = CacheHelper.getString(SharedKeys.token);
        var response = Api().getHttp(url: 'notifications', authToken: CacheHelper.getString(SharedKeys.token));
        response
            .then((value) => {
                  // print(value),
                  // print(token),
                  getNotificationModel =
                      prefix.NotificationModel.fromJson(value),
                  emit(GetNotificationSuccess(getNotificationModel)),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(GetNotificationFailed(error)),
                });
      }
    });
  }

  Future<void> readNotification() async {
    emit(ReadNotificationLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        token = CacheHelper.getString(SharedKeys.token);
        var response =
            Api().postHttp(url: 'notifications/read', authToken: CacheHelper.getString(SharedKeys.token));
        response
            .then((value) => {
                  emit(ReadNotificationSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(ReadNotificationFailed(error)),
                });
      }
    });
  }

  Future<void> deleteNotification(context, {date}) async {
    emit(DeleteNotificationLoading());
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
        // print('notifications/destroy${date != null ? "?date=$date" : ""}');
        var response = Api().deleteHttp(
            url: 'notifications/destroy${date != null ? "?date=$date" : ""}',
            authToken: token);
        response
            .then((value) async => {
                  await getNotification(),
                  MagicRouter.pop(),
                  MagicRouter.pop(),
                  emit(DeleteNotificationSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  MagicRouter.pop(),
                  emit(DeleteNotificationFailed(error)),
                });
      }
    });
  }
}
