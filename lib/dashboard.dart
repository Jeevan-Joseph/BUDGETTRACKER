// import 'package:budgettracker/add_transection.dart';
// import 'package:budgettracker/my_drawer.dart';
// import 'package:budgettracker/transacation_card.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:intl/intl.dart';

// import 'credit_screen.dart';
// import 'dashboard_controller.dart';
// import 'debit_screen.dart';

// class DashboardPage extends StatelessWidget {
//   final DashBoardController controller = Get.put(DashBoardController());
//   @override
//   Widget build(BuildContext context) {
//     controller.fetchUserdata();

//     return Scaffold(
//       drawer: MyDrawer(),
//       appBar: AppBar(
//         title: Text('Budget Tracker '),
//       ),
//       body: Obx(() {
//         return controller.isLoading.value
//             ? Center(child: CircularProgressIndicator())
//             : SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     Container(
//                       color: Colors.lightBlue[100],
//                       height: 100,
//                       child: Center(
//                         child: Text(
//                           'Balance ₹${controller.userData['remainingAmount']}',
//                           style: TextStyle(fontSize: 20),
//                         ),
//                       ),
//                     ),
//                     InkWell(
//                       onTap: () {
//                         Get.to(CreditScreen());
//                       },
//                       child: Container(
//                         color: Colors.lightBlue[200],
//                         height: 100,
//                         child: Center(
//                           child: Text(
//                             'Total deposited ₹${controller.userData['totalCredit']}',
//                             style: TextStyle(fontSize: 20),
//                           ),
//                         ),
//                       ),
//                     ),
//                     InkWell(
//                       onTap: () {
//                         Get.to(DebitScreen());
//                       },
//                       child: Container(
//                         color: Colors.lightBlue[300],
//                         height: 100,
//                         child: Center(
//                           child: Text(
//                             "Total depited ₹${controller.userData['totalDebit']}",
//                             style: TextStyle(fontSize: 20),
//                           ),
//                         ),
//                       ),
//                     ),
//                     Container(
//                       color: Colors.lightBlue[400],
//                       height: 100,
//                       child: Center(
//                         child: Text(
//                           'Queued amount ₹${controller.userData['queued']}',
//                           style: TextStyle(fontSize: 20),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 20),
//                     Text(
//                       'Latest Transactions',
//                       style: TextStyle(fontSize: 24),
//                     ),
//                     TransactionList(),
//                   ],
//                 ),
//               );
//       }),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => Get.to(AddTransactionPage()),
//         child: Icon(Icons.add),
//       ),
//     );
//   }

//   Future<void> _dialogBuilder(BuildContext context) {
//     return showDialog<void>(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//             title: const Text('Add Category'),
//             content: Container(height: 250, child: AddTransactionPage()));
//       },
//     );
//   }
// }

// class TransactionList extends StatelessWidget {
//   final user = FirebaseAuth.instance.currentUser;

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<QuerySnapshot>(
//       stream: FirebaseFirestore.instance
//           .collection('users')
//           .doc("${user!.uid}")
//           .collection('transactions')
//           .orderBy('timestamp', descending: true)
//           .limit(10)
//           .snapshots(),
//       builder: (context, snapshot) {
//         if (!snapshot.hasData) {
//           return Center(child: CircularProgressIndicator());
//         }

//         return TransactionCard(
//           data: snapshot.data!.docs,
//         );
//       },
//     );
//   }
// }
import 'package:budgettracker/color.dart';
import 'package:budgettracker/transaction/add_transection.dart';
// import 'package:budgettracker/month_timline.dart';
import 'package:budgettracker/my_drawer.dart';
import 'package:budgettracker/transacation_card.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
            content: FractionallySizedBox(
                heightFactor: .525, child: AddTransactionPage()));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var userId = FirebaseAuth.instance.currentUser!.uid;
    return Scaffold(
      // backgroundColor: const Color.fromARGB(255, 35, 19, 68),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _dialogBuilder(context);
        },
        child: const Icon(Icons.add),
      ),
      drawer: MyDrawer(),
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: CircleAvatar(
              radius: 15,
              child: Center(
                child: IconButton(
                  icon: const Icon(
                    Icons.person,
                    size: 13,
                  ),
                  onPressed: () {
                    // Add your action here
                  },
                ),
              ),
            ),
          ),
        ],
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text(
          "Budget Traker",
          style: TextStyle(
            color: Color.fromARGB(255, 31, 26, 52),
          ),
        ),
        backgroundColor: AppColor.kwhite,
        iconTheme: const IconThemeData(
          color: Color.fromARGB(255, 31, 26, 52),
        ),
        elevation: 0,

        // backgroundColor: const Color.fromARGB(255, 35, 19, 68),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            // SizedBox(
            //     child: TimelineWithListView(
            //   onChanged: (String? value) {},
            // )),
            HeroCard(
              userId: userId,
            ),
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Text(
                    "Recent Transactions",
                    style: TextStyle(
                        color: AppColor.blueColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  const Text(
                    "View All",
                    style: TextStyle(
                      color: Color.fromARGB(255, 31, 26, 52),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 10,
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
          return const Text("Something went wrong");
        }

        if (!snapshot.hasData || !snapshot.data!.exists) {
          return const Text("Document does not exist");
        }

        if (snapshot.connectionState == ConnectionState.active) {
          var data = snapshot.data!.data() as Map<String, dynamic>;
          return CardArea(
            data: data,
          );
        }

        return const Text("Loading");
      },
    );
  }
}

// class CardArea extends StatelessWidget {
//   const CardArea({
//     super.key,
//     required this.data,
//   });

//   final Map<String, dynamic> data;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text("RemainingAmount ₹ ${data['totalCredit']}"),
//         Row(
//           children: [
//             Container(
//               height: 160,
//               width: 160,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Colors.pink.shade200,
//                     Colors.pink,
//                     Colors.pink,
//                     Colors.pink,
//                   ], // Define your gradient colors
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//                 borderRadius: BorderRadius.circular(
//                     20), // Define your desired border radius
//               ),
//               child: Column(
//                 children: [
//                   Text("credit"),
//                   Text(
//                     "₹ ${data['totalCredit']}",
//                     style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//                   )
//                 ],
//               ),
//             ),
//             SizedBox(
//               width: 150,
//             ),
//             Container(
//               height: 150,
//               width: 150,
//               color: Colors.pink.shade100,
//               child: Column(
//                 children: [
//                   Text("Debit"),
//                   Text(
//                     "₹ ${data['totalDebit']}",
//                     style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//                   )
//                 ],
//               ),
//             ),
//           ],
//         )
//       ],
//     );
//   }
// }

class CardArea extends StatelessWidget {
  const CardArea({
    super.key,
    required this.data,
  });

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            height: 10,
          ),
          Text(
            "₹${data['totalCredit']}",
            style: TextStyle(color: AppColor.blueColor, fontSize: 30),
          ),
          const SizedBox(
            height: 3,
          ),
          Text(
            "Remaining Amount",
            style: TextStyle(
                fontSize: 16,
                color: AppColor.grey,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 80,
                width: 170,
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(.3),

                  borderRadius: BorderRadius.circular(
                      10), // Define your desired border radius
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "credit",
                            style: TextStyle(color: Colors.green),
                          ),
                          Text(
                            "₹ ${data['totalCredit']}",
                            style: const TextStyle(
                                color: Colors.green,
                                fontSize: 28,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Icon(
                            Icons.arrow_upward_outlined,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // SizedBox(
              //   width: 150,
              // ),
              // SizedBox(
              //   width: 10,
              // ),

              Container(
                height: 80,
                width: 170,
                decoration: BoxDecoration(
                  color: Colors.red,

                  borderRadius: BorderRadius.circular(
                      10), // Define your desired border radius
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Debit",
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            "₹ ${data['totalDebit']}",
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Icon(
                            Icons.arrow_downward_outlined,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Container(
              //   height: 160,
              //   width: 160,
              //   decoration: BoxDecoration(
              //     gradient: const LinearGradient(
              //       colors: [
              //         Color.fromARGB(255, 176, 143, 202),
              //         Color.fromARGB(255, 146, 61, 211),
              //         Color.fromARGB(255, 146, 61, 211),
              //         Color.fromARGB(255, 146, 61, 211),
              //       ], // Define your gradient colors
              //       begin: Alignment.topCenter,
              //       end: Alignment.bottomCenter,
              //     ),
              //     borderRadius: BorderRadius.circular(
              //         20), // Define your desired border radius
              //   ),
              //   child: Padding(
              //     padding:
              //         const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Container(
              //           width: 40,
              //           height: 40,
              //           decoration: BoxDecoration(
              //             shape: BoxShape.circle,
              //             border: Border.all(
              //               color: Color.fromARGB(255, 31, 26, 52),
              //               width: 2.0, // Adjust the border width as needed
              //             ),
              //             color: const Color.fromARGB(
              //                 255, 146, 61, 211), //ckground color
              //           ),
              //           child: const Center(
              //             child: Icon(
              //               Icons.arrow_downward_outlined,
              //               color: Color.fromARGB(255, 31, 26, 52),
              //             ),
              //           ),
              //         ),
              //         //       Container(
              //         //           decoration: BoxDecoration(

              //         //   borderRadius: BorderRadius.circular(
              //         //       20), // Define your desired border radius
              //         // ),
              //         //           // backgroundColor: Colors.pink,
              //         //           child: Icon(
              //         //         Icons.arrow_downward_outlined,
              //         //         color: Color.fromARGB(255, 31, 26, 52),
              //         //       )),
              //         const Spacer(),
              //         Text(
              //           "₹ ${data['totalDebit']}",
              //           style: const TextStyle(
              //               color: Color.fromARGB(255, 31, 26, 52),
              //               fontSize: 28,
              //               fontWeight: FontWeight.bold),
              //         ),
              //         const Text(
              //           "Debit",
              //           style: TextStyle(
              //             color: Color.fromARGB(255, 31, 26, 52),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              // Container(
              //   height: 150,
              //   width: 150,
              //   color: Colors.pink.shade100,
              //   child: Column(
              //     children: [
              //       const Text("Debit"),
              //       Text(
              //         "₹ ${data['totalDebit']}",
              //         style: const TextStyle(
              //             fontSize: 28, fontWeight: FontWeight.bold),
              //       )
              //     ],
              //   ),
              // ),
            ],
          )
        ],
      ),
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
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text('No transactions found.'));
        } else {
          return TransactionCard(
            data: snapshot.data!.docs,
          );
        }
      },
    );
  }
}
