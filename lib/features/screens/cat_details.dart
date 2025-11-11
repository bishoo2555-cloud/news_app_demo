import 'package:flutter/material.dart';
import 'package:news_app/features/screens/cat_details_veiw_model.dart';
import 'package:news_app/features/widgets/source_tab_bar.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_maneger.dart';
import '../models/cat_select/model/cat_model.dart';

class CategoryDetails extends StatefulWidget{
  CatModel catModel ;
  CategoryDetails({super.key,
    required this.catModel
});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
   CategoryDetailsVeiwModel veiwModel =  CategoryDetailsVeiwModel();
   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    veiwModel.getSources(widget.catModel.id);
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return ChangeNotifierProvider(

      create: (context) => veiwModel,
      child: Consumer<CategoryDetailsVeiwModel>(
        builder: (context, value, child){
        if(veiwModel.errorMsg != null){
          return Column(
            children: [
              Text(veiwModel.errorMsg!),
              ElevatedButton(onPressed: () {
                ApiManager.getSources(catId:widget.catModel.id );
              }, child: Text('Try again'))
            ],
          );
        }
        else if(veiwModel.sourcesList == null){
          //todo: loding
          return Center(
            child: CircularProgressIndicator(color: Theme.of(context).focusColor,),
          );
        }else{
          //todo:success
          return SourceTabBar(sourceList: veiwModel.sourcesList!);
        }
      },)
    );
  }
}
/*
FutureBuilder(future: ApiManager.getSources(catId: widget.catModel.id), builder: (context, snapshot) {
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
                ApiManager.getSources(catId:widget.catModel.id );
              }, child: Text('Try again'))
            ],
          );
        }
        if (snapshot.data!.status != 'ok'){
          return Column(
            children: [
              Text(snapshot.data!.message!),
              ElevatedButton(onPressed: () {
                ApiManager.getSources(catId: widget.catModel.id);
              }, child: Text('Try again'))
            ],
          );
        }
        var sourcesList = snapshot.data?.sources ?? [];
        return SourceTabBar(sourceList: sourcesList);
      },),
 */