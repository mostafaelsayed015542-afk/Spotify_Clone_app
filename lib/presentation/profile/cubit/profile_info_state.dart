part of 'profile_info_cubit.dart';

@immutable
sealed class ProfileInfoState {}

final class ProfileInfoInitial extends ProfileInfoState {}

final class ProfileInfoLoading extends ProfileInfoState {}

final class ProfileInfoFailure extends ProfileInfoState {
  final String error;
  ProfileInfoFailure({required this.error});
}

final class ProfileInfoSuccess extends ProfileInfoState {
  final GetUserEntity getUserEntity;
  ProfileInfoSuccess({required this.getUserEntity});
}
