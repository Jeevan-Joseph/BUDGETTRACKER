import 'package:budgettracker/auth1/login.dart';
import 'package:budgettracker/dashboard.dart';
import 'package:budgettracker/dashboard_new.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'loginscreen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return LoginView();
        }

        // Render your application if authenticated
        return Dashboard();
      },
    );
  }
}
