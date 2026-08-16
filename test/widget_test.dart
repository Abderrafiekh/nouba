import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nouba/app.dart';
import 'package:nouba/data/casablanca.dart';
import 'package:nouba/data/nouba_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    GoogleFonts.config.allowRuntimeFetching = false;
    Casa.ensureInitialized();
  });

  testWidgets('Welcome shows Nouba wordmark and both CTAs', (tester) async {
    final store = NoubaStore();
    await store.init();
    await tester.pumpWidget(NoubaApp(store: store));
    await tester.pump();
    expect(find.text('Nouba'), findsWidgets);
    expect(find.text('Book as a client'), findsOneWidget);
    expect(find.text('Open owner dashboard'), findsOneWidget);
    expect(
      find.text('Stop running your business from WhatsApp.'),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
