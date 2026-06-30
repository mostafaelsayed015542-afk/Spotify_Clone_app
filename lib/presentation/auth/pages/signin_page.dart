import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:spotify/common/widget/button.dart';
import 'package:spotify/common/widget/custom_appbar.dart';
import 'package:spotify/common/widget/custom_text_field.dart';
import 'package:spotify/data/model/auth/auth_signin_model.dart';
import 'package:spotify/domain/usecase/sign_in_usecase.dart';
import 'package:spotify/helpers/is_dark_mode.dart';
import 'package:spotify/presentation/auth/pages/signup_page.dart';
import 'package:spotify/presentation/home/pages/home.dart';
import 'package:spotify/service_locator.dart';

// ignore: must_be_immutable
class SigninPage extends StatelessWidget {
  SigninPage({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomAppbar(
                back: false,
                title: SvgPicture.asset(
                  'assets/vectors/spotify_logo.svg',
                  height: 50,
                ),
              ),
              Gap(50),
              Text(
                'Sign In',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: context.isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              Gap(50),
              CustomTextField(
                controller: email,
                hintText: 'Email',
                isPassword: false,
                darkmode: context.isDarkMode,
              ),
              Gap(20),
              CustomTextField(
                controller: password,
                hintText: 'Password',
                isPassword: true,
                darkmode: context.isDarkMode,
              ),
              Gap(30),
              Button(
                onPressed: () async {
                  var result = await sl<SignInUsecase>().call(
                    params: AuthSigninModel(
                      email: email.text.toString(),
                      password: password.text.toString(),
                    ),
                  );
                  result.fold(
                    (l) {
                      var snackbar = SnackBar(content: Text(l.toString()));
                      ScaffoldMessenger.of(context).showSnackBar(snackbar);
                    },
                    (r) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (BuildContext context) => HomePage(),
                        ),
                        (root) => false,
                      );
                    },
                  );
                },
                title: 'Sign In',
              ),
              Gap(10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Not A Member ?  ",
                    style: TextStyle(
                      color: context.isDarkMode ? Colors.white : Colors.black,
                      fontSize: 17,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (c) {
                            return SignupPage();
                          },
                        ),
                      );
                    },
                    child: Text(
                      'Sign up',
                      style: TextStyle(color: Colors.blueAccent, fontSize: 17),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
