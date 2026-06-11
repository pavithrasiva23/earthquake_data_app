import 'package:earthquake_app/data/location_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geocoding/geocoding.dart' as gc;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'location_service_test.mocks.dart';

@GenerateMocks([gc.GeocodingPlatform])
void main(){
  late LocationService service;
  late MockGeocodingPlatform mockGeocodingPlatform;

  //This fn is called before each test
  setUp((){
    mockGeocodingPlatform = MockGeocodingPlatform();
    service = LocationService();
  });

  test('Returns a city geocoding converts lat long successfully', () async {
    final latitude = 23.822591;
    final longitude = 90.368535;
    final placemark = gc.Placemark(locality: 'Dhaka');
    when(mockGeocodingPlatform.placemarkFromCoordinates(latitude, longitude))
    .thenAnswer((_) async => [placemark]);

    //Nullable string has 2 possibilities to check
    expect(await service.fetchCity(latitude, longitude, mockGeocodingPlatform), 'Dhaka');
  });

  test('Returns null when placemark list is empty for invalid lat long', () async {
    //Purposely gave invalid lat & long
    final latitude = 233.822591;
    final longitude = 900.368535;
    // final placemark = gc.Placemark(locality: 'Dhaka');
    //Expecting empty list means null value
    when(mockGeocodingPlatform.placemarkFromCoordinates(latitude, longitude))
        .thenAnswer((_) async => []);

    //Nullable string has 2 possibilities to check empty list means "isNull"
    expect(await service.fetchCity(latitude, longitude, mockGeocodingPlatform), isNull);
  });
}