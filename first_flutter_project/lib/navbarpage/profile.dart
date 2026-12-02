import 'package:flutter/material.dart';


class Profile extends StatefulWidget {
  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar( radius: 45, child: Icon(Icons.person, size: 45),),
          SizedBox(height: 12),
          Text('User Profile',style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),
          SizedBox(height: 6),
          Text('user@example.com'),
        ],
      ),
    );
  }
}

