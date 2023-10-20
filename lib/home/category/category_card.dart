import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CategoryListView extends StatelessWidget {
  final dynamic documents;

  CategoryListView({required this.documents});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: documents.length,
      itemBuilder: (context, index) {
        final categoryData = documents[index].data() as Map<String, dynamic>;
        final categoryName = categoryData['name'] as String;
        final docId = documents[index].id; // Get the document ID

        return Card(
          elevation: .3,
          child: ListTile(
            leading: Text(
              "${index + 1}".toString(),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            minLeadingWidth: 0,
            title: Text(categoryName),
            onLongPress: () {
              showModalBottomSheet(
                context: context,
                builder: (BuildContext context) {
                  return Container(
                    child: Wrap(
                      children: [
                        ListTile(
                          leading: Icon(Icons.cancel),
                          title: Text('Cancel'),
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                        Card(
                          // Wrap the ListTile in a Card
                          elevation: 5, // Adjust the elevation value for shadow
                          child: ListTile(
                            leading: Icon(Icons.delete),
                            title: Text('Delete'),
                            onTap: () {
                              // Perform the delete action here.
                              Navigator.pop(context);
                              FirebaseFirestore.instance
                                  .collection('category')
                                  .doc(docId)
                                  .delete();
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
