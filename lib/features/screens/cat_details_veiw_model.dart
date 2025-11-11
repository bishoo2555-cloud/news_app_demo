import 'package:flutter/material.dart';
import 'package:news_app/core/api/api_maneger.dart';
import 'package:news_app/features/models/SourceResponce.dart';

class CategoryDetailsVeiwModel extends ChangeNotifier {
  List<Source>? sourcesList;
  String? errorMsg;
  void getSources(String catId) async {
    try {
      var sourceResponce = await ApiManager.getSources(catId: catId);
      if (sourceResponce.status == 'error') {
        //todo: error
        errorMsg = sourceResponce.message;
      } else {
        //todo:success
        sourcesList = sourceResponce.sources;
      }
    } catch (e) {
      errorMsg = e.toString();
    }
    notifyListeners();
  }
}
