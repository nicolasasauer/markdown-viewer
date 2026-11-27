import 'package:flutter/material.dart';

import 'src/l10n.dart';
import 'src/viewer_page.dart';

/// Set by the screenshot workflow (`--dart-define=SCREENSHOTS=true`). Flutter
/// only publishes its semantics tree while an accessibility service is
/// running; without it `uiautomator dump` sees no buttons to tap.
const _screenshots = bool.fromEnvironment('SCREENSHOTS');

void main() {
  if (_screenshots) {
    WidgetsFlutterBinding.ensureInitialized();
    // The handle is never disposed, so semantics stay on for the whole run.
    SemanticsBinding.instance.ensureSemantics();
  }
  runApp(const MarkdownViewerApp());
}

class MarkdownViewerApp extends StatefulWidget {
  const MarkdownViewerApp({super.key});

  @override
  State<MarkdownViewerApp> createState() => _MarkdownViewerAppState();
}

class _MarkdownViewerAppState extends State<MarkdownViewerApp> {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeData _theme(Brightness brightness) => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6E66F2),
      brightness: brightness,
      dynamicSchemeVariant: DynamicSchemeVariant.neutral,
    ),
    appBarTheme: const AppBarTheme(scrolledUnderElevation: 0),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => context.l10n.appTitle,
      // German or English, following the system language (English otherwise).
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: _themeMode,
      home: Builder(
        builder: (context) => ViewerPage(
          onToggleTheme: () => setState(() {
            final dark = Theme.of(context).brightness == Brightness.dark;
            _themeMode = dark ? ThemeMode.light : ThemeMode.dark;
          }),
        ),
      ),
    );
  }
}
