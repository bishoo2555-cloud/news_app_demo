import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/api/api_maneger.dart';
import 'package:news_app/features/screens/cubit/cat_states.dart';

class CatDetailsVeiwModel extends Cubit<CatStates> {
  CatDetailsVeiwModel() : super(CatLoadingState());
  void getSources(String catId) async {
    try {
      var response = await ApiManager.getSources(catId: catId);
      if (response.status == 'error') {
        emit(CatErrorState(errorMsg: response.message!));
        return;
      }
      if (response.status == 'ok') {
        emit(CatSuccessState(sourcesList: response.sources!));
        return;
      }
    } catch (e) {
      emit(CatErrorState(errorMsg: e.toString()));
    }
  }
}
