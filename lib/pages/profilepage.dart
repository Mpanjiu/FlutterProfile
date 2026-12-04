import 'package:flutter/material.dart';
import 'package:flutterprofile/widget/bodypage.dart';
import 'package:flutterprofile/widget/footerpage.dart';
import 'package:flutterprofile/widget/headerpage.dart';
import 'package:flutterprofile/widget/navigasibar.dart';

class Profilepage extends StatelessWidget {
  const Profilepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Page'), centerTitle: true,
      ),
      bottomNavigationBar:Navigasibar(selectedIndex: 0),
      body: ListView(
        padding: EdgeInsets.all(25),
        children: [
          Headerpage(),
          SizedBox(height: 10),
          Bodypage(),
          SizedBox(height: 20),
          Footerpage(),
        ],
      ),
    );
  }
}
