import 'package:flutter/material.dart';
import 'package:news_app/features/widgets/news_item.dart';

import '../../core/api/api_maneger.dart';
import '../models/SourceResponce.dart';


class NewsWidget extends StatelessWidget {
  Source source;
   NewsWidget({
     required this.source,
     super.key
   });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: ApiManager.getArticalesbynewsId(source.id??''),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(child:
            CircularProgressIndicator(color: Theme.of(context).focusColor,),
            );
          }
          else if(snapshot.hasError){
            return Text('saaad');
          }
          if(snapshot.data!.status != 'ok'){
            return Text(snapshot.data!.message! , style: Theme.of(context).textTheme.bodyMedium,);
          }
          var newsList = snapshot.data?.articles ?? [];
          return ListView.builder(
              itemBuilder: (context, index) {
                return NewsItem(news: newsList[index]);
              },
            itemCount: newsList.length,
          );

        },
    );
  }
}
