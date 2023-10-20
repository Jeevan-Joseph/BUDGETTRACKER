import 'package:budgettracker/dashboard.dart';
import 'package:budgettracker/dashboard_new.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'auth1/login.dart';

// import '../prensentation/widgets/body_view.dart';

class AuthService {
  FirebaseAuth auth = FirebaseAuth.instance;
  CollectionReference users = FirebaseFirestore.instance.collection('users');

  Future<void> addUser(hhdata) async {
    var userId = FirebaseAuth.instance.currentUser!.uid;
    await users
        .doc(userId)
        .set(hhdata)
        .then((value) => print("User Added"))
        .catchError((error) => print("Failed to add user: $error"));
  }

  Future<void> createUser(data, context) async {
    try {
      await auth.createUserWithEmailAndPassword(
        email: data['email'],
        password: data['password'],
      );
      addUser(data);
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: ((context) => Dashboard())));
    } catch (e) {
      showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Sign Up Failed"),
              content: Text(e.toString()),
            );
          });
    }
  }

  Future<void> loginUser(data, context) async {
    try {
      final credential = await auth.signInWithEmailAndPassword(
        email: data['email'],
        password: data['password'],
      );
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: ((context) => Dashboard())));
    } catch (e) {
      showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Login Failed"),
              content: Text(e.toString()),
            );
          });
    }
  }

  static logOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      Get.to(LoginView());
    } catch (e) {
      Get.snackbar("Error", "Getting Some $e");
      print("error $e");
    }
  }
}
