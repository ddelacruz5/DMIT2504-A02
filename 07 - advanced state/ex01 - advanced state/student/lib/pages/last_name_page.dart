import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/user.dart';

class LastNamePage extends StatelessWidget {
  const LastNamePage({required this.user, super.key});

  final User user;

  @override
  Widget build(BuildContext context) {
    return Consumer<User>(
      builder: (Context, user, child) => Scaffold(
        appBar: AppBar(title: Text('Last Name Page')),
        body: Center(
          child: Column(
            children: <Widget>[
              SizedBox(height: 24.0),
              ListenableBuilder(
                listenable: user,
                builder: (BuildContext context, Widget? child) =>
                    Text('User name: ${user.firstName} ${user.lastName}'),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          // Update our user last name here
          onPressed: () => user.firstName = 'Test',
          child: const Icon(Icons.update),
        ),
      ),
    );
  }
}
