import 'package:flutter_test/flutter_test.dart';
import 'package:calculadora_ritmo_carrera/app.dart';

void main() {
  testWidgets('App starts without error', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
    await tester.pump();
    expect(find.byType(App), findsOneWidget);
  });
}
