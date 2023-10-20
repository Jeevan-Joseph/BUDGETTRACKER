import 'package:budgettracker/add_transection.dart';
import 'package:budgettracker/my_drawer.dart';
import 'package:budgettracker/transacation_card.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import 'credit_screen.dart';
import 'dashboard_controller.dart';
import 'debit_screen.dart';

class DashboardPage extends StatelessWidget {
  final DashBoardController controller = Get.put(DashBoardController());
  @override
  Widget build(BuildContext context) {
    controller.fetchUserdata();

    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        title: Text('Budget Tracker '),
      ),
      body: Obx(() {
        return controller.isLoading.value
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      color: Colors.lightBlue[100],
                      height: 100,
                      child: Center(
                        child: Text(
                          'Balance ₹${controller.userData['remainingAmount']}',
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(CreditScreen());
                      },
                      child: Container(
                        color: Colors.lightBlue[200],
                        height: 100,
                        child: Center(
                          child: Text(
                            'Total deposited ₹${controller.userData['totalCredit']}',
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(DebitScreen());
                      },
                      child: Container(
                        color: Colors.lightBlue[300],
                        height: 100,
                        child: Center(
                          child: Text(
                            "Total depited ₹${controller.userData['totalDebit']}",
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      color: Colors.lightBlue[400],
                      height: 100,
                      child: Center(
                        child: Text(
                          'Queued amount ₹${controller.userData['queued']}',
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Latest Transactions',
                      style: TextStyle(fontSize: 24),
                    ),
                    TransactionList(),
                  ],
                ),
              );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(AddTransactionPage()),
        child: Icon(Icons.add),
      ),
    );
  }

  Future<void> _dialogBuilder(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
            title: const Text('Add Category'),
            content: Container(height: 250, child: AddTransactionPage()));
      },
    );
  }
}

class TransactionList extends StatelessWidget {
  final user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc("${user!.uid}")
          .collection('transactions')
          .orderBy('timestamp', descending: true)
          .limit(10)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(child: CircularProgressIndicator());
        }

        return TransactionCard(
          data: snapshot.data!.docs,
        );
      },
    );
  }
}
