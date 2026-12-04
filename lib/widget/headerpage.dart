import 'package:flutter/material.dart';

class Headerpage extends StatelessWidget {
  const Headerpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
    padding: EdgeInsets.all(10),
      child: Column(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpN4zcuwhB2gL4cHQfY0rLOBlSyaIJaDgvMUVEeFWhBw&s=10'),
         radius: 70,
          ),
          Text('Muhammad Pandjie Masnegoro', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18,),),
          Text('Pandjie@gmail.com'),
        ],
      ),
    );
  }
}
