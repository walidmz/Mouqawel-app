import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 50, bottom: 10, top: 20),
            child: Text(
              "Mot de passe oublié".tr(),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, top: 25),
            child: Text(
              "Veuillez entrer :".tr(),
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w500),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, bottom: 10, top: 30),
            child: Text(
              "Nom d'utilisateur".tr(),
              style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.normal),
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 200, maxWidth: 350),
            child: Padding(
              padding: const EdgeInsets.only(left: 15, bottom: 30),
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
          const Text(
              "     ______________________  OU  _______________________"),
          Padding(
            padding: const EdgeInsets.only(left: 20, bottom: 10, top: 30),
            child: Text(
              "Email".tr(),
              style: const TextStyle(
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
                decoration: InputDecoration(
                  border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12))),
                  labelText: 'Entrer votre adresse email'.tr(),
                  labelStyle: const TextStyle(
                    color: Color.fromARGB(255, 148, 148, 148),
                  ),
                  prefixIcon: const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Icon(Icons.email),
                  ),
                ),
              ),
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
                  "Réinitialiser le mot de passe".tr(),
                  style: const TextStyle(fontSize: 17),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
