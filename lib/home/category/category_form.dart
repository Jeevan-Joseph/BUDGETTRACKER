import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CategoryForm extends StatefulWidget {
  CategoryForm({super.key});

  @override
  State<CategoryForm> createState() => _CategoryFormState();
}

class _CategoryFormState extends State<CategoryForm> {
  final TextEditingController _categoryNameController = TextEditingController();
  var isLoader = false;
  void _addCategoryToFirestore() async {
    setState(() {
      isLoader = true;
    });

    final categoryData = {
      'name': _categoryNameController.text,
    };
    await FirebaseFirestore.instance
        .collection('category')
        .add(categoryData)
        .then((value) => print("User Added"))
        .catchError((error) => print("Failed to add user: $error"));
    Navigator.pop(context);

    setState(() {
      isLoader = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Category'),
      content: FractionallySizedBox(
        heightFactor: .4,
        // height: 250,
        child: Form(
          child: Column(
            children: [
              TextFormField(
                controller: _categoryNameController,
                decoration: const InputDecoration(labelText: 'Category Name'),
              ),
              // const SizedBox(
              //   height: 20,
              // ),
              Spacer(),
              ElevatedButton(
                onPressed: () {
                  _addCategoryToFirestore();
                },
                child: const Text("Add Category"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
