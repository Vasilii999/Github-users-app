import 'package:github_users_list_app/models/user.dart';

abstract class UserBlocState {
  const UserBlocState();
}

class UserBlocInitial extends UserBlocState {}

class UserBlocLoading extends UserBlocState {}

class UserBlocLoaded extends UserBlocState {
  final List<User> usersList;
  final bool hasReachedMax;
  final bool showPaginationError;

  const UserBlocLoaded({
    required this.usersList,
    this.hasReachedMax = false,
    this.showPaginationError = false,
  });

  }

class UserBlocError extends UserBlocState {
  final String exception;

  const UserBlocError({required this.exception});
}

class UserBlocLoadedNextPageLoading extends UserBlocLoaded {
  const UserBlocLoadedNextPageLoading({
    required super.usersList,
    required super.hasReachedMax,
  });
}

class UserBlocLoadedNextPageError extends UserBlocLoaded  {

  final String exception;
  const UserBlocLoadedNextPageError({
    required super.usersList,
    required super.hasReachedMax,
    required this.exception,
  });
}