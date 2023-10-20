import 'package:budgettracker/transacation_card.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class TransactionList extends StatelessWidget {
  final String category;
  final String type;
  final String monthYear;

  TransactionList({
    Key? key,
    required this.category,
    required this.type,
    required this.monthYear,
  });
  var userId = FirebaseAuth.instance.currentUser!.uid;

  @override
  Widget build(BuildContext context) {
    Query query = FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('transactions')
        .where('monthYear', isEqualTo: monthYear)
        .where('type', isEqualTo: type);

    if (category != "All") {
      query = query.where('category', isEqualTo: category);
    }

    return SingleChildScrollView(
      child: FutureBuilder<QuerySnapshot>(
        future: query.orderBy('timestamp', descending: true).limit(150).get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          return TransactionCard(data: snapshot.data!.docs);
        },
      ),
    );
  }
}
