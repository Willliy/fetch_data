import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:fetch_data/fetch_location.dart';
import 'package:fetch_data/main.dart';

import 'main_widget_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  testWidgets('shows ISS coordinates when data is loaded', (tester) async {
    final client = MockClient();

    when(
      client.get(Uri.parse('http://api.open-notify.org/iss-now.json')),
    ).thenAnswer(
      (_) async => http.Response(
        '{"message":"success","iss_position":{"latitude":"12.34","longitude":"56.78"}}',
        200,
      ),
    );

    await tester.pumpWidget(MyApp(client: client));
    await tester.pumpAndSettle();

    expect(find.textContaining('Latitude'), findsOneWidget);
    expect(find.textContaining('Longitude'), findsOneWidget);
  });

  testWidgets('shows progress indicator while loading', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
