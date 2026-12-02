import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

// Holds the active dictionary of translated strings for the current locale
Map<String, String> currentWords = {};
// Tracks the active language code (en or ar)
String currentLang = 'en';

// Loads JSON translation entries for [lang] from assets and updates [currentWords].
Future<void> loadLang(String lang) async {
  currentLang = lang;
  final fileName = lang == 'ar' ? 'ar-EG.json' : 'en-US.json';
  String data = await rootBundle.loadString('assets/lang/$fileName');
  Map<String, dynamic> decoded = json.decode(data);
  currentWords = decoded.map((key, value) => MapEntry(key, value.toString()));
}
// Returns the translated string for [key], falling back to [key] if missing.
String tr(String key) {
  return currentWords[key] ?? key;
}
// Switches between English and Arabic and reloads the corresponding language file.
Future<void> toggleLang() async {
  if (currentLang == 'en') {
    await loadLang('ar');
  } else {
    await loadLang('en');
  }
}
// Button widget that toggles the app language and triggers [onChanged].
class AppLang extends StatelessWidget {
  const AppLang({
    super.key,
    required this.onChanged,
  });
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () async {
        await toggleLang();
        onChanged();
      },
      child: Text(
        tr('toggleLang'),
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
