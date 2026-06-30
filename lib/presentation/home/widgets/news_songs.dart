import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/domain/entities/song/song_entity.dart';
import 'package:spotify/helpers/is_dark_mode.dart';
import 'package:spotify/presentation/home/cubit/news_songs_cubit.dart';
import 'package:spotify/presentation/song_player/pages/song_player.dart';

class NewsSongs extends StatelessWidget {
  const NewsSongs({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewsSongsCubit()..getNewsSongs(),
      child: SizedBox(
        height: 200,
        child: BlocBuilder<NewsSongsCubit, NewsSongsState>(
          builder: (context, state) {
            bool isloading = state is NewsSongsLoading;
            if (state is NewsSongsSuccess) {
              return Skeletonizer(
                enabled: isloading,

                child: newsSongItem(state.songs),
              );
            } else if (state is NewsSongsFailure) {
              return Center(child: Text(state.error.toString()));
            }
            return Center();
          },
        ),
      ),
    );
  }

  Widget newsSongItem(List<SongEntity> songs) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SongPlayerPage(songEntity: songs[index]),
              ),
            );
          },
          child: SizedBox(
            width: 160,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: songs[index].artist == 'Amr Diab'
                            ? AssetImage('assets/images/amr_diab.jpg')
                            : AssetImage('assets/images/tamer_ashour.jpg'),
                      ),
                    ),
                    child: Align(
                      alignment: AlignmentGeometry.bottomRight,
                      child: Container(
                        height: 40,
                        width: 40,
                        transform: Matrix4.translationValues(10, 10, 0),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.isDarkMode
                              ? AppColors.darkGray
                              : Color(0xff959595),
                        ),
                        child: Icon(Icons.play_arrow, color: AppColors.primary),
                      ),
                    ),
                  ),
                ),
                Gap(10),
                Text(
                  songs[index].title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                Gap(5),
                Text(
                  songs[index].artist,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w300),
                ),
              ],
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => Gap(15),
      itemCount: songs.length,
    );
  }
}
