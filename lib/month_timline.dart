import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimelineWithListView extends StatefulWidget {
  final ValueChanged<String?> onChanged;

  const TimelineWithListView({super.key, required this.onChanged});

  @override
  _TimelineWithListViewState createState() => _TimelineWithListViewState();
}

class _TimelineWithListViewState extends State<TimelineWithListView> {
  String currentMonth = ""; // Initialize without a selected month.
  List<String> months = [];
  final scrollController = ScrollController();
  @override
  void initState() {
    super.initState();

    // Fetch the current month and year.

    DateTime now = DateTime.now();

    // Create a list of months spanning the last two years, including the current month.
    for (int i = -23; i <= 0; i++) {
      months.add(
          DateFormat('MMM y').format(DateTime(now.year, now.month + i, 1)));
    }
    currentMonth = DateFormat('MMM y').format(now);
    // Scroll to the selected month.
    Future.delayed(const Duration(seconds: 2), () {
      scrollToSelectedMonth();
    });
  }

  void scrollToSelectedMonth() {
    final selectedMonthIndex = months.indexOf(currentMonth);
    print(selectedMonthIndex);

    if (selectedMonthIndex != -1) {
      final scrollOffset =
          (selectedMonthIndex * 100.0) - 170; // Adjusted for centering.
      scrollController.animateTo(
        scrollOffset,
        duration: const Duration(milliseconds: 500),
        curve: Curves.ease,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          height: 100,
          child: ListView.builder(
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: months.length,
            itemBuilder: (BuildContext context, int index) {
              return GestureDetector(
                onTap: () {
                  // Handle month selection.
                  setState(() {
                    currentMonth = months[index];
                    widget.onChanged(months[index]);
                  });
                  scrollToSelectedMonth(); // Scroll to the selected month.
                },
                child: Container(
                  width: 80,
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: currentMonth == months[index]
                        ? const Color.fromARGB(255, 35, 19,
                            68) //ckground color// Change color when selected
                        : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      months[index],
                      style: TextStyle(
                        color: currentMonth == months[index]
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
