import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app.dart';
import 'data/casablanca.dart';
import 'data/nouba_store.dart';
import 'theme/nouba_colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: NoubaColors.cream,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  Casa.ensureInitialized();
  final store = NoubaStore();
  await store.init();
  runApp(NoubaApp(store: store));
}
