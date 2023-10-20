// // ignore_for_file: must_be_immutable

// import 'package:budgettracker/my_drawer.dart';
// import 'package:budgettracker/transacation_card.dart';
// import 'package:budgettracker/transaction/add_transection.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

// class Dashboard extends StatefulWidget {
//   const Dashboard({super.key});

//   @override
//   State<Dashboard> createState() => _DashboardState();
// }

// class _DashboardState extends State<Dashboard> {
//   Future<void> _dialogBuilder(BuildContext context) {
//     return showDialog<void>(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//             title: const Text('Add Category'),
//             content: FractionallySizedBox(
//                 heightFactor: .505, child: AddTransactionPage()));
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     var userId = FirebaseAuth.instance.currentUser!.uid;
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 35, 19, 68),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           _dialogBuilder(context);
//         },
//         child: const Icon(Icons.add),
//       ),
//       drawer: MyDrawer(),
//       appBar: AppBar(
//         actions: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 15),
//             child: CircleAvatar(
//               radius: 15,
//               child: Center(
//                 child: IconButton(
//                   icon: const Icon(
//                     Icons.person,
//                     size: 13,
//                   ),
//                   onPressed: () {},
//                 ),
//               ),
//             ),
//           ),
//         ],
//         centerTitle: true,
//         title: const Text(
//           "Budget Traker",
//           style: TextStyle(color: Colors.white),
//         ),
//         iconTheme: const IconThemeData(color: Colors.white),
//         elevation: 0,
//         backgroundColor: const Color.fromARGB(255, 35, 19, 68),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             SizedBox(child: TimelineWithListView()),
//             HeroCard(
//               userId: userId,
//             ),
//             const SizedBox(
//               height: 20,
//             ),
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 15),
//               child: Row(
//                 children: [
//                   Text(
//                     "Recent Transaction",
//                     style: TextStyle(color: Colors.white, fontSize: 15),
//                   ),
//                   Spacer(),
//                   Text(
//                     "View All",
//                     style: TextStyle(color: Colors.white30),
//                   )
//                 ],
//               ),
//             ),
//             const SizedBox(
//               height: 10,
//             ),
//             TransactionList(
//               userId: userId,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// class HeroCard extends StatelessWidget {
//   HeroCard({
//     Key? key,
//     required this.userId,
//   });

//   final String userId;
//   CollectionReference users = FirebaseFirestore.instance.collection('users');

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<DocumentSnapshot>(
//       stream: users.doc(userId).snapshots(),
//       builder:
//           (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
//         if (snapshot.hasError) {
//           return const Text("Something went wrong");
//         }

//         if (!snapshot.hasData || !snapshot.data!.exists) {
//           return const Text("Document does not exist");
//         }

//         if (snapshot.connectionState == ConnectionState.active) {
//           var data = snapshot.data!.data() as Map<String, dynamic>;
//           return CardArea(
//             data: data,
//           );
//         }

//         return const Text("Loading");
//       },
//     );
//   }
// }

// class CardArea extends StatelessWidget {
//   const CardArea({
//     super.key,
//     required this.data,
//   });

//   final Map<String, dynamic> data;

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const SizedBox(
//             height: 10,
//           ),
//           const Text(
//             "RemainingAmount",
//             style: TextStyle(
//               fontSize: 22,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(
//             height: 3,
//           ),
//           Text(
//             "₹${data['totalCredit']}",
//             style: const TextStyle(color: Colors.white, fontSize: 18),
//           ),
//           const SizedBox(
//             height: 15,
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             // mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 height: 160,
//                 width: 160,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Colors.pink.shade200,
//                       Colors.pink,
//                       Colors.pink,
//                       Colors.pink,
//                     ], // Define your gradient colors
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                   borderRadius: BorderRadius.circular(
//                       20), // Define your desired border radius
//                 ),
//                 child: Padding(
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Container(
//                         width: 40,
//                         height: 40,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: Colors.white,
//                             width: 2.0, // Adjust the border width as needed
//                           ),
//                           color: Colors.pink, //ound color
//                         ),
//                         child: const Center(
//                           child: Icon(
//                             Icons.arrow_upward_outlined,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                       const Spacer(),
//                       Text(
//                         "₹ ${data['totalCredit']}",
//                         style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 28,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       const Text(
//                         "credit",
//                         style: TextStyle(color: Colors.white),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               // SizedBox(
//               //   width: 150,
//               // ),
//               // SizedBox(
//               //   width: 10,
//               // ),
//               Container(
//                 height: 160,
//                 width: 160,
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [
//                       Color.fromARGB(255, 176, 143, 202),
//                       Color.fromARGB(255, 146, 61, 211),
//                       Color.fromARGB(255, 146, 61, 211),
//                       Color.fromARGB(255, 146, 61, 211),
//                     ], // Define your gradient colors
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                   borderRadius: BorderRadius.circular(
//                       20), // Define your desired border radius
//                 ),
//                 child: Padding(
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Container(
//                         width: 40,
//                         height: 40,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: Colors.white,
//                             width: 2.0, // Adjust the border width as needed
//                           ),
//                           color: const Color.fromARGB(
//                               255, 146, 61, 211), //ckground color
//                         ),
//                         child: const Center(
//                           child: Icon(
//                             Icons.arrow_downward_outlined,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                       //       Container(
//                       //           decoration: BoxDecoration(

//                       //   borderRadius: BorderRadius.circular(
//                       //       20), // Define your desired border radius
//                       // ),
//                       //           // backgroundColor: Colors.pink,
//                       //           child: Icon(
//                       //         Icons.arrow_downward_outlined,
//                       //         color: Colors.white,
//                       //       )),
//                       const Spacer(),
//                       Text(
//                         "₹ ${data['totalDebit']}",
//                         style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 28,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       const Text(
//                         "Debit",
//                         style: TextStyle(color: Colors.white),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               // Container(
//               //   height: 150,
//               //   width: 150,
//               //   color: Colors.pink.shade100,
//               //   child: Column(
//               //     children: [
//               //       const Text("Debit"),
//               //       Text(
//               //         "₹ ${data['totalDebit']}",
//               //         style: const TextStyle(
//               //             fontSize: 28, fontWeight: FontWeight.bold),
//               //       )
//               //     ],
//               //   ),
//               // ),
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }

// class TransactionList extends StatelessWidget {
//   final String userId;

//   const TransactionList({Key? key, required this.userId}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<QuerySnapshot>(
//       stream: FirebaseFirestore.instance
//           .collection('users')
//           .doc(userId)
//           .collection('transactions')
//           .orderBy('timestamp', descending: true)
//           .limit(10)
//           .snapshots(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         } else if (snapshot.hasError) {
//           return Center(child: Text('Error: ${snapshot.error}'));
//         } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//           return const Center(child: Text('No transactions found.'));
//         } else {
//           return TransactionCard(
//             data: snapshot.data!.docs,
//           );
//         }
//       },
//     );
//   }
// }

// // import 'package:flutter/material.dart';

// class TimelineWithListView extends StatefulWidget {
//   @override
//   _TimelineWithListViewState createState() => _TimelineWithListViewState();
// }

// class _TimelineWithListViewState extends State<TimelineWithListView> {
//   String currentMonth = "";
//   String currentDay = ""; // Initialize without a selected month.

//   // Initialize without a selected month.

//   List<String> months = [];
//   final scrollController = ScrollController();
//   @override
//   void initState() {
//     super.initState();

//     // Fetch the current month and year.

//     DateTime now = DateTime.now();

//     // Create a list of months spanning the last two years, including the current month.
//     for (int i = -23; i <= 0; i++) {
//       months.add(
//           DateFormat('MMM y').format(DateTime(now.year, now.month + i, 1)));
//     }
//     currentMonth = DateFormat('MMM y').format(now);
//     // Scroll to the selected month.
//     Future.delayed(const Duration(seconds: 2), () {
//       scrollToSelectedMonth();
//     });
//   }

//   void scrollToSelectedMonth() {
//     final selectedMonthIndex = months.indexOf(currentMonth);
//     print(selectedMonthIndex);

//     if (selectedMonthIndex != -1) {
//       final scrollOffset =
//           (selectedMonthIndex * 100.0) - 170; // Adjusted for centering.
//       scrollController.animateTo(
//         scrollOffset,
//         duration: const Duration(milliseconds: 500),
//         curve: Curves.ease,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: <Widget>[
//         Container(
//           height: 100,
//           child: ListView.builder(
//             controller: scrollController,
//             scrollDirection: Axis.horizontal,
//             itemCount: months.length,
//             itemBuilder: (BuildContext context, int index) {
//               return GestureDetector(
//                 onTap: () {
//                   // Handle month selection.
//                   setState(() {
//                     currentMonth = months[index];
//                   });
//                   scrollToSelectedMonth(); // Scroll to the selected month.
//                 },
//                 child: Container(
//                   //       decoration: BoxDecoration(
//                   //   color: const Color.fromARGB(255, 35, 19, 68),
//                   //   border: Border.all(
//                   //     color: Color.fromARGB(255, 75, 55, 116),
//                   //     width: 2.0, // Adjust the border width as needed
//                   //   ),
//                   //   boxShadow: [
//                   //     BoxShadow(
//                   //       // offset: Offset(0, 1),
//                   //       color: Color.fromARGB(255, 75, 55, 116), // Shadow color
//                   //       // offset: Offset(0, 2.0), // Shadow offset
//                   //       blurRadius: 10.0, // Shadow blur radius
//                   //       // spreadRadius: 10.0, // Shadow spread radius
//                   //     ),
//                   //   ],
//                   //   // borderRadius: BorderRadius.circular(),
//                   // ),
//                   width: 80,
//                   margin: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: const Color.fromARGB(255, 75, 55, 116),
//                       width: 2.0, // Adjust the border width as needed
//                     ),
//                     color: currentMonth == months[index]
//                         ? const Color.fromARGB(255, 35, 19,
//                             68) //ckground color// Change color when selected
//                         : Colors.white,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Center(
//                     child: Text(
//                       months[index],
//                       style: TextStyle(
//                         color: currentMonth == months[index]
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
