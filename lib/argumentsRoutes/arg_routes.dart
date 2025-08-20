import 'package:covid_19_api_project/MVVM/screen_views/country_details_view.dart';
import 'package:flutter/material.dart';

class ArgumentRoutes{
  static Route? Function(RouteSettings)? onGenerateRoutes = (RouteSettings settings){
    final arg = settings.arguments as countryListArguments;
    return MaterialPageRoute(
        builder: (context) {
          return CountryDetailsView(
              name: arg.name,
              image: arg.image,
              todayRecored: arg.todayRecored,
              totalCases: arg.totalCases,
              totalDeaths: arg.totalDeaths,
              active: arg.active,
              test: arg.test,
              critical: arg.critical,
              TotalRecored: arg.todayRecored,
          );
        },
    );
  };
}




class countryListArguments {
  final String image;
  final String name;
  final int totalCases;
  final int totalDeaths;
  final int active;
  final int test;
  final int critical;
  final int todayRecored;
  final int TotalRecored;

  countryListArguments(this.name,
      this.image,
      this.totalCases,
      this.todayRecored,
      this.totalDeaths,
      this.active,
      this.critical,
      this.TotalRecored,
      this.test,
      );
}