import 'package:flutter/material.dart';
import 'package:flutterprofile/widget/navigasibar.dart';

class Favoritepage extends StatelessWidget {
  const Favoritepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
      ),
      body: Padding(padding: EdgeInsets.only(
          left: 18, right: 18)),
      bottomNavigationBar: Navigasibar(selectedIndex: 2,),
    );
  }
}
