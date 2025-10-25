import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fetch_data/fetch_location.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  final http.Client? client;
  const MyApp({super.key, this.client});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Future<ISSLocation> futureLocation;

  @override
  void initState() {
    super.initState();
    final client = widget.client ?? http.Client(); //  use mock if provided
    futureLocation = fetchISSLocation(client);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ISS Current Location',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Semantics(
            label: 'ISS Current Location',
            excludeSemantics: true,
            child: Text('ISS Current Location'),
          ),
        ),

        body: Center(
          child: FutureBuilder<ISSLocation>(
            future: futureLocation,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                final loc = snapshot.data!;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Semantics(
                      label: 'Latitude',
                      readOnly: true,
                      container: true,
                      child: Text(
                        'Latitude: ${loc.latitude}',
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                    Semantics(
                      label: 'Longitude',
                      readOnly: true,
                      container: true,
                      child: Text(
                        'Longitude: ${loc.longitude}',
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                );
              } else if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              }
              return const CircularProgressIndicator();
            },
          ),
        ),
      ),
    );
  }
}
