import 'package:earthquake_app/data/earthquake_service.dart';
import 'package:earthquake_app/data/location_service.dart';
import 'package:earthquake_app/models/earthquake_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:geocoding/geocoding.dart' as gc;

///Access the service classes through this repositories
///Access the repository from our app data provider

//Create these service objects at a root level
//Purpose: Define all the service classes and holding in its repository & each component unique feature of our app
//Created different components & each has its own purpose

class AppRepository {
  //These 2 services are dependencies
  //Always mention in the starting of the repository class
  //Add these services as a constructor parameter - it is called "dependency injection" thing
  final EarthquakeService _earthquakeService;
  final LocationService _locationService;

  //Constructor of this class
  AppRepository(this._earthquakeService, this._locationService);

  //1) Receive the earthquake data in map & convert it into an earthquake model
  Future<EarthquakeModel> getEarthquakeData(Uri uri, http.Client client) async {
    //Returns the map
    final data = await _earthquakeService.fetchEarthquakeData(client, uri);
    //Convert map to earthquake model
    return EarthquakeModel.fromJson(data);
  }

  //2) Get device location
  Future<Position> getDeviceLocation(){
    return _locationService.determinePosition();
  }

  //3) Get City - nullable string
  Future<String?> getCity(double latitude, double longitude, gc.GeocodingPlatform platform){
    return _locationService.fetchCity(latitude, longitude, platform);
  }
}