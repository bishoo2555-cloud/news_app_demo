import 'package:flutter/material.dart';
import 'package:news_app/features/models/cat_select/reusable/cat_item.dart';
import 'package:provider/provider.dart';

import '../../../core/provider/theme/theme_provider.dart';
import 'model/cat_model.dart';
typedef OnCategoryItemClick = void  Function (CatModel);
class CatSelect extends StatelessWidget {
  OnCategoryItemClick onCategoryItemClick ;
   CatSelect({
     required this.onCategoryItemClick,
     super.key});
  List<CatModel> category = [];

  String getGreeting() {
    final hour = DateTime
        .now()
        .hour;

    if (hour >= 5 && hour < 12) {
      return 'Good Morning';
    } else if (hour >= 12 && hour < 18) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    category = CatModel.getCatList(themeProvider.isDark == false ? true : false);
    return  Padding(
      padding:  EdgeInsets.symmetric(horizontal: width*.02),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('${getGreeting()} \nHere is Some News For You' , style: Theme.of(context).textTheme.bodyLarge,),
          Expanded(
              child: ListView.separated(
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        onCategoryItemClick(category[index]);
                      },
                        child: CatItem(catModel: category[index] , index: index,));
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: height*.02,) ;
                  },
                  itemCount: 7
              )
          )
        ],
      ),
    );
  }
}
