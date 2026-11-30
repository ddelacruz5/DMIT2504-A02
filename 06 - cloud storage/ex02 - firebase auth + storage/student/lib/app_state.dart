import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';

// CLASS ApplicationState, extends ChangeNotifier
//     CONSTRUCTOR: call init()
class ApplicationState extends ChangeNotifier {
  ApplicationState() {
    init();
  }
  //     PRIVATE bool _loggedIn, starts false
  //     GETTER loggedIn returns _loggedIn
  bool _loggedIn = false;
  bool get loggedIn => _loggedIn;
  //     FUNCTION init: async
  Future<void> init() async {
    //         WAIT for Firebase to initialize
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    //         TELL Firebase UI: email sign-in only
    FirebaseUIAuth.configureProviders([EmailAuthProvider()]);
    //         LISTEN to user changes:
    //             IF user isn't null > _loggedIn = true, ELSE false
    //             notifyListeners()
    FirebaseAuth.instance.userChanges().listen((user) {
      if (user != null) {
        _loggedIn = true;
      } else {
        _loggedIn = false;
      }
      notifyListeners();
    });
  }
}
