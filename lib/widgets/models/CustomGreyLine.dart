import 'package:flutter/material.dart';

class Customgreyline extends StatelessWidget {
  const Customgreyline({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 0.8,
            color: Colors.grey,
          ),
        )
      ],
    );
  }
}
