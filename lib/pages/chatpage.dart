import 'package:flutter/material.dart';
import 'package:flutterprofile/widget/navigasibar.dart';

class Chatpage extends StatelessWidget {
  const Chatpage ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chat Page'),
      ),
      body: Padding(padding: EdgeInsets.only(
          left: 18, right: 18)),
      bottomNavigationBar: Navigasibar(selectedIndex: 3,),
    );
  }
}
