import 'package:flutter/material.dart';
import 'package:mouqawel_app/widgets/models/CustomGreyLine.dart';

class OffreEmploi extends StatelessWidget {
  const OffreEmploi({super.key});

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
                    const Text(
                      "Assistante Commerciale immobilier",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "SPIF",
                      style: TextStyle(
                          color: Colors.grey[600], fontWeight: FontWeight.w500),
                    )
                  ],
                ),
              ),
              const SizedBox(
                width: 10,
              ),
               Align(
                alignment: Alignment.centerRight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Ariana",
                      style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: Colors.grey[600]),
                    ),
                    const Text(
                      "Permanent",
                      style: TextStyle(
                          color: Colors.amber,
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "publié il y'a 5 ans ",
                      style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: Colors.grey[600]),
                    )
                  ],
                ),
              ),
            ],
          ),
         Padding(
           padding: const EdgeInsets.symmetric(vertical: 10.0),
           child: const  Customgreyline(),
         ),
        ],
      ),
    );
  }
}
