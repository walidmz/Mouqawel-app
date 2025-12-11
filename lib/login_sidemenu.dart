import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mouqawel_app/Forgot_password_screen.dart';
import 'package:mouqawel_app/login_screen.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/signup_screen.dart';
import 'package:provider/provider.dart';

class LoginSideMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final navigationProvider =
        Provider.of<NavigationProvider>(context, listen: false);

    return Drawer(
      backgroundColor: const Color(0xFFF7F7F7),
      width: 280,
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: ListTile(
              title: Image.asset(
                "assets/images/logo1.png",
                width: 120,
                height: 50,
              ),
              minVerticalPadding: 20,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.login),
            title: const Text('Connexion').tr(),
            onTap: () {
              navigationProvider.setScreen(const LoginScreen());
              Navigator.pop(context); // Close the drawer
            },
          ),
          ListTile(
            leading: const Icon(Icons.person_add_alt_1),
            title: const Text('Inscription').tr(),
            onTap: () {
              navigationProvider
                  .setScreen(const SignupScreen()); // Navigate to Signup
              Navigator.pop(context); // Close the drawer
            },
          ),
          ListTile(
            leading: const Icon(Icons.question_mark),
            title: const Text('Mot de passe oublié ?').tr(),
            onTap: () {
              navigationProvider.setScreen(
                  const ForgotPasswordScreen()); // Navigate to Forgot Password
              Navigator.pop(context); // Close the drawer
            },
          ),
        ],
      ),
    );
  }
}
