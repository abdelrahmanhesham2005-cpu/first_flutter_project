import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_lang.dart';

class Loginscreen extends StatelessWidget {
  //const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           Expanded(
            child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
               child:  Image.asset("assets/shopping-screens.png",height: 140,fit: BoxFit.cover,),
            ),
           ),
            SizedBox( width: 15,),
             Expanded(
            child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child:Image.network("https://picsum.photos/200",height: 140, fit: BoxFit.cover,),
              ),
             ),
            SizedBox( width: 15,),
          ],
        ),
        SizedBox(width: 15),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            tr('ImageText'),
            textAlign: TextAlign.center,
            style: GoogleFonts.suwannaphum(
                fontWeight: FontWeight.bold, fontSize: 20, color: Colors.green),
          ),
        ),
      ],
    );
  }
}
