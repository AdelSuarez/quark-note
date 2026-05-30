import 'package:flutter/material.dart';

class FolderDetailsScreen extends StatelessWidget {
  static const String routeName = 'folder-details-screen';

  const FolderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Project "Atlas"',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
            ),
            Text('12 Notas'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }
}
