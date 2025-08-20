import 'package:covid_19_api_project/main.dart';
import 'package:flutter/cupertino.dart';

extension ScreenSizeExtension on BuildContext{
  double get height{
    return MediaQuery.of(this).size.height;
  }
  double get width{
    return MediaQuery.of(this).size.width;
  }
}