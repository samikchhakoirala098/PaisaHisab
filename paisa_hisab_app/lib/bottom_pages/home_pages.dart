import 'package:flutter/material.dart';
import 'package:paisa_hisab_app/models/dummy_data.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // greeting
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: Color(0xFFD1EDE4),
                child: Text('SK', style: TextStyle(color: Color(0xFF0F7B5F), fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Namaste,', style: TextStyle(color: Colors.grey)),
                    Text(userName, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
            ],
          ),
          const SizedBox(height: 20),

          // balance card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF0F7B5F),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total Balance', style: TextStyle(color: Colors.white70)),
                const Text(
                  'Rs $totalBalance',
                  style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: amountBox(Icons.arrow_downward, 'Income', totalIncome)),
                    const SizedBox(width: 12),
                    Expanded(child: amountBox(Icons.arrow_upward, 'Expense', totalExpense)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // budget card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Monthly Budget', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('84%', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: totalExpense / monthlyBudget,
                  minHeight: 10,
                  color: Colors.orange,
                  backgroundColor: Colors.grey.shade200,
                ),
                const SizedBox(height: 8),
                const Text('Rs $totalExpense of Rs $monthlyBudget used',
                    style: TextStyle(color: Colors.grey, fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // recent transactions
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recent Transactions', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              Text('See all', style: TextStyle(color: Color(0xFF0F7B5F))),
            ],
          ),
          const SizedBox(height: 8),
          for (var t in transactions.take(4)) transactionTile(t),
        ],
      ),
    );
  }

  // small box inside balance card
  Widget amountBox(IconData icon, String label, int amount) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
              Text('Rs $amount', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}

// one transaction row
Widget transactionTile(Map<String, dynamic> t) {
  bool isIncome = t['isIncome'];
  return Card(
    color: Colors.white,
    elevation: 0,
    margin: const EdgeInsets.symmetric(vertical: 4),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: isIncome ? Colors.green.shade50 : Colors.orange.shade50,
        child: Icon(
          isIncome ? Icons.arrow_downward : Icons.arrow_upward,
          color: isIncome ? Colors.green : Colors.deepOrange,
        ),
      ),
      title: Text(t['title'], style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text('${t['category']} • ${t['date']}'),
      trailing: Text(
        '${isIncome ? '+' : '-'} Rs ${t['amount']}',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: isIncome ? Colors.green : Colors.deepOrange,
        ),
      ),
    ),
  );
}