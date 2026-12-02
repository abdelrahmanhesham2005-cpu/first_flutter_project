import 'package:flutter/material.dart';
import 'package:first_flutter_project/App_lang.dart';
import 'package:first_flutter_project/LoginScreen.dart';

// Settings screen allowing users to toggle notifications, switch language
class Setting extends StatefulWidget {
  @override
  _SettingState createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  bool notificationsEnabled = true;

  // Clears any active snackbar and navigates back to [LoginScreen].
  void handleLogout(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        //  push notifications on or off dynamically.
       SwitchListTile(
          secondary: const Icon(Icons.notifications),
          title: Text(tr('Notification')),
          subtitle: Text(tr('ManageNotifications')),
          value: notificationsEnabled,
          onChanged: (value) {
            setState(() {
              notificationsEnabled = value;
            });
          },
        ),
        const Divider(),
        // Switch app language and refresh the UI immediately.
        ListTile(
          leading: Icon(Icons.language),
          title: Text(tr('language')),
          subtitle: Text(tr('languageSubtitle')),
          trailing: const Icon(Icons.swap_horiz),
          onTap: () async {
            await toggleLang();
            if (mounted) {
              setState(() {});
            }
          },
        ),
        const Divider(),
        ListTile(
          // Display basic application information.
          leading: Icon(Icons.info),
          title: Text(tr('About')),
          subtitle: Text(tr('appVersion')),
        ),
        const Divider(),
        ListTile(
          // Log out and return to the login screen.
          onTap: () => handleLogout(context),
          title: Text(tr("logOut")),
          trailing:const Icon(Icons.logout),
        ),
      ],
    );
  }
}
