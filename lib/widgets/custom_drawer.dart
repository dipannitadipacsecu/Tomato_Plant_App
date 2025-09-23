import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: Colors.green),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage("assets/logo.png"), // add logo here
            ),
            accountName: Text("organicare"),
            accountEmail: Text("organicare@gmail.com"),
          ),

          buildDrawerItem(Icons.home, "Home", () {
            Navigator.pop(context);
          }),
          buildDrawerItem(Icons.shopping_bag, "Orders", () {}),
          buildDrawerItem(Icons.shopping_cart, "All carts", () {}),
          buildDrawerItem(Icons.person_add, "SignUp", () {}),
          buildDrawerItem(Icons.login, "LogIn", () {}),

          Divider(),

          buildDrawerItem(Icons.logout, "LogOut", () {}, color: Colors.red),
        ],
      ),
    );
  }

  Widget buildDrawerItem(IconData icon, String title, VoidCallback onTap,
      {Color color = Colors.green}) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title),
      onTap: onTap,
    );
  }
}
