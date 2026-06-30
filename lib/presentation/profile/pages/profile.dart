import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:spotify/common/widget/custom_appbar.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/data/source/auth/firebase_service.dart';
import 'package:spotify/presentation/auth/pages/signin_or_signup_page.dart';
import 'package:spotify/presentation/profile/widgets/favorite_songs.dart';
import 'package:spotify/presentation/profile/widgets/profile_details.dart';
import 'package:spotify/service_locator.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        back: true,
        backgroundColor: AppColors.darkGray,
        title: Text(
          'Profile',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        action: IconButton(
          onPressed: () async {
            await sl<AuthFirebaseService>().signOut();
            if (!context.mounted) return;
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => SigninOrSignupPage()),
            );
          },
          icon: Icon(Icons.logout),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileDetails(),
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              'Favorite Songs',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ),

          Gap(15),
          FavoriteSongs(),
        ],
      ),
    );
  }
}
