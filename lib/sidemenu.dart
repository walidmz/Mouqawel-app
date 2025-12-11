import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mouqawel_app/appel_offre.dart';
import 'package:mouqawel_app/events_screen.dart';
import 'package:mouqawel_app/guides_screen.dart';
import 'package:mouqawel_app/liste_offres.dart';
import 'package:mouqawel_app/mentions_legales.dart';
import 'package:mouqawel_app/prix_materiaux.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/reglementation_screen.dart';
import 'package:mouqawel_app/services_screen.dart';
import 'package:mouqawel_app/widgets/video_player.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

class SideMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final navigationProvider =
        Provider.of<NavigationProvider>(context, listen: false);
    return Drawer(
      backgroundColor: const Color(0xFFF7F7F7),
      width: 230,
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
            title: const Text("Appels d'offres").tr(),
            onTap: () => {
              navigationProvider
                  .setScreen(AppelOffre()), // Navigate to Forgot Password
              Navigator.pop(context)
            },
          ),
          ListTile(
            title: const Text('Prix des matériaux').tr(),
            onTap: () => {
              navigationProvider.setScreen(
                  const PrixMateriaux()), // Navigate to Forgot Password
              Navigator.pop(context)
            },
          ),
          ListTile(
            title: const Text('Guides').tr(),
            onTap: () => {
              navigationProvider.setScreen(
                  const GuidesScreen()), // Navigate to Forgot Password
              Navigator.pop(context)
            },
          ),
          ListTile(
            title: Text('Réglementation'.tr()),
            onTap: () => {
              navigationProvider.setScreen(
                  const ReglementationScreen()), // Navigate to Forgot Password
              Navigator.pop(context)
            },
          ),
          ListTile(
            title: const Text('Evènements').tr(),
            onTap: () => {
              navigationProvider.setScreen(const EventsScreen()),
              Navigator.pop(context)
            },
          ),
          ListTile(
            title: const Text('Services').tr(),
            onTap: () => {
              navigationProvider.setScreen(
                  const ServicesScreen()), // Navigate to Forgot Password
              Navigator.pop(context)
            },
          ),
          ListTile(
            title: Text("Offres d'emploi").tr(),
            onTap: () => {
              navigationProvider.setScreen(
                  const ListeOffres()), // Navigate to Forgot Password
              Navigator.pop(context)
            },
          ),
          ListTile(
            title: Text("Guides d'utilisation").tr(),
            onTap: () => {
              navigationProvider.setScreen(
                  const VideoPlayerScreen()), // Navigate to Forgot Password
              Navigator.pop(context)
            },
          ),
          ListTile(
            title: Text("Mentions légales").tr(),
            onTap: () => {
              navigationProvider.setScreen(
                  const MentionsLegales()), // Navigate to Forgot Password
              Navigator.pop(context)
            },
          ),
          IconButton(
              onPressed: () {
                // Switch between Arabic and French
                if (context.locale == const Locale('fr', 'FR')) {
                  context.setLocale(const Locale('ar', 'SA'));
                } else {
                  context.setLocale(const Locale('fr', 'FR'));
                }
                Navigator.pop(context);
              },
              icon: context.locale == const Locale('fr', 'FR')
                  ? Image.asset('assets/images/saudi-arabia.png',
                      width: 30, height: 30)
                  : Image.asset('assets/images/france.png',
                      width: 30, height: 30)),
        ],
      ),
    );
  }
}
