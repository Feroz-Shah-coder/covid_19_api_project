import 'package:covid_19_api_project/MVVM/screen_views/home_screen_view.dart';
import 'package:covid_19_api_project/argumentsRoutes/arg_routes.dart';
import 'package:covid_19_api_project/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      builder: (context, child) {
       return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
              brightness: Brightness.dark,
              primaryColor: Colors.grey,
              scaffoldBackgroundColor: Colors.blueGrey
          ),

          initialRoute: HomeScreenView.id,
          routes: AppRoutes.routes,
         onGenerateRoute: ArgumentRoutes.onGenerateRoutes,
        );
      },
    );
  }
}

