import 'package:flutter/material.dart';
import 'package:mouqawel_app/fluster_screen.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:provider/provider.dart';

class MouqawelTopbar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onProfilePressed;
  final VoidCallback onSearchPressed;

  const MouqawelTopbar({
    required this.onProfilePressed,
    required this.onSearchPressed,
    Key? key,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);
    final isFlusterScreen =
        navigationProvider.currentScreen.runtimeType == FlusterScreen;
    return AppBar(
      backgroundColor: const Color(0xFFF7F7F7),
      leading: Builder(
        builder: (context) => Container(
          width: 38,
          height: 36,
          margin: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: const Color.fromRGBO(193, 189, 189, 0.5),
              width: 1.2,
            ),
          ),
          child: IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            tooltip: 'Menu',
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            iconSize: 21,
          ),
        ),
      ),
      titleSpacing: 0,
      title: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: SizedBox(
            width: 150,
            height: 50,
            child: Image.asset(
              'assets/images/logo1.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
      actions: [
        if (isFlusterScreen)
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Container(
              width: 38,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(
                    color: const Color.fromRGBO(193, 189, 189, 0.5),
                    width: 1.2),
              ),
              child: Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.search, color: Colors.black),
                  tooltip: 'Search',
                  onPressed: () {
                    Scaffold.of(context).openEndDrawer();
                    onSearchPressed();
                  },
                  iconSize: 21,
                ),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.only(right: 15),
          child: Container(
            width: 38,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(
                  color: const Color.fromRGBO(193, 189, 189, 0.5), width: 0.8),
            ),
            child: Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.person, color: Colors.black),
                tooltip: 'Profile',
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                  onProfilePressed();
                },
                iconSize: 21,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
