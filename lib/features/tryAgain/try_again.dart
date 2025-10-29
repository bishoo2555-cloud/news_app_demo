import 'package:flutter/material.dart';

import '../../core/api/api_maneger.dart';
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
        ApiManager.getSources(catId: catModel.id);
      }, child:Text('Try Again'));
  }
}
