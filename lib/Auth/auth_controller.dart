import 'package:budgettracker/dashboard.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import 'loginscreen.dart';

class AuthController extends GetxController {
  var userName = "".obs;
  var email = "".obs;
  var password = "".obs;
  var isLoader = false.obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  crateAccount() async {
    isLoader(true);
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email.value, password: password.value);

      storDataFire();
    } catch (e) {
      Get.snackbar("Error", "Getting Some $e");
      print("error $e");
      isLoader(false);
    }
  }

  storDataFire() async {
    var user = FirebaseAuth.instance.currentUser;
    var bodyData = {
      "id": user!.uid,
      "email": user.email,
      'remainingAmount': 0,
      'totalCredit': 0,
      'totalDebit': 0,
      'queued': 0,
    };
    try {
      await _firestore.collection('users').doc(user.uid).set(bodyData);
      Get.to(DashboardPage());

      Get.snackbar("Success", "Your account has been created");
      isLoader(false);
    } catch (e) {
      Get.snackbar("Error", "Getting Some $e");
      print("error $e");
      isLoader(false);
    }
  }

  loginAccount() async {
    isLoader(true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email.value, password: password.value);
      Get.snackbar("Success", "Login");
      isLoader(false);
      Get.to(DashboardPage());
    } catch (e) {
      Get.snackbar("Error", "Getting Some $e");
      print("error $e");
      isLoader(false);
    }
  }

  logOut() async {
    isLoader(true);
    try {
      await FirebaseAuth.instance.signOut();
      Get.to(LoginScreen());
    } catch (e) {
      Get.snackbar("Error", "Getting Some $e");
      print("error $e");
      isLoader(false);
    }
  }
}
