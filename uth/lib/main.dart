import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_app_check/firebase_app_check.dart';

import 'saved_texts_page.dart';
import 'text_classes.dart';
import 'text_store.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initSP();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // await FirebaseAppCheck.instance.activate(
  //   // providerAndroid: AndroidDebugProvider()
  // );
  await FirebaseAuth.instance.signInAnonymously();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _darkMode = false;
  late List<SavedText> _texts;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _texts = loadTexts();
    _loading = false;
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Uth',
    theme: ThemeData(
      colorSchemeSeed: Colors.indigo,
      brightness: Brightness.light,
      useMaterial3: true,
    ),
    darkTheme: ThemeData(
      colorSchemeSeed: Colors.indigo,
      brightness: Brightness.dark,
      useMaterial3: true,
    ),
    themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
    home: _loading
        ? const Scaffold(body: Center(child: CircularProgressIndicator()))
        : SavedTextsPage(
            texts: _texts,
            error: _error,
            onDarkModeChanged: (value) => setState(() => _darkMode = value),
            onErrorDismissed: () => setState(() => _error = null),
            onAddText: _addText,
            onUpdateText: _updateText,
            onTextDeleted: _deleteText,
            onErrorChanged: (error) => setState(() => _error = error),
          ),
  );

  Future<void> _addText(SavedText text) async {
    setState(() {
      _texts = [..._texts, text];
    });
    return saveTexts(_texts);
  }

  Future<void> _updateText(SavedText updated) async {
    setState(() {
      _texts = _texts
        .map((text) => text.id == updated.id ? updated : text)
        .toList();
    });
    return saveTexts(_texts);
  }

  Future<void> _deleteText(SavedText deleted) async {
    setState(() {
      _texts = _texts.where((text) => text.id != deleted.id).toList();
    });
    return saveTexts(_texts);
  }
}
