import 'package:flutter/material.dart';
import 'package:flutterprofile/profilemenu/languangepage.dart';
import 'package:flutterprofile/profilemenu/logoutpage.dart';
import 'package:flutterprofile/profilemenu/supportpage.dart';

class Footerpage extends StatelessWidget {
  const Footerpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(20),
      ),
      padding: EdgeInsets.all(0),
      child:
      Column(
        children: [
          ListTile(
            leading: Icon(Icons.support),
            title: Text('Support'),
            trailing: Icon(Icons.navigate_next),
            onTap: () {
              Navigator.push (context,
                  MaterialPageRoute(builder: (context) => Support())
              );
            },
          ),
          Divider(height: 10, thickness: 2, indent: 18, endIndent: 18,),
          ListTile(
            leading: Icon(Icons.language),
            title: Text('Languange'),
            trailing: Icon(Icons.navigate_next),
            onTap: () {
              Navigator.push (context,
                  MaterialPageRoute(builder: (context) => Languange())
              );
            },
          ),
          Divider(height: 10, thickness: 2, indent: 18, endIndent: 18,),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            trailing: Icon(Icons.navigate_next),
            onTap: () {
              Navigator.push (context,
                  MaterialPageRoute(builder: (context) => Logout())
              );
            },
          ),
        ],
      ),
    );
  }
}
