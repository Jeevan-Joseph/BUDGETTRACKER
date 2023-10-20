import 'package:budgettracker/add_queued.dart';
import 'package:budgettracker/dashboard.dart';
import 'package:budgettracker/queued_screen.dart';
import 'package:budgettracker/transacation_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'Auth/auth_controller.dart';
import 'authservice.dart';
import 'home/category/category.dart';

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'My App',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () {
              Get.to(DashboardPage());
            },
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Transaction'),
            onTap: () {
              Get.to(TransactionScreen());
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Queued'),
            onTap: () {
              Get.to(QueuedScreen());
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Category'),
            onTap: () {
              Get.to(Category());
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Add Queued'),
            onTap: () {
              Get.to(AddQueued());
            },
          ),
          ListTile(
            leading: Icon(Icons.help),
            title: Text('LogOut'),
            onTap: () {
              AuthService.logOut();
            },
          ),
        ],
      ),
    );
  }
}
