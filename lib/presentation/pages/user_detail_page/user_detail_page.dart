import 'package:github_users_list_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:github_users_list_app/models/user.dart';

class UserDetailPage extends StatefulWidget {
  final User user;
  const UserDetailPage({super.key, required this.user});

  @override
  State<UserDetailPage> createState() => _UserDetailPageState();
}

class _UserDetailPageState extends State<UserDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.user.id}'),),
      body: Center(
        child: Column(
          children: [
            Text('${'name'.tr()}: ${widget.user.login}',style: TextStyle(fontSize: 24),),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: SizedBox(
                height: 250,
                width: 250,
                child: CachedNetworkImage(
                  imageUrl: widget.user.avatarUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(color: Colors.grey[300]),
                  errorWidget: (context, url, error) => Container(color: Colors.grey[300]),
                ),
              ),
            ),
            Text('${'type'.tr()}: ${widget.user.type}'),
            Text('${'link'.tr()}: ${widget.user.htmlUrl}'),
            Text('${'node_id'.tr()}: ${widget.user.nodeId}'),
          ],
        ),
      ),
    );
  }
}
