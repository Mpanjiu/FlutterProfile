import 'package:flutter/material.dart';
import 'package:flutterprofile/widget/navigasibar.dart';

class Searchpage extends StatelessWidget {
  const Searchpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search Page'),
      ),
      body: Padding(padding: EdgeInsets.only(
          left: 18, right: 18)),
      bottomNavigationBar: Navigasibar(selectedIndex: 1,),
    );
  }
}
