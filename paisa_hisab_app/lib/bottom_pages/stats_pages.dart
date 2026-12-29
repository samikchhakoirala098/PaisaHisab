import 'package:flutter/material.dart';
import 'package:paisa_hisab_app/models/dummy_data.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // income and expense boxes
          Row(
            children: [
              Expanded(child: summaryBox('Income', totalIncome, Colors.green)),
              const SizedBox(width: 12),
              Expanded(child: summaryBox('Expense', totalExpense, Colors.deepOrange)),
            ],
          ),
          const SizedBox(height: 24),

          const Text('Spending by Category',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          // one bar for each category
          for (var c in categorySpending)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(c['name']),
                      Text('Rs ${c['amount']}  (${(c['percent'] * 100).round()}%)'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: c['percent'],
                    minHeight: 10,
                    color: const Color(0xFF0F7B5F),
                    backgroundColor: Colors.grey.shade200,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // white box for income / expense
  Widget summaryBox(String label, int amount, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(
            'Rs $amount',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color),
          ),
        ],
      ),
    );
  }
}