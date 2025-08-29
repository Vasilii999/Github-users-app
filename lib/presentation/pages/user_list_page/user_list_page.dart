import 'dart:async';
import 'package:flutter/material.dart';
import 'package:github_users_list_app/core/core.dart';
import 'exports.dart';
import 'package:github_users_list_app/services/git_hub_api.dart';

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  late final UserBloc _userBloc;
  final ScrollController _scrollController = ScrollController();
  late final StreamSubscription<List<ConnectivityResult>>
  _connectivitySubscription;

  @override
  void initState() {
    super.initState();
    _userBloc = UserBloc(GitHubApi());
    _userBloc.add(UserBlocLoad());

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        _userBloc.add(UserBlocLoadNextPage());
      }
    });

    //уведолмение
    // _connectivitySubscription = Connectivity().onConnectivityChanged.listen((list,) {
    //   final status = list.isEmpty ? ConnectivityResult.none : list.first;
    //   print(status);
    //   if (status == ConnectivityResult.none) {
    //     if (!mounted) return;
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       SnackBar(
    //         content: Text(
    //           'Ошибка загрузки пользователей',
    //           style: TextStyle(color: Colors.black),
    //         ),
    //         backgroundColor: Colors.red,
    //       ),
    //     );
    //   }
    // });

  }

  @override
  void dispose() {
    _userBloc.close();
    _scrollController.dispose();
    _connectivitySubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('users_list'.tr()),),
      //настройки со сменой языка
      drawer: Drawer(
        backgroundColor: Colors.green,
        child: ListView(
          children: [
            SizedBox(
              height: 128,
              width: 128,
              child: Image.asset(
                'assets/images/git_hub_image.png',
                fit: BoxFit.contain,
              ),
            ),
            ListTile(
              leading: Icon(Icons.language, color: Colors.white),
              title: Text(
                'settings'.tr(),
                style: TextStyle(color: Colors.white),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        context.setLocale(const Locale('ru'));
                      },
                      child: Text('russian'.tr()),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        context.setLocale(const Locale('en'));
                      },
                      child: Text('english'.tr()),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      body: BlocBuilder<UserBloc, UserBlocState>(
        bloc: _userBloc,
        builder: (context, state) {
          //если сразу нет интернета
          if (state is UserBlocInitial || state is UserBlocLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is UserBlocError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('loading_error'.tr()),
                  ElevatedButton(
                    onPressed: () {
                      _userBloc.add(UserBlocLoad());
                    },
                    child: Text('retry'.tr()),
                  ),
                ],
              ),
            );
          }
          final usersList = (state as dynamic).usersList;
          final hasReachedMax = (state as dynamic).hasReachedMax;
          return ListView.separated(
            controller: _scrollController,
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom + 40),
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemCount: hasReachedMax ? usersList.length : usersList.length + 1,
            itemBuilder: (context, index) {
              if (index < usersList.length) return UserCard(user: usersList[index]);
              if (state is UserBlocLoadedNextPageError) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('check_connection'.tr()),
                    ElevatedButton(
                      onPressed: () {
                        _userBloc.add(UserBlocLoadNextPage());
                      },
                      child: Text('retry'.tr()),
                    ),
                  ],
                );
              } else {
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
            },
          );
        }
      ),
    );
  }
}
