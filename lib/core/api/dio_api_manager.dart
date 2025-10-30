
import 'package:dio/dio.dart';
import 'package:news_app/core/api/endpoint.dart';
import 'package:news_app/features/models/SourceResponce.dart';
import 'package:news_app/features/models/articalesResponse.dart';

class DioApiManager {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://newsapi.org',
      queryParameters: {
        Endpoint.keyName : Endpoint.apiKey ,

      }
    )
  );

   Future<SourceResponce> getSources({required String catId}) async {
     try{

       final response = await dio.get(Endpoint.apiName ,
           queryParameters:{
             'category' : catId
           }
       );
       return SourceResponce.fromJson(response.data);
     }catch(e){
       rethrow ;
     }
  }
  /*
  https://newsapi.org/v2/everything?q=bitcoin&apiKey=02bc065cde4f4b538b5f880f0c81967d
   */
Future<ArticalesResponse> getNews({required String newsId , int page = 1}) async{
  try{

    var response = await dio.get(Endpoint.artcApiName ,
        queryParameters: {
          'sources': newsId,
          'page': '$page',

        }
    );
    return ArticalesResponse.fromJson(response.data);
  }catch(e){
    rethrow ;
  }
}
Future<ArticalesResponse> getItemBySearch(String query)async{
    var response = await dio.get(
      Endpoint.artcApiName ,
    queryParameters: {
        'q' : query
    }
  );
    return ArticalesResponse.fromJson(response.data);
}
  }