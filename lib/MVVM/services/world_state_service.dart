import 'package:covid_19_api_project/MVVM/Model/worldStateModel.dart';
import 'package:covid_19_api_project/MVVM/services/api_url/api_url.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class WorldStateServies{
  Future<WorldStatesModel> GetWorldStates() async{
    final response = await http.get(Uri.parse(ApiUrl.baseUrl));
    if(response.statusCode == 200){
      var data = jsonDecode(response.body);
      return WorldStatesModel.fromJson(data);
    }else{
      throw Exception('Error...');
    }
  }
  Future<dynamic> FetchCountries() async {
    final response = await http.get(Uri.parse(ApiUrl.countryList));
    var data;
    if (response.statusCode == 200) {
       data = jsonDecode(response.body);
      return data;
    } else {
      throw Exception('Error...');
    }
  }
}