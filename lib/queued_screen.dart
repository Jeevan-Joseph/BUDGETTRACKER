import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';

class QueuedScreen extends StatelessWidget {
  QueuedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(child: TransactionList()),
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
          .collection('queued')
          .orderBy('timestamp', descending: true)
          .limit(100)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: snapshot.data!.docs.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final transaction = snapshot.data!.docs[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                title: Text(transaction['title']),
                subtitle: Text(
                  '${transaction['type'] == 'credit' ? '+' : '-'} ₹${transaction['amount']}',
                  style: TextStyle(
                    color: transaction['type'] == 'credit'
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
                tileColor: transaction['type'] == 'credit'
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () {
                    // Delete the transaction.
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}
