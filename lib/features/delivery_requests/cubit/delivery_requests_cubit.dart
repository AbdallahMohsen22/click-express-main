import 'dart:async';
import 'package:click_express/core/const/const.dart';
import 'package:click_express/core/dialoges/toast.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/color_manager/color_manager.dart';
import '../../../core/data/api/api.dart';
import '../../../core/models/delivery_requests_model.dart';
import '../../../core/router/router.dart';
part 'delivery_requests_state.dart';

class DeliveryRequestsCubit extends Cubit<DeliveryRequestsState> {
  DeliveryRequestsCubit() : super(DeliveryRequestsInitial());
  static DeliveryRequestsCubit get(context) => BlocProvider.of(context);

  Connectivity connectivity = Connectivity();

  DeliveryRequestsModel? getDeliveryRequestsModel;
  Future<DeliveryRequestsModel?> getDeliveryRequests({String? refresh}) async {
    if (refresh == null) emit(GetDeliveryRequestsLoading());

    final result = await connectivity.checkConnectivity();

    if (result.contains(ConnectivityResult.none)) {
      emit(NetworkFailed("Check your internet connection and try again"));
      return null;
    }

    try {
      final value = await Api().getHttp(url: 'driver/orders', authToken: token);
      getDeliveryRequestsModel = DeliveryRequestsModel.fromJson(value);

      if (refresh == null) {
        emit(GetDeliveryRequestsSuccess(getDeliveryRequestsModel));
      }

      return getDeliveryRequestsModel;
    } catch (error) {
      print(error);
      emit(GetDeliveryRequestsFailed(error));
      return null;
    }
  }

  Future<void> ignoreOrder(id, context) async {
    emit(IgnoreOrderLoading());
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
            Api().postHttp(url: 'orders/$id/ignore', authToken: token);
        response
            .then((value) async => {
                  await getDeliveryRequests(),
                  MagicRouter.pop(),
                  emit(IgnoreOrderSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(IgnoreOrderFailed(error)),
                });
      }
    });
  }

  Future<void> acceptOrder(id, context) async {
    emit(AcceptOrderLoading());
    final result = await connectivity.checkConnectivity();

    if (result.contains(ConnectivityResult.none)) {
      emit(NetworkFailed("Check your internet connection and try again"));
      return;
    }

    try {
      // print(id);
      // print(token);
      await Api().postHttp(url: 'driver/orders/$id/accept', authToken: token);

      getDeliveryRequests(refresh: "refresh");
      emit(AcceptOrderSuccess());
    } catch (error) {
      getDeliveryRequests();
      showToast(msg: error.toString(), state: ToastedStates.ERROR);
      emit(AcceptOrderFailed(error));
    }
  }
}
