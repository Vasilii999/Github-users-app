import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:github_users_list_app/presentation/pages/user_list_page/bloc/user_bloc_event.dart';
import 'package:github_users_list_app/presentation/pages/user_list_page/bloc/user_bloc_state.dart';
import 'package:github_users_list_app/services/git_hub_api.dart';

class UserBloc extends Bloc<UserBlocEvent, UserBlocState> {
  UserBloc(this.gitHubApi) : super(UserBlocInitial()) {
    on<UserBlocLoad>(_load);
    on<UserBlocLoadNextPage>(_loadNextPage);
  }

  final GitHubApi gitHubApi;
  int lastUserId = 0;
  bool isFetching = false;

  Future<void> _load(UserBlocLoad event, Emitter<UserBlocState> emit) async {
    try {
      emit(UserBlocLoading());
      final users = await gitHubApi.getUsersList(since: 0);
      lastUserId = users.isNotEmpty ? users.last.id : 0;
      emit(UserBlocLoaded(usersList: users, hasReachedMax: users.isEmpty));
    } catch (e) {
      emit(
        UserBlocError(
          exception: 'Ошибка загрузки пользователей. Проверьте интернет',
        ),
      );
    }
  }

  Future<void> _loadNextPage(
    UserBlocLoadNextPage event,
    Emitter<UserBlocState> emit,
  ) async {
    final currentState = state;
    if (currentState is UserBlocLoaded &&
        !currentState.hasReachedMax &&
        !isFetching) {
      isFetching = true;

      emit(UserBlocLoadedNextPageLoading(
          usersList: currentState.usersList,
          hasReachedMax: currentState.hasReachedMax
      ));

      try {
        final newUsers = await gitHubApi.getUsersList(since: lastUserId);
        lastUserId = newUsers.isNotEmpty ? newUsers.last.id : lastUserId;
        emit(UserBlocLoaded(usersList: currentState.usersList + newUsers, hasReachedMax: newUsers.isEmpty));
      } catch (e) {
        emit(UserBlocLoadedNextPageError(
          usersList: currentState.usersList,
            hasReachedMax: currentState.hasReachedMax,
            exception: 'Ошибка загрузки пользователей'));
      } finally {
        isFetching = false;
      }
    }
  }
}
