import 'package:flutter/material.dart';
import 'package:paisa_hisab_app/models/dummy_data.dart';
import 'package:paisa_hisab_app/pages/login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // photo, name and email
          const CircleAvatar(
            radius: 45,
            backgroundColor: Color(0xFFD1EDE4),
            child: Text('SK',
                style: TextStyle(fontSize: 28, color: Color(0xFF0F7B5F), fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(userName, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          const Center(
            child: Text(userEmail, style: TextStyle(color: Colors.grey)),
          ),
          const SizedBox(height: 24),

          // menu
          menuItem(Icons.person_outline, 'Edit Profile'),
          menuItem(Icons.notifications_none, 'Notifications'),
          menuItem(Icons.settings_outlined, 'Settings'),
          menuItem(Icons.help_outline, 'Help & Support'),
          const SizedBox(height: 24),

          // logout button
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Log Out'),
          ),
        ],
      ),
    );
  }

  // one menu row
  Widget menuItem(IconData icon, String title) {
    return Card(
      color: Colors.white,
      elevation: 0,
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF0F7B5F)),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}