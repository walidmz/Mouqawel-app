import 'package:flutter/material.dart';

class CustomLine extends StatelessWidget {
  const CustomLine({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 70,
          height: 4,
          color: Colors.amber, // First 40 pixels in amber
        ),
        Expanded(
          child: Container(
            height: 4,
            color: Colors.grey, // Rest of the line in grey
          ),
        ),
      ],
    );
  }
}
