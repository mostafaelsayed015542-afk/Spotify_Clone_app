import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/presentation/profile/cubit/profile_info_cubit.dart';

class ProfileDetails extends StatelessWidget {
  const ProfileDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileInfoCubit()..getUser(),
      child: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height * .25,
        decoration: BoxDecoration(
          color: AppColors.darkGray,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(40),
            bottomRight: Radius.circular(40),
          ),
        ),
        child: BlocBuilder<ProfileInfoCubit, ProfileInfoState>(
          builder: (context, state) {
            bool isloading = state is ProfileInfoLoading;
            if (state is ProfileInfoSuccess) {
              return Skeletonizer(
                enabled: isloading,
                child: Column(
                  children: [
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage(state.getUserEntity.image!),
                          fit: BoxFit.fill,
                        ),
                        border: Border.all(color: Colors.white),
                      ),
                    ),
                    Gap(15),
                    Text(
                      state.getUserEntity.email!,
                      style: TextStyle(fontSize: 16),
                    ),
                    Gap(10),
                    Text(
                      state.getUserEntity.name!,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            } else if (state is ProfileInfoFailure) {
              return Center(child: Text(state.error));
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
