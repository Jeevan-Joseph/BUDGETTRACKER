import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryDropdown extends StatelessWidget {
  final String cattype;
  final ValueChanged<String?> onChanged;

  CategoryDropdown({required this.cattype, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return FutureCategoryDropdown(
      cattype: cattype,
      onChanged: onChanged,
    );
  }
}

class FutureCategoryDropdown extends StatelessWidget {
  final String cattype;
  final ValueChanged<String?> onChanged;

  const FutureCategoryDropdown(
      {super.key, required this.cattype, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String>>(
      future: fetchCategories(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox();
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          List<String> categoryList = snapshot.data ?? [];
          return DropdownButtonFormField<String?>(
            value: cattype,
            items: categoryList
                .map((category) => DropdownMenuItem<String?>(
                      value: category,
                      child: Expanded(child: Text(category)),
                    ))
                .toList(),
            onChanged: onChanged,
            decoration: const InputDecoration(
              labelText: 'Type',
            ),
          );
        }
      },
    );
  }

  Future<List<String>> fetchCategories() async {
    final categories =
        await FirebaseFirestore.instance.collection('category').get();
    List<String> categoryList = ['All', 'Other'];
    categoryList.addAll(categories.docs.map((doc) => doc['name'] as String));
    return categoryList;
  }
}
