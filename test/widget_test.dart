// This is a basic Flutter widget test adapted for your app.
//
// It tests that the SplashScreen is displayed correctly when the app starts.

import 'package:flutter_test/flutter_test.dart';
import 'package:examen_movil_app/app.dart'; // Importa app.dart en vez de main.dart

void main() {
  testWidgets('SplashScreen se muestra correctamente', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the SplashScreen text is shown.
    expect(find.text('Examen Móvil - Cargando...'), findsOneWidget);

    // Optionally, wait for the navigation to login/home
    await tester.pumpAndSettle();
  });
}
