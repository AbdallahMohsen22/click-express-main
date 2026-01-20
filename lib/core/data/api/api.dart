import 'package:click_express/features/auth/auth.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../const/const.dart';
import '../../keys/keys.dart';
import '../../router/router.dart';
import '../local/cacheHelper.dart';

// String baseUrl = 'https://click.metafortech.com/api/';
String baseUrl = 'https://admin.clickexpress.delivery/api/';

class Api {
  Future getHttp({authToken, url}) async {
    try {
      var response = await Dio().get(baseUrl + url,
          options: Options(
            headers: {
              if (authToken != null) "Authorization": 'Bearer $authToken',
              "Accept": "application/json",
            },
          ));
      if (response.statusCode == 200 || response.statusCode == 201) {
        var productsList = response.data;
        return productsList;
      } else {
        return '';
      }
    } on DioException catch (e) {
      if (e.response!.statusMessage.toString() == 'Unauthorized') {
        token = '';
        token = CacheHelper.putString(SharedKeys.token, '');
        MagicRouter.navigateAndPopAll(Login());
      }
      if (e.response!.statusCode == 401) {
      } else {
        throw e.response!.data["message"] ?? (e.response!).data["msg"];
      }
    }
  }

  Future<dynamic> postHttp({required url, data, authToken, queryParams}) async {
    try {
      var response = await Dio().post('$baseUrl$url',
          queryParameters: data,
          options: Options(
            headers: {
              "Authorization": 'Bearer $authToken',
              "Accept": "application/json"
            },
          ));

      if (response.statusCode == 200) {
        return response.data;
      }
    } on DioException catch (e) {
      // if (e.response!.statusMessage.toString() == 'Unauthorized') {
      //   token = '';
      //   token = CacheHelper.putString(SharedKeys.token, '');
      //   MagicRouter.navigateAndPopAll(Login());
      // }
      if (e.response!.statusCode == 401) {}
      throw e.response!.data["message"] ?? (e.response!).data["msg"];
    }
  }

  Future<dynamic> postFormDataHttp(
      {required url, data, authToken, queryParams}) async {
    try {
      var response = await Dio().post('$baseUrl$url',
          data: data,
          options: Options(headers: {
            "Authorization": 'Bearer $authToken',
            "Accept": "application/json"
          }));
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      }
    } on DioException catch (e) {
      throw e.response!.data["message"] ?? (e.response!).data["msg"];
    }
  }

  Future<dynamic> postDataHttp(
      {required url, data, authToken, queryParams}) async {
    try {
      var response = await Dio().post('$baseUrl$url',
          data: data,
          queryParameters: queryParams,
          options: Options(
            headers: {
              "Accept": "application/json",
            },
          ));

      if (response.statusCode == 200) {
        return response.data;
      }
    } on DioException catch (e) {
      if (e.response!.statusCode == 401) {}
      throw Exception(e.response!.data);
    }
  }

  Future<dynamic> putHttp({required url, required data, authToken}) async {
    try {
      var response = await Dio().patch('$baseUrl$url',
          data: data,
          options: Options(headers: {
            "Authorization": 'Bearer $authToken',
            "lang": EasyLocalization.of(navigatorKey.currentContext!)!
                        .currentLocale ==
                    const Locale('ar', '')
                ? 'ar'
                : "en"
          }));
      if (response.statusCode == 200) {
        return response.data;
      }
    } catch (e) {}
  }

  Future<dynamic> putFormDataHttp(
      {required url, data, authToken, queryParams}) async {
    try {
      var response = await Dio().put('$baseUrl$url',
          data: data,
          options: Options(headers: {
            "Authorization": 'Bearer $authToken',
            "Accept": "application/json"
          }));
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      }
    } on DioException catch (e) {
      throw e.response!.data["message"] ?? (e.response!).data["msg"];
    }
  }

  Future<dynamic> deleteHttp({required url, data, authToken}) async {
    try {
      var response = await Dio().delete(baseUrl + url,
          data: data,
          options: Options(
            headers: {
              'Accept': 'application/json',
              "Authorization": 'Bearer $authToken',
            },
          ));
      if (response.statusCode == 200) {
        return response.data;
      }
    } catch (e) {}
  }
}
