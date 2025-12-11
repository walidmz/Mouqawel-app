import 'package:flutter/material.dart';

class CustomLine2 extends StatelessWidget {
  const CustomLine2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 70,
          height: 2,
          color: Colors.amber, // First 40 pixels in amber
        ),
        Expanded(
          child: Container(
            height: 2,
            color: Colors.grey[400], // Rest of the line in grey
          ),
        ),
      ],
    );
  }
}
