import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/screens/cubit/cat_details_veiw_model.dart';
import 'package:news_app/features/screens/cubit/cat_states.dart';
import 'package:news_app/features/widgets/source_tab_bar.dart';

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
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    veiwModel.getSources(widget.catModel.id);
  }
  CatDetailsVeiwModel veiwModel = CatDetailsVeiwModel();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => veiwModel,
      child: BlocBuilder<CatDetailsVeiwModel , CatStates>(
          builder: (context, state) {
            if(state is CatLoadingState){
              return Center(
                child: CircularProgressIndicator(color: Theme.of(context).focusColor,),
              );
            }
            else if (state is CatErrorState){
              return Column(
                children: [
                  Text(state.errorMsg),
                  ElevatedButton(onPressed: () {
                    veiwModel.getSources(widget.catModel.id);
                  }, child: Text('Try again'))
                ],
              );
            }
            else if(state is CatSuccessState){
              return SourceTabBar(sourceList: state.sourcesList);
            }
            return Container();
          },
      ),
    );
  }
}
/*

    // TODO: implement build
    return FutureBuilder(future: ApiManager.getSources(catId: widget.catModel.id), builder: (context, snapshot) {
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
    },);
 */