import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify/domain/usecase/song/add_or_remove_favorite_songs.dart';
import 'package:spotify/domain/usecase/song/check_if_favorite.dart';
import 'package:spotify/service_locator.dart';

part 'favorite_button_state.dart';

class FavoriteButtonCubit extends Cubit<FavoriteButtonState> {
  FavoriteButtonCubit() : super(FavoriteButtonInitial());
  Future<void> loadFavoriteStatus(String songId) async {
    try {
      bool isFavorite = await sl<CheckIfFavoriteUsecase>().call(params: songId);

      emit(FavoriteButtonUpdated(isFavorite: isFavorite));
    } catch (e) {
      emit(FavoriteButtonUpdated(isFavorite: false));
    }
  }

  void favoriteButton({required String songid}) async {
    var result = await sl<AddOrRemoveFavoriteSongsUsecase>().call(
      params: songid,
    );
    result.fold((f) {}, (r) {
      emit(FavoriteButtonUpdated(isFavorite: r));
    });
  }
}
