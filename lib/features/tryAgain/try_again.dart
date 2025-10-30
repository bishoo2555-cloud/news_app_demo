import 'package:flutter/material.dart';
import 'package:news_app/core/api/dio_api_manager.dart';

import '../models/cat_select/model/cat_model.dart';


class TryAgain extends StatelessWidget {
  CatModel catModel;
   TryAgain({
     required this.catModel ,
     super.key});

  @override
  Widget build(BuildContext context) {
    return
      ElevatedButton(onPressed: () {
        DioApiManager().getSources(catId: catModel.id);
      }, child:Text('Try Again'));
  }
}
