import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mouqawel_app/login_screen.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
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
            const Padding(
              padding: EdgeInsets.only(left: 50),
              child: Text(
                "Création de compte",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 35),
              child: Row(
                children: [
                  const Text(
                    "Vous avez déja un compte?",
                    style: TextStyle(fontSize: 15),
                  ),
                  TextButton(
                    child: const Text(
                      "Je me connecte",
                      style: TextStyle(
                          decoration: TextDecoration.underline, fontSize: 15),
                    ),
                    onPressed: () {
                      navigationProvider.setScreen(const LoginScreen());
                    },
                  ),
                ],
              ),
            ),
            const Text(
                "__________________________  OU  ___________________________"),
            const SizedBox(
              height: 15,
            ),
            const Padding(
              padding: EdgeInsets.only(left: 20, bottom: 10, top: 15),
              child: Text(
                "Nom d'utilisateur",
                style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 200, maxWidth: 350),
              child: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: TextFormField(
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12))),
                    labelText: "Entrer votre nom d'utilisateur",
                    labelStyle: TextStyle(
                      color: Color.fromARGB(255, 148, 148, 148),
                    ),
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Icon(Icons.person_rounded),
                    ),
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 20, bottom: 10, top: 15),
              child: Text(
                "Email",
                style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 200, maxWidth: 350),
              child: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: TextFormField(
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12))),
                    labelText: 'Entrer votre adresse email',
                    labelStyle: TextStyle(
                      color: Color.fromARGB(255, 148, 148, 148),
                    ),
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(
                          12.0), // Adjust padding to fit image size
                      child: Icon(Icons.email),
                    ), // Leading image)
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 20, bottom: 10, top: 15),
              child: Text(
                "Mobile",
                style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 200, maxWidth: 350),
              child: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: TextFormField(
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12))),
                    labelText: 'Entrer votre numéro de teléphone',
                    labelStyle: TextStyle(
                      color: Color.fromARGB(255, 148, 148, 148),
                    ),
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(
                          12.0), // Adjust padding to fit image size
                      child: Icon(Icons.phone_iphone_rounded),
                    ), // Leading image)
                  ),
                ),
              ),
            ),
            Padding(
                padding: const EdgeInsets.only(left: 15, top: 30),
                child: Row(
                  children: [
                    Checkbox.adaptive(
                        value: false,
                        onChanged: (bool? value) {
                          setState(() {});
                        }),
                    const Text("J'ai lu et j'accepte"),
                    TextButton(
                      child: const Text(
                        "les conditions d'utilisation",
                        style: TextStyle(
                            decoration: TextDecoration.underline, fontSize: 15),
                      ),
                      onPressed: () {},
                    ),
                  ],
                )),
            Padding(
              padding: const EdgeInsets.only(left: 40),
              child: SizedBox(
                width: 300,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black,
                    padding: EdgeInsets.all(10),
                  ),
                  child: Text(
                    " Je m'inscris  m'inscris".tr(),
                    style: TextStyle(fontSize: 17),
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
