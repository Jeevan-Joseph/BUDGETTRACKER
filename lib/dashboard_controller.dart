// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:get/get.dart';

// class DashBoardController extends GetxController {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   var isLoading = false.obs;
//   final user = FirebaseAuth.instance.currentUser;
//   @override
//   void onInit() {
//     super.onInit();
//     fetchUserdata();
//   }

//   var userData = {}.obs;

//   fetchUserdata() async {
//     isLoading(true);
//     await FirebaseFirestore.instance
//         .collection('users')
//         .doc(user!.uid)
//         .get()
//         .then((DocumentSnapshot documentSnapshot) {
//       if (documentSnapshot.exists) {
//         userData.value = documentSnapshot.data() as Map<dynamic, dynamic>;
//       }
//     });
//     isLoading(false);
//   }
// }
