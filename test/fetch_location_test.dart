import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:fetch_data/fetch_location.dart';

import 'fetch_location_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  group('fetchISSLocation', () {
    test(
      'returns ISS location if the http call completes successfully',
      () async {
        final client = MockClient();

        when(
          client.get(Uri.parse('http://api.open-notify.org/iss-now.json')),
        ).thenAnswer(
          (_) async => http.Response(
            '{"message": "success", "iss_position": {"latitude": "45.0", "longitude": "-122.3"}}',
            200,
          ),
        );

        final location = await fetchISSLocation(client);
        expect(location.latitude, '45.0');
        expect(location.longitude, '-122.3');
      },
    );

    test(
      'throws an exception if the http call completes with an error',
      () async {
        final client = MockClient();

        when(
          client.get(Uri.parse('http://api.open-notify.org/iss-now.json')),
        ).thenAnswer((_) async => http.Response('Not Found', 404));

        expect(fetchISSLocation(client), throwsException);
      },
    );
  });
}
