import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart'; // لـ kDebugMode
import 'package:news_app/core/api/endpoint.dart';
import 'package:news_app/features/models/SourceResponce.dart';
import 'package:news_app/features/models/articalesResponse.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'api_interceptor.dart';

class DioApiManager {
  late final Dio dio;

  DioApiManager() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://newsapi.org',
        queryParameters: {
          Endpoint.keyName: Endpoint.apiKey,
        },
      ),
    );
    dio.interceptors.add(ApiInterceptor());
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
        enabled: kDebugMode,
        filter: (options, args) {
          // don't print requests with uris containing '/posts'
          if (options.path.contains('/posts')) {
            return false;
          }
          // don't print responses with unit8 list data
          return !args.isResponse || !args.hasUint8ListData;
        },
      ),
    );
  }

  Future<SourceResponce> getSources({required String catId}) async {
    try {
      final response = await dio.get(
        Endpoint.apiName,
        queryParameters: {
          'category': catId,
        },
      );
      return SourceResponce.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<ArticalesResponse> getNews({required String newsId, int page = 1}) async {
    try {
      var response = await dio.get(
        Endpoint.artcApiName,
        queryParameters: {
          'sources': newsId,
          'page': '$page',
        },
      );
      return ArticalesResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<ArticalesResponse> getItemBySearch(String query) async {
    try {
      var response = await dio.get(
        Endpoint.artcApiName,
        queryParameters: {
          'q': query,
        },
      );
      return ArticalesResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
