import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeTopCard extends StatelessWidget {
  const HomeTopCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      child: Stack(
        children: [
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: SvgPicture.asset('assets/vectors/home_top_card.svg'),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 60.0),
            child: Align(
              alignment: Alignment.bottomRight,
              child: Image.asset('assets/images/home_artist.png'),
            ),
          ),
        ],
      ),
    );
  }
}
