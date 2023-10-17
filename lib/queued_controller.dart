import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class QueuedController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var title = "".obs;
  var amount = 0.obs;
  var type = "credit".obs;

  disposer() {
    title = "".obs;
    amount = 0.obs;
    type = "credit".obs;
  }

  updateExpans() {
    if (title.isNotEmpty || title.value != "" || amount.value != 0) {
      addTransaction();
    } else {
      Get.snackbar("Error", "Please enter all filed");
    }
  }

  var uuid = Uuid();

  Future<void> addTransaction() async {
    final user = FirebaseAuth.instance.currentUser;
    int timestamp = DateTime.now().millisecondsSinceEpoch;
    DateTime date = DateTime.now();
    var transectionId = uuid.v4();

    String monthYear = DateFormat('MMMM yyyy').format(date);
    // Fetch the user document
    final userDoc = await _firestore.collection('users').doc(user!.uid).get();

    // Get the current values of remainingAmount, totalCredit, and totalDebit
    int queued = userDoc['queued'];

    // Update the values based on the type and amount of the new transaction
    if (type.value == 'credit') {
      queued += amount.value;
    } else {
      queued -= amount.value;
    }

    // Update the user document
    await _firestore
        .collection('users')
        .doc(user.uid)
        .update({'queued': queued, 'updatedAt': timestamp});

    // Add the new transaction to the transactions collection
    var bodyData = {
      "id": transectionId,
      "title": title.value,
      "amount": amount.value,
      "type": type.value,
      "timestamp": timestamp,
      "queued": queued,
      "monthYear": monthYear,
    };

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('queued')
        .doc(transectionId)
        .set(bodyData);
    Get.snackbar("Updated", "");

    disposer();
  }

  Future<void> deleteTransaction(String transactionId) async {
    final user = FirebaseAuth.instance.currentUser;
    int timestamp = DateTime.now().millisecondsSinceEpoch;

    // Fetch the user document
    final userDoc = await _firestore.collection('users').doc(user!.uid).get();

    // Get the current values of remainingAmount, totalCredit, and totalDebit
    int queued = userDoc['queued'];

    // Fetch the transaction document
    final transactionDoc = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('queued')
        .doc(transactionId)
        .get();

    // Update the user document to reverse the effects of the transaction
    if (transactionDoc['type'] == 'credit') {
      queued -= transactionDoc['queued'] as int;
    } else {
      queued += transactionDoc['queued'] as int;
    }

    // Update the user document
    await _firestore
        .collection('users')
        .doc(user.uid)
        .update({'queued': queued, 'updatedAt': timestamp});

    // Delete the transaction document
    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('queued')
        .doc(transactionId)
        .delete();
  }

  @override
  void onInit() {
    super.onInit();
  }
}
