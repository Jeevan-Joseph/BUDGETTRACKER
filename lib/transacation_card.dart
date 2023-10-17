import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TransactionCard extends StatelessWidget {
  const TransactionCard({super.key, this.data});
  final dynamic data;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: data.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final transaction = data[index];
        DateTime date =
            DateTime.fromMillisecondsSinceEpoch(transaction['timestamp']);
        String formattedDate = DateFormat('dd-MM-yyyy HH:mm').format(date);

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListTile(
            title: Text(transaction['title']),
            subtitle: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                        "Balance Remaining ₹${transaction['remainingAmount']}"),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      '${transaction['type'] == 'credit' ? '+' : '-'} ₹${transaction['amount']}',
                      style: TextStyle(
                        color: transaction['type'] == 'credit'
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 8,
                ),
                Text("${formattedDate}")
              ],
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
  }
}
