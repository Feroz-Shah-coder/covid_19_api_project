
import 'package:covid_19_api_project/MVVM/screen_views/home_screen_view.dart';
import 'package:flutter/cupertino.dart';
import '../MVVM/screen_views/countries_list.dart';
import '../MVVM/screen_views/country_details_view.dart';
import '../MVVM/screen_views/world_state.dart';

class AppRoutes{
  static Map<String, Widget Function(BuildContext)> routes={
    HomeScreenView.id: (context)=>  HomeScreenView(),
    WorldState.id: (context) => const WorldState(),
    CountriesList.id: (context) => const CountriesList(),
  };
}