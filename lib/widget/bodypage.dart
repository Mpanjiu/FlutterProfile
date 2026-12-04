import 'package:flutter/material.dart';
import 'package:flutterprofile/profilemenu/aboutpage.dart';
import 'package:flutterprofile/profilemenu/managepage.dart';
import 'package:flutterprofile/profilemenu/settingpage.dart';
import 'package:flutterprofile/profilemenu/themepage.dart';

class Bodypage extends StatelessWidget {
  const Bodypage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(20),
      ),
      padding: EdgeInsets.all(0),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Setting'),
            trailing: Icon(Icons.navigate_next),
            onTap: () {
              Navigator.push (context,
              MaterialPageRoute(builder: (context) => Setting())
              );
            },
          ),
          Divider(height: 10, thickness: 2, indent: 18, endIndent: 18,),
          ListTile(
            leading: Icon(Icons.nightlight),
            title: Text('Theme'),
            trailing: Icon(Icons.navigate_next),
            onTap: () {
              Navigator.push (context,
                  MaterialPageRoute(builder: (context) => Themepage())
              );
            },
          ),

          Divider(height: 10, thickness: 2, indent: 18, endIndent: 18,),
          ListTile(
            leading: Icon(Icons.info),
            title: Text('about'),
            trailing: Icon(Icons.navigate_next),
            onTap: () {
              Navigator.push (context,
              MaterialPageRoute(builder: (context) => About())
              );
            },
          ),
          Divider(height: 10, thickness: 2, indent: 18, endIndent: 18,),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Manage Page'),
            trailing: Icon(Icons.navigate_next),
            onTap: () {
              Navigator.push (context,
                  MaterialPageRoute(builder: (context) => Managepage())
              );
            },
          ),
        ],
      ),
    );
  }
}
