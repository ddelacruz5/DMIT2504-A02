import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/user.dart';

class FirstNamePage extends StatelessWidget {
  const FirstNamePage({required this.user, super.key});

  final User user;

  @override
  Widget build(BuildContext context) {
    return Consumer<User>(
      builder: (context, user, child) => Scaffold(
        appBar: AppBar(title: Text('First Name Page')),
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
          // Update our user firs name here
          onPressed: () {
            //noop;
          },
          child: const Icon(Icons.update),
        ),
      ),
    );
  }
}
