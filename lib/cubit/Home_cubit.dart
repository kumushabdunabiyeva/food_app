import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:examen_food_app/cubit/Home_state.dart';
import 'package:examen_food_app/model/FoodModel.dart';
import 'package:flutter/services.dart';


class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeLoadingState()) {
    // * eng birinchi ishga tushadi
    getResturants();
  }

  Future<void> getResturants() async {
    try {
      await Future.delayed(Duration(seconds: 2));
      final result = await rootBundle.loadString('assets/mock/mock_data.json');
      final temp = json.decode(result); // ! json -> type
      print('JSON $temp');
      final data = FoodModel.fromJson(temp); // * type -> Model
      emit(HomeSuccessState(restaurants: data));
    } catch (e) {
      emit(HomeErrorState());
    }
  }
}
