import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../features/models/SourceResponce.dart';
import '../../features/models/articalesResponse.dart';
import 'endpoint.dart';

class ApiManager {
  static Future<SourceResponce> getSources({ required catId}) async {
    Uri url = Uri.https(Endpoint.serverName, Endpoint.apiName, {
      Endpoint.keyName: Endpoint.apiKey,
      'category' : catId
    });
    try {
      var responce = await http.get(url);
      var responceBody = responce.body;
      return SourceResponce.fromJson(jsonDecode(responceBody));
    } catch (e) {
      rethrow;
    }
  }

  /*
https://newsapi.org/v2/everything?q=bitcoin&apiKey=02bc065cde4f4b538b5f880f0c81967d
 */
  static Future<ArticalesResponse> getArticalesbynewsId(String id , {int page = 1}) async {
    Uri url = Uri.https(Endpoint.artcServerName, Endpoint.artcApiName, {
      Endpoint.keyName: Endpoint.apiKey,
      'sources': id,
      'page': '$page',

    });
    try {
      var response = await http.get(url);
      return ArticalesResponse.fromJson(jsonDecode(response.body));
    } catch (e) {
      rethrow;
    }
  }
  static Future<ArticalesResponse> getArticlesBySearch(String query) async {
    Uri url = Uri.https(
      Endpoint.artcServerName,
      Endpoint.artcApiName,
      {
        Endpoint.keyName: Endpoint.apiKey,
        'q': query,
      },
    );

    try {
      var response = await http.get(url);
      return ArticalesResponse.fromJson(jsonDecode(response.body));
    } catch (e) {
      rethrow;
    }
  }
}
