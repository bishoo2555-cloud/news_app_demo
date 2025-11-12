import 'package:news_app/features/models/SourceResponce.dart';

abstract class CatStates{}
class CatLoadingState extends CatStates{}
class CatErrorState extends CatStates{
  String errorMsg ;
  CatErrorState({required this.errorMsg});
}
class CatSuccessState extends CatStates{
  List<Source> sourcesList ;
  CatSuccessState({required this.sourcesList});

}