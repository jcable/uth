import 'package:shared_preferences/shared_preferences.dart';
import 'text_classes.dart';

late SharedPreferences prefs;

Future<void> initSP() async {
  prefs = await SharedPreferences.getInstance();
}

List<SavedText> loadTexts() {
  final List<String>? keys = prefs.getStringList('saved_texts');
  if (keys != null) { 
    return keys.map((key) => SavedText.fromJson(prefs.getString(key)??'')).toList();
  }
  return [];
}

Future<void> saveTexts(List<SavedText> texts) async {
  final List<String> keys = texts.map((text) => text.name).toList();
  await prefs.setStringList('saved_texts', keys);
  await Future.wait(texts.map((text) => prefs.setString(text.name, text.toJson())));
}