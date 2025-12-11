import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mouqawel_app/Forgot_password_screen.dart';
import 'package:mouqawel_app/SearchDrawer.dart';
import 'package:mouqawel_app/appbar.dart';
import 'package:mouqawel_app/bottomnavbar.dart';
import 'package:mouqawel_app/event_details.dart';
import 'package:mouqawel_app/events_screen.dart';
import 'package:mouqawel_app/first_splash_screen.dart';
import 'package:mouqawel_app/fluster_screen.dart';
import 'package:mouqawel_app/login_screen.dart';
import 'package:mouqawel_app/login_sidemenu.dart';
import 'package:mouqawel_app/map_screen.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/sidemenu.dart';
import 'package:mouqawel_app/signup_screen.dart';
import 'package:mouqawel_app/widgets/video_player.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
        supportedLocales: const [
          Locale('fr', 'FR'),
          Locale('ar', 'SA'),
        ],
        path: 'assets/translations',
        fallbackLocale: const Locale('fr', 'FR'),
        child: ChangeNotifierProvider(
          // Wrap with Provider
          create: (_) => NavigationProvider(),
          child: const MyApp(),
        )),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return MaterialApp(
          locale: context.locale, // Make sure the locale updates dynamically
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          title: 'Mouqawel App',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          home: const MyHomePage(),
        );
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool _isProfileDrawer = false;

  void _openProfileDrawer() {
    setState(() {
      _isProfileDrawer = true;
    });
    Scaffold.of(context).openEndDrawer();
  }

  void _openSearchDrawer() {
    setState(() {
      _isProfileDrawer = false;
    });
    Scaffold.of(context).openEndDrawer();
  }

  @override
  Widget build(BuildContext context) {
    // Access the NavigationProvider
    final navigationProvider = Provider.of<NavigationProvider>(context);

    return Scaffold(
      appBar: MouqawelTopbar(
        onProfilePressed: _openProfileDrawer,
        onSearchPressed: _openSearchDrawer,
      ),
      drawer: SideMenu(),
      endDrawer: _isProfileDrawer ? LoginSideMenu() : SearchDrawer(),
      bottomNavigationBar: const MouqawelBottomNavbar(),
      // Use the screen from the NavigationProvider
      body: navigationProvider.currentScreen,
    );
  }
}
