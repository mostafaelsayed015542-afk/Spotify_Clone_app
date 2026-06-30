import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/common/favorite_button/cubit/favorite_button_cubit.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/domain/entities/song/song_entity.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.songEntity});
  final SongEntity songEntity;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          FavoriteButtonCubit()..loadFavoriteStatus(songEntity.id),
      child: BlocBuilder<FavoriteButtonCubit, FavoriteButtonState>(
        builder: (context, state) {
          if (state is FavoriteButtonUpdated) {
            return IconButton(
              onPressed: () {
                context.read<FavoriteButtonCubit>().favoriteButton(
                  songid: songEntity.id,
                );
              },
              icon: Icon(
                state.isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border_outlined,
                color: state.isFavorite
                    ? AppColors.primary
                    : AppColors.backGroungLightColor,
                size: 22,
              ),
            );
          }
          if (state is FavoriteButtonInitial) {
            return IconButton(
              onPressed: () {
                context.read<FavoriteButtonCubit>().favoriteButton(
                  songid: songEntity.id,
                );
              },
              icon: Icon(
                songEntity.isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border_outlined,
                color: songEntity.isFavorite
                    ? AppColors.primary
                    : AppColors.backGroungLightColor,
                size: 22,
              ),
            );
          } else {
            return Container();
          }
        },
      ),
    );
  }
}
