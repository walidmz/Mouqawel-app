import 'package:flutter/material.dart';
import 'package:mouqawel_app/widgets/CustomLine2.dart';
import 'package:mouqawel_app/widgets/models/CustomGreyLine.dart';

class BrouillonWidget extends StatefulWidget {
  const BrouillonWidget({super.key});

  @override
  State<BrouillonWidget> createState() => _BrouillonWidgetState();
}

class _BrouillonWidgetState extends State<BrouillonWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.drive_file_rename_outline_rounded),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            "Brouillon",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "Date",
                      style: TextStyle(
                          color: Colors.grey[600], fontWeight: FontWeight.w500),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Text(
                        "Oct 02,2024",
                        style: TextStyle(
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 50,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  style: TextButton.styleFrom(
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      side: BorderSide(color: Colors.black, width: 0.3),
                    ),
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.quick_contacts_mail_rounded),
                  label: const Text("Continuer la publication"),
                ),
              ),
            ],
          ),
          const CustomLine2(),
        ],
      ),
    );
  }
}
