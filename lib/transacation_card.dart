import 'dart:math';

import 'package:budgettracker/color.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TransactionCard extends StatelessWidget {
  TransactionCard({super.key, this.data});
  final dynamic data;
  final Random random = Random();

  final List<Color> availableColors = [
    Colors.pink.shade100,
    Colors.blue.shade100,
    Colors.green.shade100,
    Colors.orange.shade100,
    Colors.purple.shade100,
    Colors.teal.shade100,
    Colors.red.shade100,
    Colors.yellow.shade100,
    Colors.cyan.shade100,
    Colors.indigo.shade100,
  ];
  final List<Color> availableColors1 = [
    Colors.pink,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.red,
    Colors.yellow,
    Colors.cyan,
    Colors.indigo,
  ];

  Color getRandomColor() {
    return availableColors[random.nextInt(availableColors.length)];
  }

  Color getRandomColor1() {
    return availableColors[random.nextInt(availableColors1.length)];
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: data.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final transaction = data[index];
        DateTime date =
            DateTime.fromMillisecondsSinceEpoch(transaction['timestamp']);
        String formattedDate = DateFormat('dd-MM-yyyy HH:mm').format(date);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Container(
            decoration: BoxDecoration(
              color: AppColor.kwhite,
              // border: Border.all(
              //   // color: const Color.fromARGB(255, 75, 55, 116),
              //   width: .2, // Adjust the border width as needed
              // ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 100),
                  color: Colors.grey.shade300, // Shadow color
                  // offset: Offset(0, 2.0), // Shadow offset
                  blurRadius: 100.0, // Shadow blur radius
                  spreadRadius: 4.0, // Shadow spread radius
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                leading: Container(
                    height: 100,
                    width: 70,
                    decoration: BoxDecoration(
                      color: AppColor.kwhite,

                      borderRadius: BorderRadius.circular(
                          20), // Define your desired border radius
                    ),
                    child: transaction['type'] == 'credit'
                        ? Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                                // shape: BoxShape.circle,
                                borderRadius: BorderRadius.circular(10),
                                color: getRandomColor() //ound color
                                ),
                            child: Center(
                              child: Icon(Icons.arrow_upward_outlined,
                                  color: getRandomColor1()),
                            ),
                          )
                        // const Icon(
                        //     Icons.arrow_upward_outlined,
                        //     // color: Colors.white,
                        //   )
                        : Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                                // shape: BoxShape.circle,
                                borderRadius: BorderRadius.circular(10),
                                color: getRandomColor() //ound color
                                ),
                            child: Center(
                              child: Icon(Icons.arrow_downward_outlined,
                                  color: getRandomColor1()),
                            ),
                          )
                    //  Icon(
                    //     Icons.arrow_downward_outlined,
                    //     // color: Colors.white,
                    //   )

                    ),
                title: Text(
                  transaction['title'],
                  style: TextStyle(color: AppColor.blueColor),
                ),
                subtitle: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Balance Remaining ₹${transaction['remainingAmount']}",
                          style: TextStyle(color: AppColor.grey),
                        ),
                        const Spacer(),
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
                    Text(
                      formattedDate,
                      style: TextStyle(color: AppColor.grey),
                    )
                  ],
                ),
                tileColor: transaction['type'] == 'credit'
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
              ),
            ),
          ),
        );
      },
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

class TransactionCard1 extends StatelessWidget {
  const TransactionCard1({super.key, this.data});
  final dynamic data;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: data.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final transaction = data[index];
        DateTime date =
            DateTime.fromMillisecondsSinceEpoch(transaction['timestamp']);
        String formattedDate = DateFormat('dd-MM-yyyy HH:mm').format(date);

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 35, 19, 68),
              border: Border.all(
                color: const Color.fromARGB(255, 75, 55, 116),
                width: .2, // Adjust the border width as needed
              ),
              boxShadow: const [
                BoxShadow(
                  // offset: Offset(0, 1),
                  color: Color.fromARGB(255, 75, 55, 116), // Shadow color
                  // offset: Offset(0, 2.0), // Shadow offset
                  blurRadius: 0.0, // Shadow blur radius
                  // spreadRadius: 10.0, // Shadow spread radius
                ),
              ],
              // borderRadius: BorderRadius.circular(),
            ),
            child: ListTile(
              leading: Container(
                  height: 100,
                  width: 70,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 67, 53, 94),

                    borderRadius: BorderRadius.circular(
                        20), // Define your desired border radius
                  ),
                  child: transaction['type'] == 'credit'
                      ? const Icon(
                          Icons.arrow_upward_outlined,
                          color: Colors.white,
                        )
                      : const Icon(
                          Icons.arrow_downward_outlined,
                          color: Colors.white,
                        )),
              title: Text(
                transaction['title'],
                style: const TextStyle(
                  color: Colors.white,
                ),
              ),
              subtitle: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "Balance Remaining ₹${transaction['remainingAmount']}",
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                      const Spacer(),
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
                  const SizedBox(
                    height: 8,
                  ),
                  Text(
                    formattedDate,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  )
                ],
              ),
              tileColor: transaction['type'] == 'credit'
                  ? Colors.green.withOpacity(0.1)
                  : Colors.red.withOpacity(0.1),
            ),
          ),
        );
      },
    );
  }
}
