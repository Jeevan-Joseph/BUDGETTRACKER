import 'package:budgettracker/add_transection.dart';
import 'package:budgettracker/my_drawer.dart';
import 'package:budgettracker/transacation_card.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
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

  @override
  Widget build(BuildContext context) {
    var userId = FirebaseAuth.instance.currentUser!.uid;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _dialogBuilder(context);
        },
        child: Icon(Icons.add),
      ),
      drawer: MyDrawer(),
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeroCard(
              userId: userId,
            ),
            TransactionList(
              userId: userId,
            )
          ],
        ),
      ),
    );
  }
}

class HeroCard extends StatelessWidget {
  HeroCard({
    Key? key,
    required this.userId,
  });

  final String userId;
  CollectionReference users = FirebaseFirestore.instance.collection('users');

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: users.doc(userId).snapshots(),
      builder:
          (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
        if (snapshot.hasError) {
          return Text("Something went wrong");
        }

        if (!snapshot.hasData || !snapshot.data!.exists) {
          return Text("Document does not exist");
        }

        if (snapshot.connectionState == ConnectionState.active) {
          var data = snapshot.data!.data() as Map<String, dynamic>;
          return CardArea(
            data: data,
          );
        }

        return Text("Loading");
      },
    );
  }
}

class CardArea extends StatelessWidget {
  const CardArea({
    super.key,
    required this.data,
  });

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("RemainingAmount ₹ ${data['totalCredit']}"),
        Row(
          children: [
            Container(
              height: 150,
              width: 150,
              color: Colors.pink.shade100,
              child: Column(
                children: [
                  Text("credit"),
                  Text(
                    "₹ ${data['totalCredit']}",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
            SizedBox(
              width: 150,
            ),
            Container(
              height: 150,
              width: 150,
              color: Colors.pink.shade100,
              child: Column(
                children: [
                  Text("Debit"),
                  Text(
                    "₹ ${data['totalDebit']}",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
          ],
        )
      ],
    );
  }
}

class TransactionList extends StatelessWidget {
  final String userId;

  TransactionList({Key? key, required this.userId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('transactions')
          .orderBy('timestamp', descending: true)
          .limit(10)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(child: Text('No transactions found.'));
        } else {
          return TransactionCard(
            data: snapshot.data!.docs,
          );
        }
      },
    );
  }
}
