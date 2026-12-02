import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'App_lang.dart';
import 'ShoppingScreen.dart';
import 'SignUpPage.dart';

//display login form 
//display Two image 
class LoginScreen extends StatefulWidget {
  final VoidCallback? onLangChanged;
  const LoginScreen({super.key, this.onLangChanged});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isPasswordHidden = true;

  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  final _formkey = GlobalKey<FormState>();

  void dispose() {
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection:
            currentLang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
            appBar: AppBar(
              title: Text(tr('loginTitle')),
              backgroundColor: Colors.blue,
              centerTitle: true,
              actions: [
                AppLang(
                  onChanged: () {
                    setState(() {});
                    widget.onLangChanged?.call();
                  },
                ),
              ],
            ),
            body: SingleChildScrollView(
                child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formkey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(
                                    "assets/shopping-screens.png",
                                    height: 140,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    "https://picsum.photos/200",
                                    height: 140,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                            ],
                          ),
                          SizedBox(width: 15),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Text(
                              tr('ImageText'),
                              textAlign: TextAlign.center,
                              style: GoogleFonts.suwannaphum(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.green),
                            ),
                          ),
                          SizedBox(
                            width: 15,
                          ),
                          TextFormField(
                            controller: emailController,
                            validator: (value) {
                              if (value == null || value.isEmpty)
                                return 'Enter email';
                              if (!value.contains('@'))
                                return 'Email is invalid';
                              return null;
                            },
                            decoration: InputDecoration(
                              labelText: tr('email'),
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(
                            height: 14,
                          ),
                          TextFormField(
                            controller: passController,
                            obscureText: _isPasswordHidden,
                            validator: (value) {
                              if (value == null || value.isEmpty)
                                return 'Enter password';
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
                          ),
                          const SizedBox(
                            height: 14,
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: submitLogin,
                              child: Text(tr('loginButton')),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => SignUpPage()),
                              );
                            },
                            child: Text(tr('signUpTitle')),
                          ),
                        ],
                      ),
                    )))));
  }

//display validation in the form and replace to the next page using Material Page Route
  void submitLogin() {
    if (_formkey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ShoppingScreen()),
      );
    }
  }
}
