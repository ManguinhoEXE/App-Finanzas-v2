import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:aura/main.dart' as app;

Future<void> pumpUntilFound(
  WidgetTester tester,
  Finder finder, {
  Duration timeout = const Duration(seconds: 30),
}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) return;
  }
  fail('Widget no encontrado tras $timeout: $finder');
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('E2E Aura', () {
    testWidgets('arranca la app y muestra la pantalla de login',
        (tester) async {
      app.main();

      await pumpUntilFound(
        tester,
        find.byKey(const ValueKey('login_button')),
      );

      expect(find.byKey(const ValueKey('login_input')), findsOneWidget);
      expect(find.byKey(const ValueKey('password_input')), findsOneWidget);
      expect(find.text('USUARIO O CORREO ELECTRONICO'), findsOneWidget);
    });

    testWidgets('valida el formulario vacio en login', (tester) async {
      app.main();

      await pumpUntilFound(
        tester,
        find.byKey(const ValueKey('login_button')),
      );

      await tester.tap(find.byKey(const ValueKey('login_button')));
      await tester.pumpAndSettle();

      expect(find.text('Ingresa tu usuario o correo'), findsOneWidget);
    });
  });
}
