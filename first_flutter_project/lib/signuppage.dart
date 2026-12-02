import 'package:flutter/material.dart';
import 'package:first_flutter_project/shoppingscreen.dart';
import 'app_lang.dart';


class Signuppage extends StatefulWidget {
  // const shoppingscreen({super.key, required this.title});
  @override
  State<Signuppage> createState() => _SignuppageState();
}

class _SignuppageState extends State<Signuppage> {
  bool _isPasswordHidden = true;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

   final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formkey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children :[
          TextFormField(
            controller: nameController,
            validator:(value){
              if (value == null || value.isEmpty)    return 'Enter full name';
              if (value[0] != value[0].toUpperCase()) return 'First letter must be capital';
              return null;
            },
            decoration: InputDecoration(labelText: tr('fullName'),border: OutlineInputBorder(),),),
            const SizedBox(height: 14),
          TextFormField(
            controller: emailController,
            validator:(value){
              if (value == null || value.isEmpty) return 'Enter email';
              if (!value.contains('@'))           return 'Email is invalid';
              return null;
            },
            decoration: InputDecoration(labelText: tr('email'),border: OutlineInputBorder(),),),
            const SizedBox(height: 14),
          TextFormField(
            controller: passController,
            validator:(value){
              if (value == null || value.isEmpty) return 'Enter password';
              if (value.length < 6)               return 'Password must contaion 6 digits';
              return null;
            },
            decoration: InputDecoration(labelText: tr('password'),border: OutlineInputBorder(),          
            suffixIcon: IconButton(icon: Icon(_isPasswordHidden ? Icons.visibility: Icons.visibility_off, ),
            onPressed: () {
                 setState(() {
                    _isPasswordHidden = !_isPasswordHidden;
                    });
                   },
              ),
          ),
            obscureText: _isPasswordHidden,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: confirmPassController,
              obscureText: true,
              validator:(value){
                  if (value == null || value.isEmpty)        return 'Confirm password';
                  if (value != passController.text)     return 'Passwords is invalid';
                  return null;
                  },

              decoration: InputDecoration(labelText: tr('confirmPassword'),border: OutlineInputBorder(),
              suffixIcon: IconButton(icon: Icon(_isPasswordHidden ? Icons.visibility: Icons.visibility_off, ),
            onPressed: () {
                 setState(() {
                    _isPasswordHidden = !_isPasswordHidden;
                    });
                   },
              ),
              ),),
            const SizedBox(height: 14),

            ElevatedButton(
                onPressed:(){
                  debugPrint(nameController.text);
                  debugPrint(emailController.text);
                  debugPrint(passController.text);
                  if (_formkey.currentState!.validate()) {
                       myDialog();
                    }
                },
                child:  Text(tr('signUpTitle')),
              ),
        ]
    )
    );
  }
  Future<void> myDialog() async {
    return showDialog<void>(
      context: context,
      //  barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title:  Text(tr('dialogTitle')),
          content:  Text(tr('dialogMessage')),
          actions: <Widget>[
            TextButton(
              child:  Text(tr('thanks')),
              onPressed: () {
                Navigator.of(dialogContext).pop;
                Navigator.of(context).pushReplacement(  
                 PageRouteBuilder(
                    transitionDuration: const Duration(milliseconds: 500),
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        const shoppingscreen(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                      return FadeTransition(
                        opacity: animation,
                        child: child,
                      );
                    },
                  ),
                );
              },
            ),
          ],
        );
      }
    ); //scafold
  }
}