import 'package:budgettracker/drop_down.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

import '../transacetion_controller.dart';

class AddTransactionPage extends StatefulWidget {
  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var uuid = const Uuid();

  var type = "";

  var category = "Other";

  var amountEditController = TextEditingController();

  var titleEditController = TextEditingController();
  var isLoader = false;

  Future<void> addTransaction() async {
    setState(() {
      isLoader = true;
    });
    final user = FirebaseAuth.instance.currentUser;
    int timestamp = DateTime.now().millisecondsSinceEpoch;
    var amount = int.parse(amountEditController.text);
    DateTime date = DateTime.now();
    var transectionId = uuid.v4();
    String monthYear = DateFormat('MMM y').format(date);
    // Fetch the user document
    final userDoc = await _firestore.collection('users').doc(user!.uid).get();

    // Get the current values of remainingAmount, totalCredit, and totalDebit
    int remainingAmount = userDoc['remainingAmount'];
    int totalCredit = userDoc['totalCredit'];
    int totalDebit = userDoc['totalDebit'];

    // Update the values based on the type and amount of the new transaction
    if (type == 'credit') {
      remainingAmount += amount;
      totalCredit += amount;
    } else {
      remainingAmount -= amount;
      totalDebit += amount;
    }

    // Update the user document
    await _firestore.collection('users').doc(user.uid).update({
      'remainingAmount': remainingAmount,
      'totalCredit': totalCredit,
      'totalDebit': totalDebit,
      'updatedAt': timestamp
    });

    // Add the new transaction to the transactions collection
    var bodyData = {
      "id": transectionId,
      "title": titleEditController.text,
      "amount": amount,
      "type": type,
      "timestamp": timestamp,
      "remainingAmount": remainingAmount,
      "totalCredit": totalCredit,
      "totalDebit": totalDebit,
      "monthYear": monthYear,
      "category": category,
    };

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('transactions')
        .doc(transectionId)
        .set(bodyData);

    Navigator.pop(context);
    setState(() {
      isLoader = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: titleEditController,
              decoration: const InputDecoration(
                labelText: 'Title',
              ),
            ),
            TextFormField(
              keyboardType: TextInputType.number,
              controller: amountEditController,
              decoration: const InputDecoration(
                labelText: 'Amount',
              ),
            ),
            SizedBox(
              width: 150,
              child: CategoryDropdown(
                cattype: category,
                onChanged: (String? value) {
                  if (value != null) {
                    setState(() {
                      category = value;
                    });
                  }
                },
              ),
            ),
            DropdownButtonFormField(
              value: 'credit',
              items: const [
                DropdownMenuItem(value: 'credit', child: Text('Credit')),
                DropdownMenuItem(value: 'debit', child: Text('Debit')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    type = value;
                  });
                }
              },
              decoration: const InputDecoration(
                labelText: 'Type',
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (isLoader == false) {
                  addTransaction();
                }
              },
              child: isLoader
                  ? const CircularProgressIndicator()
                  : const Text('Add Transaction'),
            ),
          ],
        ),
      ),
    );
  }
}
