import 'dart:async';
import 'package:click_express/core/const/const.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/data/api/api.dart';
import '../../../core/models/balance_model.dart';
part 'balance_state.dart';

class BalanceCubit extends Cubit<BalanceState> {
  BalanceCubit() : super(BalanceInitial());
  static BalanceCubit get(context) => BlocProvider.of(context);

  Connectivity connectivity = Connectivity();

  BalanceModel? getBalanceModel;
  Future<void> getBalance() async {
    emit(GetBalanceLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response =
            Api().getHttp(url: 'subscription/summary', authToken: token);
        response
            .then((value) => {
                  // print(value),
                  getBalanceModel = BalanceModel.fromJson(value),
                  emit(GetBalanceSuccess(getBalanceModel)),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(GetBalanceFailed(error)),
                });
      }
    });
  }
}
