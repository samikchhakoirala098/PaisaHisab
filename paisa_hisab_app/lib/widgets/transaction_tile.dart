import 'package:flutter/material.dart';

// one transaction row (used in home and history)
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