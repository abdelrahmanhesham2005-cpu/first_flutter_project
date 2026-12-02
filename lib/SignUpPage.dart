import 'package:flutter/material.dart';
import 'App_lang.dart';
import 'ShoppingScreen.dart';

//display sign up form with validation
class SignUpPage extends StatefulWidget {
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool _isPasswordHidden = true;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Directionality(textDirection:
            currentLang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child:Scaffold(
        appBar: AppBar(
          title:  Text(tr('signUpTitle')),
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
          padding: const EdgeInsets.all(20),
          child:Form(
              key: _formkey,
              child: Column(
                mainAxisSize: MainAxisSize.min, 
                children: [
                TextFormField(
                  controller: nameController,
                  validator: (value) {
                    if (value == null || value.isEmpty)
                      return 'Enter full name';
                    if (value[0] != value[0].toUpperCase())
                      return 'First letter must be capital';
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: tr('fullName'),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Enter email';
                    if (!value.contains('@')) return 'Email is invalid';
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: tr('email'),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: passController,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Enter password';
                    if (value.length < 6)
                      return 'Password must contaion 6 digits';
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: tr('password'),
                    border: OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordHidden
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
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
                  obscureText: _isPasswordHidden,
                  validator: (value) {
                    if (value == null || value.isEmpty)
                      return 'Confirm password';
                    if (value != passController.text)
                      return 'Passwords is invalid';
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: tr('confirmPassword'),
                    border: OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordHidden
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordHidden = !_isPasswordHidden;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                
                //button used to navigate 
                ElevatedButton(
                  onPressed: () {
                    debugPrint(nameController.text);
                    debugPrint(emailController.text);
                    debugPrint(passController.text);
                    if (_formkey.currentState!.validate()) {
                      myDialog();
                    }
                  },
                  child: Text(tr('signUpTitle')),
                ),
              ]
            )
          ),
        ),
       ),
      );
  }

//display a message after completing an account
  Future<void> myDialog() async {
    return showDialog<void>(
        context: context,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: Text(tr('dialogTitle')),
            content: Text(tr('dialogMessage')),
            actions: <Widget>[
              TextButton(
                child: Text(tr('thanks')),
                onPressed: () {
                  Navigator.of(dialogContext).pop;
                  Navigator.of(context).pushReplacement(
                    PageRouteBuilder(
                      transitionDuration: const Duration(milliseconds: 500),
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          const ShoppingScreen(),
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
        }); //scafold
  }
}
