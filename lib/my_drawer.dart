import 'package:budgettracker/dashboard.dart';

import 'package:budgettracker/transaction/transacation_screen.dart';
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
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 75, 55, 116),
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
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Get.to(const Dashboard());
            },
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Transaction'),
            onTap: () {
              Get.to(TransactionScreen());
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Category'),
            onTap: () {
              Get.to(const Category());
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('LogOut'),
            onTap: () {
              AuthService.logOut();
            },
          ),
        ],
      ),
    );
  }
}
