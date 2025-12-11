import 'package:flutter/material.dart';
import 'package:mouqawel_app/widgets/CustomLine2.dart';
import 'package:mouqawel_app/widgets/sponsors_carousel.dart';

class OurSponsors extends StatelessWidget {
  const OurSponsors({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Nos sponsors",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: CustomLine2(),
              ),
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(width: 0.3, color: Colors.grey),
                ),
                child: const Padding(
                    padding: EdgeInsets.all(18), child: SponsorsCarousel()),
              ),
            ],
          )),
    );
  }
}
