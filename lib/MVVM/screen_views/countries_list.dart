import 'package:covid_19_api_project/MVVM/services/world_state_service.dart';
import 'package:covid_19_api_project/extensions/extension_width_heght.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../argumentsRoutes/arg_routes.dart';
import 'country_details_view.dart';

class CountriesList extends StatefulWidget {
  const CountriesList({super.key});

   static const  String id = 'CountriesList';
  State<CountriesList> createState() => _CountriesListState();
}

class _CountriesListState extends State<CountriesList> {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    WorldStateServies worldStateServies = WorldStateServies();
    final width = context.width;
    final height = context.height;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
          child: Column(
            children: [
              TextFormField(
                onChanged: (value){
                  setState(() {

                  });
                },
                controller: searchController,
                decoration: InputDecoration(
                  hintText: 'Search With Country Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.r)),
                  ),
                ),
              ),
              Expanded(
                child: FutureBuilder(
                    future: worldStateServies.FetchCountries(),
                    builder: (context, AsyncSnapshot<dynamic> snapshot) {
                      if(!snapshot.hasData){
                       return ListView.builder(
                         itemCount: 10,
                           itemBuilder: (context, index){
                             return Shimmer.fromColors(
                               baseColor: Colors.grey.shade500,
                               highlightColor: Colors.grey.shade500,
                               child: Column(
                                 children: [
                                   ListTile(
                                     leading: Container(width: 50, height: 50, color: Colors.white,),
                                     title: Container(width: width, height: height * 0.01, color: Colors.white,),
                                     subtitle: Container(width: width, height: height * 0.01, color: Colors.white,),
                                   )
                                 ],
                               ),
                              );
                           },
                       );

                      }else{
                        return ListView.builder(
                          itemCount: snapshot.data.length,
                            itemBuilder: (context, index) {
                            final String countryNames = snapshot.data![index]['country'];
                            if(searchController.text.isEmpty){
                              return InkWell(
                                onTap: () {
                                 Navigator.pushNamed(context, CountryDetailsView.id,
                                 arguments: countryListArguments(
                                   snapshot.data![index]['country'],
                                   snapshot.data![index]['countryInfo']['flag'],
                                   snapshot.data![index]['cases'],
                                   snapshot.data![index]['todayCases'],
                                   snapshot.data![index]['deaths'],
                                   snapshot.data![index]['active'],
                                   snapshot.data![index]['critical'],
                                   snapshot.data![index]['critical'],
                                   snapshot.data![index]['tests'],
                                 )
                                 );
                                },

                                child: ListTile(
                                  leading: Image(
                                    width: 50,
                                    height: 50,
                                     image: NetworkImage(snapshot.data![index]['countryInfo']['flag']),
                                  ),
                                  title: Text(snapshot.data![index]['country']),
                                  subtitle: Text(snapshot.data![index]['cases'].toString()),
                                ),
                              );
                            }
                            else if (countryNames.toLowerCase().contains(searchController.text.toLowerCase())){
                              return InkWell(
                                onTap: () {
                                  Navigator.pushNamed(context, CountryDetailsView.id,
                                      arguments: countryListArguments(
                                        snapshot.data![index]['country'],
                                        snapshot.data![index]['countryInfo']['flag'],
                                        snapshot.data![index]['cases'],
                                        snapshot.data![index]['todayCases'],
                                        snapshot.data![index]['deaths'],
                                        snapshot.data![index]['active'],
                                        snapshot.data![index]['critical'],
                                        snapshot.data![index]['critical'],
                                        snapshot.data![index]['tests'],
                                      )
                                  );
                                },
                                child: ListTile(
                                  leading: Image(
                                    width: 50,
                                    height: 50,
                                    image: NetworkImage(snapshot.data![index]['countryInfo']['flag']),
                                  ),
                                  title: Text(snapshot.data![index]['country']),
                                  subtitle: Text(snapshot.data![index]['cases'].toString()),
                                ),
                              );
                            }else{
                              return Container();
                            }
                            },
                        );
                      }
                    },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
