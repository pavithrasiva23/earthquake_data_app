import 'dart:convert';
import 'package:http/http.dart' as http;

//JOB: Get the data and return the map


//Purpose of this class:
//Serve only one thing - fetching data from the remote server like our earthquake data
//This class only have earthquake data [no other]****

class EarthquakeService {
  //Uri - create in provider
  //Whenever "get" method called, will use "client"
  //Mock Client Object arg for testing & real as well - now its dynamic for real and testing purposes
  Future<Map<String, dynamic>> fetchEarthquakeData(http.Client client, Uri uri) async {
    //Needs to mock external method "https.get()" - to get a mock/dummy result
    //Here, we won't call actual network call, needs to mock with another mock object
    //Needs "Client" mock object (in https.get method, there is a client its class type "Client")
    final response = await client.get(uri);
    if(response.statusCode == 200){
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to fetch data from server');
    }
  }
}