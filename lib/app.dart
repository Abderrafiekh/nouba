import 'package:flutter/material.dart';

import 'data/nouba_store.dart';
import 'screens/welcome_screen.dart';
import 'theme/nouba_theme.dart';
import 'widgets/chrome.dart';

class NoubaApp extends StatelessWidget {
  const NoubaApp({super.key, required this.store});

  final NoubaStore store;

  @override
  Widget build(BuildContext context) {
    return NoubaScope(
      store: store,
      child: MaterialApp(
        title: 'Nouba',
        debugShowCheckedModeBanner: false,
        theme: NoubaTheme.light(),
        builder: (context, child) => PhoneFrame(child: child ?? const SizedBox.shrink()),
        home: const WelcomeScreen(),
      ),
    );
  }
}
