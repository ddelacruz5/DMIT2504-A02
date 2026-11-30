// IMPORTS: app_state.dart, material
import 'app_state.dart';

import 'package:flutter/material.dart';

// CLASS HomePage, a StatelessWidget
class HomePage extends StatelessWidget {
  const HomePage({required this.authAppState, super.key});

  final ApplicationState authAppState;
  //     BUILD: Scaffold with an AppBar, and a ListView body
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Firebase Auth Demo')),
      body: ListView(
        children: <Widget>[
          const SizedBox(height: 16.0),
          //         ListenableBuilder watches the app state:
          //             IF logged in then "Profile" button, ELSE "Sign In" button
          ListenableBuilder(
            listenable: authAppState,
            builder: (context, child) {
              return authAppState.loggedIn
                  ? ElevatedButton(
                      onPressed: () =>
                          Navigator.of(context).pushNamed('/profile'),
                      child: const Text('Profile'),
                    )
                  : ElevatedButton(
                      onPressed: () =>
                          Navigator.of(context).pushNamed('/sign-in'),
                      child: const Text('Sign In'),
                    );
            },
          ),
        ],
      ),
    );
  }
}
