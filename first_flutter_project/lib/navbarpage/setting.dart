import 'package:flutter/material.dart';
import 'package:first_flutter_project/app_lang.dart';
import 'package:first_flutter_project/Loginscreen.dart';

class Setting extends StatefulWidget {
  @override
  _SettingState createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          leading: Icon(Icons.notifications),
          title: Text(tr('Notification')),
          subtitle: Text('Manage push notifications'),
        ),
        Divider(),
        ListTile(
          leading: Icon(Icons.language),
          title: Text(tr('language')),
          subtitle: Text('English / Arabic'),
        ),
        Divider(),
        ListTile(
          leading: Icon(Icons.info),
          title: Text(tr('About ')),
          subtitle: Text('Version 1.0.0'),
        ),
        Divider(),
        ListTile(
          onTap: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) =>  Loginscreen()),
            );
          },
          title: Text("log out"),
          trailing: Icon(Icons.logout),
        ),
      ],
    );
  }
}
