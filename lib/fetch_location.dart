import 'dart:convert';
import 'package:http/http.dart' as http;

class ISSLocation {
  final String latitude;
  final String longitude;

  const ISSLocation({required this.latitude, required this.longitude});

  factory ISSLocation.fromJson(Map<String, dynamic> json) {
    final pos = json['iss_position'];
    return ISSLocation(latitude: pos['latitude'], longitude: pos['longitude']);
  }
}

Future<ISSLocation> fetchISSLocation(http.Client client) async {
  final response = await client.get(
    Uri.parse('http://api.open-notify.org/iss-now.json'),
  );

  if (response.statusCode == 200) {
    return ISSLocation.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to load ISS location');
  }
}
