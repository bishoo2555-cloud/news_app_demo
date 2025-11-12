import 'package:flutter/material.dart';

import '../model/cat_model.dart';

class CatItem extends StatelessWidget {
  CatModel catModel;
  int index ;
CatItem({super.key, 
    required this.index,
    required this.catModel
});
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadiusGeometry.circular(16),
      ),
      child: Stack(
        alignment: index % 2 == 0
            ? Alignment.bottomRight
            : Alignment.bottomLeft,
        children: [
          Image.asset(catModel.image  ,) ,
          // Container(
          //   padding: index%2 == 0 ?
          //   EdgeInsets.only(left: width*.08)
          //   :
          //   EdgeInsets.only(right: width*.08)
          //
          //   ,
          //   decoration: BoxDecoration(
          //       color: Theme.of(context).canvasColor,
          //       borderRadius: BorderRadiusGeometry.circular(24)
          //   ),
          //   margin: EdgeInsets.all(20),
          //   height: height*.06,
          //   width: width*.43,
          //   child: Row(
          //     textDirection: index%2 == 0 ?
          //     TextDirection.ltr
          //     :
          //     TextDirection.rtl
          //     ,
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       Text('Veiw All' ,style: Theme.of(context).textTheme.bodyLarge, ) ,
          //       Container(
          //         height: height*.2,
          //         width: width*.11,
          //         decoration: BoxDecoration(
          //           color: Theme.of(context).primaryColor,
          //           shape: BoxShape.circle
          //         ),
          //         child: Icon(Icons.keyboard_arrow_up_outlined , color: Theme.of(context).focusColor,),
          //       )
          //
          //     ],
          //   ),
          // )
        ],
      ),
    );
  }
}
