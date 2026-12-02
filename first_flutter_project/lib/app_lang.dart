import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

Map<String, String> currentWords = {};
String currentLang = 'en';

Future<void> loadLang(String lang) async {
  currentLang = lang;
  final fileName = lang == 'ar' ? 'ar-EG.json' : 'en-US.json';
  String data = await rootBundle.loadString('assets/lang/$fileName');
  Map<String, dynamic> decoded = json.decode(data);
  currentWords = decoded.map((key, value) => MapEntry(key, value.toString()));
}

String tr(String key) {
  return currentWords[key] ?? key;
}

Future<void> toggleLang() async {
  if (currentLang == 'en') {
    await loadLang('ar');
  } else {
    await loadLang('en');
  }
}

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
