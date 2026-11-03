// Prepara cada pantalla con datos de ejemplo para las capturas del App Store.
// No hace las capturas: imprime "SCREENSHOT:<nombre>" y espera unos segundos
// para que tool/app_store_screenshots.sh capture el simulador con la barra de
// estado incluida. Se ejecuta con ese script, no directamente.
import 'package:calculadora_ritmo_carrera/main.dart' as app;
import 'package:calculadora_ritmo_carrera/providers/settings_provider.dart';
import 'package:calculadora_ritmo_carrera/screens/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _language = String.fromEnvironment('SCREENSHOT_LANG', defaultValue: 'es');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  final en = _language == 'en';

  // Tocar los chips de vuelta desplaza la pantalla hacia abajo, y ese
  // desplazamiento deja la AppBar (compartida por las pestañas) tintada.
  Future<void> scrollToTop(WidgetTester tester) async {
    final vertical = find.byWidgetPredicate((w) =>
        w is Scrollable && axisDirectionToAxis(w.axisDirection) == Axis.vertical);
    for (final state in tester.stateList<ScrollableState>(vertical)) {
      state.position.jumpTo(0);
    }
    await tester.pumpAndSettle();
  }

  Future<void> capture(WidgetTester tester, String name) async {
    FocusManager.instance.primaryFocus?.unfocus();
    await scrollToTop(tester);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    // ignore: avoid_print
    print('SCREENSHOT:$name');
    await Future<void>.delayed(const Duration(seconds: 4));
  }

  // `last` porque las vueltas aparecen tras el selector de distancia y algunas
  // etiquetas (p. ej. "1000 m") están en los dos.
  Future<void> tapText(WidgetTester tester, String text, {bool last = false}) async {
    final finder = last ? find.text(text).last : find.text(text).first;
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> enterField(WidgetTester tester, int index, String value) async {
    await tester.enterText(find.byType(TextField).at(index), value);
    await tester.pumpAndSettle();
  }

  Future<void> goToTab(WidgetTester tester, int index) async {
    await scrollToTop(tester);
    final nav = tester.widget<BottomNavigationBar>(find.byType(BottomNavigationBar));
    nav.onTap!(index);
    await tester.pumpAndSettle();
  }

  SettingsProvider settings(WidgetTester tester) =>
      tester.element(find.byType(MainScreen)).read<SettingsProvider>();

  testWidgets('capturas App Store', (tester) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    await prefs.setString('app_language', en ? 'english' : 'spanish');

    app.main();
    await tester.pumpAndSettle();

    // 1. Tiempo → Ritmo: 10 km en 45:00, parciales cada 1000 m.
    await tapText(tester, '10 km');
    await enterField(tester, 1, '45');
    await enterField(tester, 2, '00');
    await tapText(tester, '1000 m', last: true);
    await capture(tester, '01_tiempo_a_ritmo');

    // 2. Ritmo → Tiempo: maratón a 4:59 min/km, parciales cada 5000 m.
    await goToTab(tester, 1);
    await tapText(tester, en ? 'Marathon' : 'Maratón');
    await enterField(tester, 0, '04');
    await enterField(tester, 1, '59');
    await tapText(tester, '5000 m', last: true);
    await capture(tester, '02_ritmo_a_tiempo');

    // 3. Velocidad → Ritmo: 15 km/h.
    await goToTab(tester, 2);
    await enterField(tester, 0, '15');
    await capture(tester, '03_velocidad_a_ritmo');

    // 4. Ritmo → Velocidad: 5:00 min/km.
    await goToTab(tester, 3);
    await enterField(tester, 0, '05');
    await enterField(tester, 1, '00');
    await capture(tester, '04_ritmo_a_velocidad');

    // 5. Modo oscuro sobre la primera pantalla.
    await settings(tester).setDarkMode(true);
    await goToTab(tester, 0);
    await capture(tester, '05_modo_oscuro');

    // 6. Ajustes (en claro).
    await settings(tester).setDarkMode(false);
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    await capture(tester, '06_ajustes');
  });
}
