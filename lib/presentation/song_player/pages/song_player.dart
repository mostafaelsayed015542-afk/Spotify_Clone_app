import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:spotify/common/widget/custom_appbar.dart';
import 'package:spotify/common/widget/favorite_button.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/domain/entities/song/song_entity.dart';
import 'package:spotify/presentation/song_player/cubit/song_player_cubit.dart';

class SongPlayerPage extends StatelessWidget {
  final SongEntity songEntity;
  const SongPlayerPage({super.key, required this.songEntity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        back: true,
        title: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            'Now Playing',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
        ),
        action: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
        ),
      ),
      body: BlocProvider(
        create: (context) => SongPlayerCubit()..loadSong(songEntity.path),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                songCover(context, songEntity),
                Gap(20),
                songDetials(songEntity),
                Gap(30),
                songPlayerControls(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget songPlayerControls(BuildContext context) {
    return BlocBuilder<SongPlayerCubit, SongPlayerState>(
      builder: (context, state) {
        final cubit = context.read<SongPlayerCubit>();
        if (state is SongPlayerSuccess) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                Slider(
                  padding: EdgeInsets.zero,
                  activeColor: AppColors.primary,
                  inactiveColor: Colors.white,
                  value: cubit.songPosition.inSeconds > 0
                      ? cubit.songPosition.inSeconds.toDouble()
                      : 0,
                  min: 0.0,
                  max: cubit.songDuration.inSeconds > 0
                      ? cubit.songDuration.inSeconds.toDouble()
                      : 1,
                  onChanged: (v) {},
                ),
                Gap(15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(formationDuration(cubit.songPosition)),
                    Text(formationDuration(cubit.songDuration)),
                  ],
                ),
                Gap(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        cubit.playOrPause();
                      },
                      child: Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                        child: Center(
                          child: Icon(
                            cubit.audioPlayer.playing
                                ? Icons.pause
                                : Icons.play_arrow,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        } else if (state is SongPlayerFailure) {
          return Center(child: Text(state.error));
        } else if (state is SongPlayerLoading) {
          return Center(child: CircularProgressIndicator());
        }
        return SizedBox();
      },
    );
  }

  String formationDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    String seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }
}

Widget songCover(BuildContext context, SongEntity songEntity) {
  return Container(
    height: MediaQuery.of(context).size.height * 0.5,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(25),
      image: DecorationImage(
        fit: BoxFit.cover,
        image: songEntity.artist == 'Amr Diab'
            ? AssetImage('assets/images/amr_diab.jpg')
            : AssetImage('assets/images/tamer_ashour.jpg'),
      ),
    ),
  );
}

Widget songDetials(SongEntity songEntity) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            songEntity.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
          const SizedBox(height: 5),
          Text(
            songEntity.artist,
            style: const TextStyle(fontWeight: FontWeight.w300, fontSize: 20),
          ),
        ],
      ),
      FavoriteButton(songEntity: songEntity),
    ],
  );
}
