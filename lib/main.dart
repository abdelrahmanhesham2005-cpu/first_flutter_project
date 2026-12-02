import 'package:flutter/material.dart';
import 'OnBoardingScreen.dart';
import 'App_lang.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadLang('en');
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key });
   
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  void refreshLang() {
    setState(() {});
  }
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: Directionality(
        textDirection:
            currentLang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: OnboardingScreen(
          onLangChanged : refreshLang,
        ),
        ),
    );
  }
}
