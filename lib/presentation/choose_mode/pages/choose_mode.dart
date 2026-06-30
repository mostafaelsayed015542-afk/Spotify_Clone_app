import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:spotify/common/widget/button.dart';
import 'package:spotify/presentation/auth/pages/signin_or_signup_page.dart';
import 'package:spotify/presentation/choose_mode/bloc/cubit/choose_mode_cubit.dart';

class ChooseModePage extends StatelessWidget {
  const ChooseModePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage('assets/images/choose_mode_bg.png'),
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
                      'Choose Mode ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Gap(40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                context.read<ChooseModeCubit>().updateTheme(
                                  ThemeMode.dark,
                                );
                              },
                              child: Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade800,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: SvgPicture.asset(
                                    'assets/vectors/moon.svg',
                                  ),
                                ),
                              ),
                            ),
                            Gap(10),
                            Text(
                              'Dark Mode ',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Gap(45),
                        Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                context.read<ChooseModeCubit>().updateTheme(
                                  ThemeMode.light,
                                );
                              },
                              child: Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade800,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: SvgPicture.asset(
                                    'assets/vectors/sun.svg',
                                  ),
                                ),
                              ),
                            ),
                            Gap(10),
                            Text(
                              'Light Mode ',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Gap(40),
                    Button(
                      title: 'Continue',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (c) {
                              return SigninOrSignupPage();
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
