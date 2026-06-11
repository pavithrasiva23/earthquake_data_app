import 'package:geocoding/geocoding.dart' as gc;
import 'package:geolocator/geolocator.dart';

//Purpose:
//We can put all location related jobs to this service: _getCurrentCity(), _determinePosition()

class LocationService {
  //1) Determine the position: lat, long
  Future<Position> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }
    return await Geolocator.getCurrentPosition();
  }

  //2)Responsible: convert from "latlong" to "city"
  Future<String?> fetchCity(double latitude, double longitude, gc.GeocodingPlatform platform) async {
    try{
      final placeList = await platform.placemarkFromCoordinates(latitude, longitude);
      if(placeList.isNotEmpty){
        return placeList.first.locality; //nullable string returns
      }
      return null;
    } catch (error){
      throw Exception('Failed to fetch city');
    }
  }
}