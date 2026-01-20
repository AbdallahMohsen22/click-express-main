import 'dart:async';
import 'package:click_express/core/dialoges/toast.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/const/const.dart';
import '../../../core/data/api/api.dart';
import '../../../core/models/ads.dart';
import '../../../core/models/reposts_model.dart';
import '../../../core/models/support.dart';
import '../../layout/cubit/app_cubit.dart';
part 'support_state.dart';

void launchUrlApp(String url) async {
  await canLaunch(url) ? await launch(url) : throw 'Could not launch $url';
}

Future<void> launchUrlCustom(String url) async {
  final Uri uri = Uri.parse(url);

  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception('Could not launch $url');
  }
}

class SupportCubit extends Cubit<SupportState> {
  SupportCubit() : super(SupportInitial());
  static SupportCubit get(context) => BlocProvider.of(context);
  Connectivity connectivity = Connectivity();
  Ads? getAdsModel;
  Future<void> getAds() async {
    emit(GetAdsLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response = Api().getHttp(url: 'ads', authToken: token);
        response
            .then((value) => {
                  getAdsModel = Ads.fromJson(value),
                  emit(GetAdsSuccess(getAdsModel)),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(GetAdsFailed(error)),
                });
      }
    });
  }

  Support? getSupportModel;
  Future<void> getSupport() async {
    emit(GetSupportLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response = Api().getHttp(url: 'support/info', authToken: token);
        response
            .then((value) => {
                  getSupportModel = Support.fromJson(value),
                  emit(GetSupportSuccess(getSupportModel))
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(GetSupportFailed(error)),
                });
      }
    });
  }

  ReportsModel? getReportsModel;
  Future<void> getReports(context) async {
    emit(GetReportsLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        // print(
        //     '${AppCubit.get(context).accountType != 3 ? "user" : "driver"}/reports/summary');
        var response = Api().getHttp(
            url:
                '${AppCubit.get(context).accountType != 3 ? "user" : "driver"}/reports/summary',
            authToken: token);
        response
            .then((value) => {
                  // print(value),
                  getReportsModel = ReportsModel.fromJson(value),
                  emit(GetReportsSuccess(getReportsModel)),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(GetReportsFailed(error)),
                });
      }
    });
  }

  Future<void> sendFeedback(message) async {
    emit(SendFeedbackLoading());
    connectivity.checkConnectivity().then((value) async {
      final result = await connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        emit(NetworkFailed("Check your internet connection and try again"));
      } else {
        var response = Api().postFormDataHttp(
            url: 'support/feedback',
            data: {"message": message},
            authToken: token);
        response
            .then((value) => {
                  showToast(
                      msg: "تم ارسال ملاحظتك بنجاح",
                      state: ToastedStates.SUCCESS),
                  emit(SendFeedbackSuccess()),
                })
            .onError((error, stackTrace) => {
                  print(error),
                  emit(SendFeedbackFailed(error)),
                });
      }
    });
  }
}
