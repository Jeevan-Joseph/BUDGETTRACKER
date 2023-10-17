import 'package:budgettracker/queued_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'transacetion_controller.dart';

class AddQueued extends StatelessWidget {
  final QueuedController controller = Get.put(QueuedController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Transaction'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              onChanged: (value) {
                controller.title(value);
              },
              decoration: InputDecoration(
                labelText: 'Title',
              ),
            ),
            TextFormField(
              keyboardType: TextInputType.number,
              onChanged: (value) {
                controller.amount(int.parse(value));
              },
              decoration: InputDecoration(
                labelText: 'Amount',
              ),
            ),
            DropdownButtonFormField(
              value: 'credit',
              items: [
                DropdownMenuItem(value: 'credit', child: Text('Credit')),
                DropdownMenuItem(value: 'debit', child: Text('Debit')),
              ],
              onChanged: (value) {
                controller.type(value);
              },
              decoration: InputDecoration(
                labelText: 'Type',
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                controller.updateExpans();
                Get.back();
              },
              child: Text('Add Transaction'),
            ),
          ],
        ),
      ),
    );
  }
}
