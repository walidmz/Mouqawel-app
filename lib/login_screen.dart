import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mouqawel_app/Forgot_password_screen.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/signup_screen.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool light = true;
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    final navigationProvider =
        Provider.of<NavigationProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 18, bottom: 10),
              child: Text(
                "Connexion à votre compte".tr(),
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 35, bottom: 10),
              child: RichText(
                text: TextSpan(
                  text: "Pas encore inscrit?".tr(),
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                  children: [
                    TextSpan(
                      text: " Je m'inscris ".tr(),
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          navigationProvider.setScreen(const SignupScreen());
                        },
                    ),
                    TextSpan(
                      text: ' en 2 minutes !'.tr(),
                      style: const TextStyle(color: Colors.black, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            const Text(
                "__________________________  OU  ___________________________"),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 10, top: 15),
              child: Text(
                "Nom d'utilisateur".tr(),
                style:
                    const TextStyle(fontSize: 19, fontWeight: FontWeight.w400),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 200, maxWidth: 350),
              child: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12))),
                    labelText: "Entrer votre nom d'utilisateur".tr(),
                    labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 148, 148, 148),
                    ),
                    prefixIcon: const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Icon(Icons.person_rounded),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 10, top: 15),
              child: Text(
                "Mot de passe".tr(),
                style:
                    const TextStyle(fontSize: 19, fontWeight: FontWeight.w400),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 200, maxWidth: 350),
              child: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: TextFormField(
                  obscureText: _isObscure,
                  decoration: InputDecoration(
                      border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12))),
                      labelText: 'Entrer votre mot de passe'.tr(),
                      labelStyle: const TextStyle(
                        color: Color.fromARGB(255, 148, 148, 148),
                      ),
                      prefixIcon: const Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Icon(Icons.lock_rounded),
                      ),
                      suffixIcon: IconButton(
                          icon: _isObscure
                              ? const Icon(Icons.visibility)
                              : const Icon(Icons.visibility_off),
                          onPressed: () {
                            setState(() {
                              _isObscure = !_isObscure;
                            });
                          })),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, top: 30),
              child: Row(
                children: [
                  Switch(
                    value: light,
                    activeColor: Colors.amber,
                    onChanged: (bool value) {
                      setState(() {
                        light = value;
                      });
                    },
                  ),
                  Text("Rester connecté".tr(),
                      style:
                          const TextStyle(color: Colors.black, fontSize: 16)),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: TextButton(
                      child: Text("Mot de passe oublié?".tr(),
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              decoration: TextDecoration.underline)),
                      onPressed: () {
                        navigationProvider
                            .setScreen(const ForgotPasswordScreen());
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 40, top: 30),
              child: SizedBox(
                width: 300,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.all(10),
                  ),
                  child: Text(
                    "Se connecter".tr(),
                    style: const TextStyle(fontSize: 17),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
