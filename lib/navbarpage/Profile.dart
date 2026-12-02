import 'package:flutter/material.dart';
import 'package:first_flutter_project/App_lang.dart';

// Dynamic  profile screen by displaying live order count and editable account details
class Profile extends StatefulWidget {
  final int ordersCount;
  const Profile({super.key, this.ordersCount = 0});
  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String userName = '';
  String userEmail = '';
  String userCity = '';
  late int ordersCount;

 @override
  void initState() {
    super.initState();
    ordersCount = widget.ordersCount;
  }
@override
void didUpdateWidget(covariant Profile oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Sync local count whenever ShoppingScreen increments ordersCount.
    if (oldWidget.ordersCount != widget.ordersCount) {
      setState(() {
        ordersCount = widget.ordersCount;
      });
    }
  }
// Opens a simple dialog to edit the user's name, email, and city dynamically
  void editProfileDialog() {
    final nameController = TextEditingController(text: userName);
    final emailController = TextEditingController(text: userEmail);
    final cityController = TextEditingController(text: userCity);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(tr('editProfile')),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: tr('fullName')),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: emailController,
                decoration: InputDecoration(labelText: tr('email')),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: cityController,
                decoration: InputDecoration(labelText: tr('city')),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(tr('cancel')),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                if (nameController.text.trim().isNotEmpty) {
                  userName = nameController.text.trim();
                }
                if (emailController.text.trim().isNotEmpty) {
                  userEmail = emailController.text.trim();
                }
                if (cityController.text.trim().isNotEmpty) {
                  userCity = cityController.text.trim();
                }
              });
              Navigator.pop(context);
            },
            child: Text(tr('save')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(radius: 45,child: Icon(Icons.person, size: 45),
          ),
          const SizedBox(height: 12),
          Text(
            tr('userProfile'),
            style:const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(userName,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(userEmail,
            style: const TextStyle(fontSize: 15),
          ),
          const SizedBox(height: 15),
          Card(
            child: ListTile(
              leading:const Icon(Icons.location_on_outlined, color: Colors.blue),
              title: Text(tr('city')),
              subtitle: Text(userCity),
            ),
          ),
          Card(
            child: ListTile(
              leading:const Icon(Icons.shopping_bag_outlined, color: Colors.blue),
              title: Text(tr('orders')),
              subtitle: Text('$ordersCount ${tr('completedOrders')}'),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: editProfileDialog,
              icon: const Icon(Icons.edit),
              label: Text(tr('editProfile')),
            ),
          ),
        ],
      ),
    );
  }
}
