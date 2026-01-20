import 'dart:async';
import 'package:click_express/core/const/const.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/data/api/api.dart';
import '../../../core/dialoges/toast.dart';
part 'track_order_state.dart';

class TrackOrderCubit extends Cubit<TrackOrderState> {
  TrackOrderCubit() : super(TrackOrderInitial());
  static TrackOrderCubit get(context) => BlocProvider.of(context);

  Connectivity connectivity = Connectivity();

  Future<void> confirmPickup(id, trackingCode, context) async {
    emit(ConfirmPickupLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response = Api().postHttp(
            url: 'driver/orders/$id/confirm-pickup',
            data: {"tracking_code": trackingCode},
            authToken: token);
        response
            .then((value) => {
                  Navigator.of(context).pop(true),
                  emit(ConfirmPickupSuccess()),
                })
            .onError((error, stackTrace) => {
                  showToast(msg: error.toString(), state: ToastedStates.ERROR),
                  emit(ConfirmPickupFailed(error)),
                });
      }
    });
  }
}
