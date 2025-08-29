import 'package:flutter/material.dart';
import 'package:github_users_list_app/models/user.dart';
import 'package:github_users_list_app/presentation/pages/user_detail_page/user_detail_page.dart';
import 'package:github_users_list_app/core/core.dart';

class UserCard extends StatelessWidget {
  final User user;

  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipOval(
        child: CachedNetworkImage(
          imageUrl: user.avatarUrl,
          width: 48,
          height: 48,
          fit: BoxFit.cover,
          placeholder: (context, url) =>
              Container(color: Colors.grey[300]),
          errorWidget: (context, url, error) =>
              Container(color: Colors.grey[300]),
        ),
      ),
      title: Text(user.login),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UserDetailPage(user: user),
          ),
        );
      },
    );
    }
  }


