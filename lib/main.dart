import 'package:earthquake_app/data/app_repository.dart';
import 'package:earthquake_app/data/earthquake_service.dart';
import 'package:earthquake_app/data/location_service.dart';
import 'package:earthquake_app/pages/home_page.dart';
import 'package:earthquake_app/providers/app_data_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        //What should this provider should provide, specify it
        //Specifying that this "provider", will provide "an instance of earthquake service"
        Provider<EarthquakeService>(create: (context) => EarthquakeService()), //created instance of earthquake service
        Provider<LocationService>(create: (context) => LocationService()), //created instance of location service
        //Explicitly mention the generic type: App Repository
        //Will create an object of an "App Repository" by observing the other 2 providers like Earthquake service & Location Service
        //Actual type is "AppRepository", returns "AppRepository"
        //EarthquakeService, LocationService [proxies] - "AppRepository" providers will create
        //based on these providers only
        //Above 2 providers will provides it providers to the "AppRepository provider"
        ProxyProvider2<EarthquakeService, LocationService, AppRepository>(
            update: (_, earthquakeService, locationService, __) => AppRepository(earthquakeService, locationService)),
        //Find "AppRepository" Provider & Create an object of "App Data Provider"
        ChangeNotifierProvider(create: (context) => AppDataProvider(context.read<AppRepository>()))
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple, brightness: Brightness.dark,),
          useMaterial3: true,
        ),
        builder: EasyLoading.init(),
        home: const HomePage(),
      ),
    );
  }
}

