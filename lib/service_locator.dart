import 'package:get_it/get_it.dart';
import 'package:spotify/data/repo/auth/auth_repo_imp.dart';
import 'package:spotify/data/repo/song/song_repo_imp.dart';
import 'package:spotify/data/source/auth/firebase_service.dart';
import 'package:spotify/data/source/song/song_firebase.dart';
import 'package:spotify/domain/repo/auth/auth_repo.dart';
import 'package:spotify/domain/repo/song/song_repo.dart';
import 'package:spotify/domain/usecase/get_user_usecase.dart';
import 'package:spotify/domain/usecase/sign_in_usecase.dart';
import 'package:spotify/domain/usecase/sign_up_usecase.dart';
import 'package:spotify/domain/usecase/song/add_or_remove_favorite_songs.dart';
import 'package:spotify/domain/usecase/song/check_if_favorite.dart';
import 'package:spotify/domain/usecase/song/get_favorite_songs.dart';
import 'package:spotify/domain/usecase/song/get_news_songs.dart';
import 'package:spotify/domain/usecase/song/get_play_list.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  sl.registerSingleton<AuthFirebaseService>(AuthFirebaseServiceImpl());
  sl.registerSingleton<AuthRepo>(AuthRepoImp());
  sl.registerSingleton<SongRepo>(SongRepoImp());
  sl.registerSingleton<SignUpUsecase>(SignUpUsecase());
  sl.registerSingleton<SignInUsecase>(SignInUsecase());
  sl.registerSingleton<GetNewsSongsUseCase>(GetNewsSongsUseCase());
  sl.registerSingleton<SongFireBaseSource>(SongFireBaseSourceImpl());
  sl.registerSingleton<GetPlayListUseCase>(GetPlayListUseCase());
  sl.registerSingleton<AddOrRemoveFavoriteSongsUsecase>(
    AddOrRemoveFavoriteSongsUsecase(),
  );
  sl.registerSingleton<IsFavoriteSongUsecase>(IsFavoriteSongUsecase());
  sl.registerSingleton<GetUserUsecase>(GetUserUsecase());
  sl.registerSingleton<GetFavoriteSongsUseCase>(GetFavoriteSongsUseCase());
  sl.registerSingleton<CheckIfFavoriteUsecase>(CheckIfFavoriteUsecase());
}
