import 'package:flutter_test/flutter_test.dart';

// Asegúrate de que el nombre del paquete coincida con el tuyo (lab_app)
import 'package:lab_app/main.dart';

void main() {
  testWidgets('Prueba de carga de la aplicación', (WidgetTester tester) async {
    // Construye nuestra aplicación y lanza un frame.
    // Ahora usamos MainApp() en lugar de MyApp()
    await tester.pumpWidget(const MainApp());

    // Verifica que la aplicación cargue mostrando el título del calendario
    expect(find.text('Calendario Académico'), findsOneWidget);
  });
}