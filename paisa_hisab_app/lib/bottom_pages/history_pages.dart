import 'package:flutter/material.dart';
import 'package:paisa_hisab_app/models/dummy_data.dart';
import 'package:paisa_hisab_app/widgets/transaction_tile.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // search box
          const TextField(
            decoration: InputDecoration(
              hintText: 'Search transactions',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 16),

          // all transactions from dummy data
          for (var t in transactions) transactionTile(t),
        ],
      ),
    );
  }
}