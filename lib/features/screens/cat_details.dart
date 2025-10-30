import 'package:flutter/material.dart';
import 'package:news_app/features/widgets/source_tab_bar.dart';

import '../../core/api/dio_api_manager.dart';
import '../models/cat_select/model/cat_model.dart';

class CategoryDetails extends StatelessWidget{
  CatModel catModel ;
  CategoryDetails({super.key, 
    required this.catModel
});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return FutureBuilder(future: DioApiManager().getSources(catId: catModel.id), builder: (context, snapshot) {
      if(snapshot.connectionState == ConnectionState.waiting){
        return Center(
          child: CircularProgressIndicator(color: Theme.of(context).focusColor,),
        );
      }
      else if (snapshot.hasError){
        return Column(
          children: [
            Text('SomeThing went wrong'),
            ElevatedButton(onPressed: () {
              DioApiManager().getSources(catId:catModel.id );
            }, child: Text('Try again'))
          ],
        );
      }
      if (snapshot.data!.status != 'ok'){
        return Column(
          children: [
            Text(snapshot.data!.message!),
            ElevatedButton(onPressed: () {
              DioApiManager().getSources(catId: catModel.id);
            }, child: Text('Try again'))
          ],
        );
      }
      var sourcesList = snapshot.data?.sources ?? [];
      return SourceTabBar(sourceList: sourcesList);
    },);
  }

}
/*
FutureBuilder(future: ApiManager.getSources(), builder: (context, snapshot) {
      if(snapshot.connectionState == ConnectionState.waiting){
        return Center(
          child: CircularProgressIndicator(color: Theme.of(context).focusColor,)
        );
      }
      else if(snapshot.hasError){
        return Column(
          children: [
            Text('Something went wrong please try again'),
            ElevatedButton(onPressed: () {
              ApiManager.getSources();
            }, child:Text('Try Again'))
          ],
        );
      }
      if(snapshot.data?.status != 'ok'){
        return Column(
          children: [
            Text(snapshot.data!.message!),
            ElevatedButton(onPressed: () {
              ApiManager.getSources();
            }, child:Text('Try Again'))
          ],
        );
      }
      var sourcesList = snapshot.data?.sources ?? [];
      return ListView.builder(
          itemBuilder: (context, index) {
            return Text(sourcesList[index].name!);
          },
        itemCount: sourcesList.length,
      );
      }
    ,
    )
 */