import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:fetch_data/main.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  testWidgets('renders main UI without crashing', (tester) async {
    final mockClient = MockClient((request) async {
      return http.Response(
        '{"iss_position": {"latitude": "47.6", "longitude": "-122.3"}, "message": "success", "timestamp": 1234567890}',
        200,
      );
    });

    await tester.pumpWidget(MyApp(client: mockClient));

    // Wait until FutureBuilder builds
    await tester.pumpAndSettle();

    // Optional: check that some text exists
    expect(find.text('ISS Current Location'), findsOneWidget);
  });
}
