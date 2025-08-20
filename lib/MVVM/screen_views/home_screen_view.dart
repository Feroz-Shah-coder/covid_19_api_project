import 'dart:async';
import 'dart:math' as math;

import 'package:covid_19_api_project/MVVM/appDimentions/appDimentions.dart';
import 'package:covid_19_api_project/MVVM/screen_views/world_state.dart';
import 'package:covid_19_api_project/extensions/extension_width_heght.dart';
import 'package:flutter/material.dart';

class HomeScreenView extends StatefulWidget {
  static const String id = 'HomeScreenView';
  const HomeScreenView({super.key});

  @override
  State<HomeScreenView> createState() => _HomeScreenViewState();
}
class _HomeScreenViewState extends State<HomeScreenView> with TickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    duration: Duration(seconds: 3),
      vsync: this,
  )..repeat();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3),
    (){
      Navigator.pushReplacementNamed(context, WorldState.id);
    },
    );
  }
  @override
  void dispose(){
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final height = context.height;
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: AnimatedBuilder(
                animation: controller,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: controller.value * 2 * math.pi,
                    child: Image(image: AssetImage('assets/img.png')),
                  );
                },
            ),
          ),
          SizedBox(height: height * 0.03 ,),
          Text('Covid-19 \nTracker App',
          textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: AppDimensions.moreextralarge,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
