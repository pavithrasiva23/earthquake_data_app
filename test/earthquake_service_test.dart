import 'dart:convert';
import 'package:earthquake_app/data/earthquake_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'earthquake_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main(){
  late EarthquakeService service;
  late MockClient mockClient;
  
  //Provides by flutter_test
  //This setup fn is called before each test is run and initialize here
  setUp((){
    //Initialized
    service = EarthquakeService();
    mockClient = MockClient();
  });
  
  test('Returns earthquake data when http call completes successfully', () async {
    //Matches with the fake response
    //mock uri
    final uri = Uri.parse('https://earthquake.usgs.gov/fdsnws/event/1/query?format=geojson&starttime=2014-01-01&endtime=2014-01-02&minmagnitude=7');
    final mockResponse =  '''{"type":"FeatureCollection","metadata":{"generated":1780939030000,"url":"https://earthquake.usgs.gov/fdsnws/event/1/query?format=geojson&starttime=2014-01-01&endtime=2014-01-02&minmagnitude=7","title":"USGS Earthquakes","status":200,"api":"2.4.0","count":0},"features":[]}''';
    //Call mock uri using the mock object, will get this mockresponse - expectation
    when(mockClient.get(uri)).
    thenAnswer((_) async => http.Response(mockResponse, 200));
    expect(await service.fetchEarthquakeData(mockClient, uri), jsonDecode(mockResponse));
  });

  test('Throws an exception when the http call completes with an error', () async {
    //Matches with the fake response
    //mock uri
    //Removed extra query part purposely to throws an exception
    final uri = Uri.parse('https://earthquake.usgs.gov/fdsnws/event/1/query');
    when(mockClient.get(uri)).
    thenAnswer((_) async => http.Response('Not Found', 404));
    //remove "await" because we're not expecting any response just exception, so no "await"
    expect(service.fetchEarthquakeData(mockClient, uri), throwsException);
  });


}