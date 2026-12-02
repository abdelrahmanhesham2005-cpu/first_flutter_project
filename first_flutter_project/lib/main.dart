import 'package:first_flutter_project/Loginscreen.dart';
import 'package:first_flutter_project/signuppage.dart';
import 'package:flutter/material.dart';
import 'app_lang.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadLang('en');
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  //const MyApp({super.key});
 @override
  State<MyApp> createState() => _MyAppState();
} 
  class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(
        textDirection:
            currentLang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
       child:Scaffold(
        appBar: AppBar(
            title:  Text(tr('loginTitle')),
            backgroundColor: Colors.blue,
            centerTitle: true,
            actions: [
              AppLang(
                onChanged: () {
                  setState(() {});
                },
              ),
            ],
            ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Loginscreen(),
                Signuppage(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
