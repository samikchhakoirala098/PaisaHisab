// dummy data for now (real data will come from database later)

const String userName = 'Samikshya Koirala';
const String userEmail = 'samikshya@gmail.com';

const int totalBalance = 12450;
const int totalIncome = 25000;
const int totalExpense = 12550;
const int monthlyBudget = 15000;

const List<Map<String, dynamic>> transactions = [
  {'title': 'Momo', 'category': 'Food', 'date': '28 Dec', 'amount': 250, 'isIncome': false},
  {'title': 'Bus fare', 'category': 'Transport', 'date': '28 Dec', 'amount': 40, 'isIncome': false},
  {'title': 'Mobile recharge', 'category': 'Mobile', 'date': '27 Dec', 'amount': 200, 'isIncome': false},
  {'title': 'Pocket money', 'category': 'Pocket Money', 'date': '26 Dec', 'amount': 10000, 'isIncome': true},
  {'title': 'Room rent', 'category': 'Rent', 'date': '24 Dec', 'amount': 5000, 'isIncome': false},
  {'title': 'Notebook', 'category': 'Education', 'date': '22 Dec', 'amount': 350, 'isIncome': false},
  {'title': 'Part-time salary', 'category': 'Salary', 'date': '20 Dec', 'amount': 15000, 'isIncome': true},
];

const List<Map<String, dynamic>> categorySpending = [
  {'name': 'Rent', 'amount': 5000, 'percent': 0.40},
  {'name': 'Food', 'amount': 3750, 'percent': 0.30},
  {'name': 'Transport', 'amount': 1500, 'percent': 0.12},
  {'name': 'Education', 'amount': 1250, 'percent': 0.10},
  {'name': 'Mobile', 'amount': 1050, 'percent': 0.08},
];