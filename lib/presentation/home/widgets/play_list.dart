import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spotify/presentation/home/cubit/playlist_cubit.dart';
import 'package:spotify/presentation/home/widgets/play_list_item.dart';

class PlayList extends StatefulWidget {
  const PlayList({super.key, required this.isLimited});
  final bool isLimited;
  @override
  State<PlayList> createState() => _PlayListState();
}

class _PlayListState extends State<PlayList> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PlayListCubit()..getPlayList(),
      child: BlocBuilder<PlayListCubit, PlayListState>(
        builder: (context, state) {
          bool isloading = state is PlayListLoading;
          if (state is PlayListSuccess) {
            return Skeletonizer(
              enabled: isloading,
              effect: ShimmerEffect(
                baseColor: Colors.grey.shade800,
                highlightColor: Colors.grey.shade700,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 30),
                child: Column(
                  children: [
                    ListView.separated(
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return PlayListItem(songs: state.songs[index]);
                      },
                      separatorBuilder: (context, index) => Gap(15),
                      itemCount: widget.isLimited ? 3 : state.songs.length,
                    ),
                  ],
                ),
              ),
            );
          } else if (state is PlayListFailure) {
            return Center(child: Text(state.error));
          } else {
            return Center(child: Text(""));
          }
        },
      ),
    );
  }
}
