// Basic smoke test: the app boots and renders the home screen.
//
// SharedPreferences is mocked so the app's persisted-prefs provider can be
// overridden without touching real device storage.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterapp/app/app.dart';
import 'package:flutterapp/core/services/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App boots and shows the home screen', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Welcome to your enterprise Flutter app'),
      findsOneWidget,
    );
  });
}
