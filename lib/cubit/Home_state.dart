

import 'package:examen_food_app/model/FoodModel.dart';


abstract class HomeState {} // * main state

class HomeLoadingState extends HomeState {}

class HomeErrorState extends HomeState {}

class HomeSuccessState extends HomeState {
  final FoodModel restaurants;

  HomeSuccessState({required this.restaurants});
}
