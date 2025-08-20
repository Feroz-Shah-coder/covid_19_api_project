import 'package:covid_19_api_project/MVVM/screen_views/ReuableWidges/reusable_card_view.dart';
import 'package:covid_19_api_project/MVVM/services/world_state_service.dart';
import 'package:covid_19_api_project/extensions/extension_width_heght.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CountryDetailsView extends StatefulWidget {
  static const String id = 'CountryDetailsVeiw';
 final String name ;
 final String image;
 final int totalCases, TotalRecored, totalDeaths, active, test , todayRecored, critical;
  CountryDetailsView({
    required this.name,
    required this.image,
    required this.totalCases,
    required this.todayRecored,
    required this.totalDeaths,
    required this.active,
    required this.test,
    required this.critical,
    required this.TotalRecored,
  });

  @override
  State<CountryDetailsView> createState() => _CountryDetailsViewState();
}

class _CountryDetailsViewState extends State<CountryDetailsView> {
  WorldStateServies worldStateServies = WorldStateServies();
  @override
  Widget build(BuildContext context) {
final height = context.height;
final width = context.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: height * 0.1,),
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(widget.image),
              )
            ),
            SizedBox(height: height * 0.03,),
            Card(
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 10.w, vertical: 30.h),
                child: Column(
                  children: [
                    ReusableCardView(tittle: 'Country Name', value: widget.name),
                    ReusableCardView(tittle: 'Total Cases', value: widget.totalCases),
                    ReusableCardView(tittle: 'Total Records', value: widget.todayRecored),
                    ReusableCardView(tittle: 'Total Deaths', value: widget.totalDeaths),
                    ReusableCardView(tittle: 'Active', value: widget.active),
                    ReusableCardView(tittle: 'Tests', value: widget.test),
                    ReusableCardView(tittle: 'Today Records', value: widget.todayRecored),
                    ReusableCardView(tittle: 'Critical', value: widget.critical),
        
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
