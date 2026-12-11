import 'package:flutter/material.dart';
import 'package:paisa_hisab_app/pages/login_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F7B5F),
        foregroundColor: Colors.white,
        title: const Text('Dashboard'),
        actions: [
        
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Welcome to Paisa Hisab'),
      ),
    );
  }
}