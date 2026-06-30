import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/helpers/is_dark_mode.dart';
import 'package:spotify/presentation/profile/cubit/get_favorite_songs_cubit.dart';
import 'package:spotify/presentation/song_player/pages/song_player.dart';

class FavoriteSongs extends StatelessWidget {
  const FavoriteSongs({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetFavoriteSongsCubit()..getFavoriteSongs(),
      child: BlocBuilder<GetFavoriteSongsCubit, GetFavoriteSongsState>(
        builder: (context, state) {
          bool isloading = state is GetFavoriteSongsLoading;
          if (state is GetFavoriteSongsSuccess) {
            var songs = state.favoriteSongs;
            return Skeletonizer(
              enabled: isloading,

              child: ListView.separated(
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SongPlayerPage(
                                      songEntity: songs[index],
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                height: 45,
                                width: 45,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: context.isDarkMode
                                      ? AppColors.darkGray
                                      : const Color(0xffE6E6E6),
                                ),
                                child: Icon(
                                  Icons.play_arrow_rounded,
                                  color: context.isDarkMode
                                      ? const Color(0xff959595)
                                      : const Color(0xff555555),
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  songs[index].title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  songs[index].artist,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) => Gap(15),
                itemCount: songs.length,
              ),
            );
          } else if (state is GetFavoriteSongsFailure) {
            return Center(child: Text(state.error));
          }
          return Container();
        },
      ),
    );
  }
}
