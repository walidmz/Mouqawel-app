import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:ui' as ui;

import 'package:mouqawel_app/marker_details.dart';
import 'package:mouqawel_app/place_model.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:provider/provider.dart';

class info_window extends StatelessWidget {
  final String imagePath;
  final String activity;
  final VoidCallback onActivityClick;
  final MapMarker mapMarker;

  const info_window({
    super.key,
    required this.imagePath,
    required this.activity,
    required this.onActivityClick,
    required this.mapMarker,
  });

  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Image.asset(
              imagePath,
              width: 150,
              height: 120,
            ),
          ),
          const SizedBox(height: 2),
          RichText(
              text: TextSpan(
            text: "Societe general engineering",
            style: const TextStyle(
                fontSize: 16,
                fontWeight: ui.FontWeight.w600,
                color: Colors.black),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                navigationProvider.setScreen(MarkerDetails(
                  markerName: "Societe general engineering",
                  markerPosition: mapMarker.position,
                  imagePath: imagePath,
                  activity: activity,
                ));
              },
          )),
          Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
              child: RichText(
                  text: TextSpan(
                text: "Activité : ",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: ui.Color.fromRGBO(97, 97, 97, 1),
                ),
                children: <TextSpan>[
                  TextSpan(
                    text: activity,
                    style: const TextStyle(fontSize: 15, color: Colors.black),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        onActivityClick();
                        print("activity clicked");
                      },
                  ),
                ],
              ))),
        ],
      ),
    );
  }
}
