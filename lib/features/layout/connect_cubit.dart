import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:io';
import 'connect_state.dart';

class CheckConnectCubit extends Cubit<CheckConnectionState> {
  CheckConnectCubit() : super(LoadingConnection());
  final connectivity = Connectivity();
  bool? hasConnected;

  initialConnection() async {
    connectivity.onConnectivityChanged
        .listen((List<ConnectivityResult> results) {
      final result =
          results.isNotEmpty ? results.first : ConnectivityResult.none;
      connectChange(result);
    });
  }

  void connectChange(ConnectivityResult result) {
    checkConnection(result);
  }

  Future<bool?> checkConnection(ConnectivityResult result) async {
    final result = await connectivity.checkConnectivity();
    if (result.contains(ConnectivityResult.none)) {
      hasConnected = false;
      emit(DisConnect());
    } else {
      try {
        // بنجرب نعمل lookup على google
        final result = await InternetAddress.lookup('google.com');
        if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
          hasConnected = true;
          emit(Connect());
          return true; // فيه إنترنت فعلاً
        }
        return false;
      } on SocketException catch (_) {
        emit(DisConnectNet());
        return false; // فيه شبكة بس مفيش نت
      }
    }
    return null;
  }
}
