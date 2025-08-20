import 'package:covid_19_api_project/MVVM/Model/worldStateModel.dart';
import 'package:covid_19_api_project/MVVM/services/world_state_service.dart';
import 'package:covid_19_api_project/extensions/extension_width_heght.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pie_chart/pie_chart.dart';

import 'ReuableWidges/reusable_card_view.dart';
import 'countries_list.dart';


class WorldState extends StatefulWidget {
  static const  String id = 'WorldState';
  const WorldState({super.key});

  @override
  State<WorldState> createState() => _WorldStateState();
}

class _WorldStateState extends State<WorldState> with TickerProviderStateMixin {
 late final AnimationController controller = AnimationController(
    duration: Duration(seconds: 3),
      vsync: this,
  )..repeat();
 final colorList = <Color>[
   const Color(0xFF6C5CE7), // Violet Purple - elegant & modern
   const Color(0xFF00B894), // Teal Green - fresh & vibrant
   const Color(0xFFFFB142),
 ];
  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final height = context.height;
    WorldStateServies worldStateServies = WorldStateServies();
    return Scaffold(
      body: Padding(
        padding:  EdgeInsets.all(5.r),
        child: SingleChildScrollView(
          child: Column(
            children: [
              FutureBuilder(
                  future: worldStateServies.GetWorldStates(),
                  builder: (context, AsyncSnapshot<WorldStatesModel> snapshot){
                    if(!snapshot.hasData){
                      return const Expanded(
                        flex: 1,
                        child: SpinKitWave(
                          color: Colors.blueAccent,
                          size: 50.0,
                        ),
                      );
                    }else{
                      return Column(
                        children: [
                          SizedBox(height: height * 0.1 ,),
                          PieChart(
                            dataMap: {
                              "Population" : double.parse(snapshot.data!.population.toString()),
                              "Cases" : double.parse(snapshot.data!.cases.toString()),
                              "Recovered" : double.parse(snapshot.data!.recovered.toString()),
                            },
                            colorList: colorList,
                            chartValuesOptions: ChartValuesOptions(
                              showChartValuesInPercentage: true,
                            ),
                            animationDuration: const Duration(seconds: 2),
                            legendOptions: LegendOptions(
                              legendPosition: LegendPosition.left,
                            ),
                            chartType: ChartType.ring,
                            chartRadius: 120.sp,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Card(
                              child: Column(
                                children: [
                                  ReusableCardView(tittle: 'Total', value: snapshot.data!.cases.toString()),
                                  ReusableCardView(tittle: 'Death', value: snapshot.data!.deaths.toString()),
                                  ReusableCardView(tittle: 'Recover',value: snapshot.data!.recovered.toString()),
                                  ReusableCardView(tittle: 'Active',value: snapshot.data!.active.toString()),
                                  ReusableCardView(tittle: 'Critical',value: snapshot.data!.critical.toString()),
                                  ReusableCardView(tittle: 'Cases',value: snapshot.data!.cases.toString()),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: height * 0.05,),
                          ElevatedButton(
                              onPressed: (){
                                Navigator.pushNamed(context, CountriesList.id);
                              },
                             child: Text('Track Countries',
                                style: TextStyle(
                                  color: Colors.black,
                                ),
                              ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.tealAccent,
                                minimumSize: Size(width * 0.9, 50)
                            ),
                          )
                        ],
                      );
                    }
                  },
              )
            ],
          ),
        ),
      ),
    );
  }
}
