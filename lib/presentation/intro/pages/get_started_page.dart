import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:spotify/common/widget/button.dart';
import 'package:spotify/presentation/choose_mode/pages/choose_mode.dart';

class GetStartedPage extends StatelessWidget {
  const GetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage('assets/images/intro_bg.png'),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 100,
                horizontal: 40,
              ),
              child: Center(
                child: Column(
                  children: [
                    Align(
                      alignment: AlignmentGeometry.topCenter,
                      child: SvgPicture.asset(
                        'assets/vectors/spotify_logo.svg',
                        width: 180,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'Enjoy Listening To Music ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Gap(23),
                    Text(
                      'Lorem ipsum dolor sit amet,\nconsectetur adipiscing elit. Sagittis enim\npurus sed phasellus. Cursus ornare id\nscelerisque aliquam. ',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Gap(23),
                    Button(
                      title: 'Get Started',
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (c) {
                              return ChooseModePage();
                            },
                          ),
                        );
                      },
                    ),
                  
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
