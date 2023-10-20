import 'package:budgettracker/drop_down.dart';
import 'package:budgettracker/month_timline.dart';
import 'package:budgettracker/transaction/transaction_list.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TransactionScreen extends StatefulWidget {
  TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  var category = "All";
  var monthYear = "";
  @override
  void initState() {
    super.initState();

    // Fetch the current month and year.

    DateTime now = DateTime.now();

    // Create a list of months spanning the last two years, including the current month.
    setState(() {
      monthYear = DateFormat('MMM y').format(now);
      print(monthYear);
    });
    // Scroll to the selected month.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // backgroundColor: Color.fromARGB(255, 35, 19, 68),
        appBar: AppBar(
          title: const Text("Rechent "),
          actions: [
            SizedBox(
              width: 170,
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
          ],
        ),
        body: Column(
          children: [
            // Row(
            //   children: [
            //     // const Text("Rechent "),
            //     SizedBox(
            //       width: 150,
            //       child: CategoryDropdown(
            //         cattype: category,
            //         onChanged: (String? value) {
            //           if (value != null) {
            //             setState(() {
            //               category = value;
            //             });
            //           }
            //         },
            //       ),
            //     ),
            //   ],
            // ),
            TimelineWithListView(
              onChanged: (String? value) {
                if (value != null) {
                  setState(() {
                    monthYear = value;
                  });
                }
              },
            ),
            Expanded(
                child: DefaultTabController(
              length: 2, // Number of tabs (Credit and Debit)
              child: Column(
                children: [
                  const TabBar(
                    tabs: [
                      Tab(text: 'Credit'),
                      Tab(text: 'Debit'),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        // Content for the "Credit" tab
                        TransactionList(
                          category: category,
                          type: 'credit',
                          monthYear: monthYear,
                        ),
                        // Content for the "Debit" tab
                        TransactionList(
                          category: category,
                          type: 'debit',
                          monthYear: monthYear,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ))

            // tab bar
          ],
        ));
  }
}
