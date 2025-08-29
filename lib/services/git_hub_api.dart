import 'package:dio/dio.dart';
import 'package:github_users_list_app/models/user.dart';

class GitHubApi {
  final dio = Dio();

  Future<List<User>> getUsersList({int since = 0}) async {
      final res = await dio.get(
        'https://api.github.com/users',
        queryParameters: {'since': since},
      );
        final data = res.data as List<dynamic>;

        final userList = data.map((json) => User.fromJson(json as Map<String, dynamic>)).toList();
        return userList;
  }

}