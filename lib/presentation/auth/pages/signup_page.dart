import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:spotify/common/widget/button.dart';
import 'package:spotify/common/widget/custom_appbar.dart';
import 'package:spotify/common/widget/custom_text_field.dart';
import 'package:spotify/data/model/auth/auth_model.dart';
import 'package:spotify/domain/usecase/sign_up_usecase.dart';
import 'package:spotify/helpers/is_dark_mode.dart';
import 'package:spotify/presentation/auth/pages/signin_page.dart';
import 'package:spotify/presentation/home/pages/home.dart';
import 'package:spotify/service_locator.dart';

// ignore: must_be_immutable
class SignupPage extends StatelessWidget {
  SignupPage({super.key});
  TextEditingController name = TextEditingController();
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
              registerText(context),
              Gap(50),
              CustomTextField(
                hintText: 'Full Name',
                isPassword: false,
                controller: name,
                darkmode: context.isDarkMode,
              ),
              Gap(20),
              CustomTextField(
                hintText: 'Email',
                isPassword: false,
                controller: email,
                darkmode: context.isDarkMode,
              ),
              Gap(20),
              CustomTextField(
                hintText: 'Password',
                isPassword: true,
                controller: password,
                darkmode: context.isDarkMode,
              ),
              Gap(30),
              Button(
                onPressed: () async {
                  var result = await sl<SignUpUsecase>().call(
                    params: AuthModel(
                      fullname: name.text.toString(),
                      email: email.text.toString(),
                      password: password.text.toString(),
                    ),
                  );
                  result.fold(
                    (l) {
                      var snackbar = SnackBar(content: Text(l));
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
                title: 'Creat Account',
              ),
              Gap(10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Do you have an account ?  ',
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
                            return SigninPage();
                          },
                        ),
                      );
                    },
                    child: Text(
                      'Sign in',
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

Widget registerText(BuildContext context) {
  return Text(
    'Register',
    style: TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.bold,
      color: context.isDarkMode ? Colors.white : Colors.black,
    ),
  );
}
