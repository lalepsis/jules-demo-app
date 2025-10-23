import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jules_demo_app/app/views/splash_view.dart';

void main() {
  testWidgets('SplashView has a logo and a progress indicator', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: SplashView()));

    expect(find.byType(FlutterLogo), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
