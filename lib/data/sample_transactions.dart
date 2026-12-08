import '../models/transaction.dart';

// Opening balance is separate from transactions.
const double initialBalance = 10000.0;

final List<Transaction> sampleTransactions = [
  Transaction(
    title: 'Monthly Salary',
    amount: 7000,
    category: 'Income',
    date: DateTime(2026, 12, 1),
    isExpense: false,
  ),
  Transaction(
    title: 'Groceries',
    amount: 800,
    category: 'Food',
    date: DateTime(2026, 12, 3),
    isExpense: true,
  ),
  Transaction(
    title: 'Coffee',
    amount: 100,
    category: 'Food',
    date: DateTime(2026, 12, 4),
    isExpense: true,
  ),
  Transaction(
    title: 'Freelance Work',
    amount: 2000,
    category: 'Income',
    date: DateTime(2026, 12, 4),
    isExpense: false,
  ),
  Transaction(
    title: 'Shopping',
    amount: 400,
    category: 'Shopping',
    date: DateTime(2026, 12, 5),
    isExpense: true,
  ),
  Transaction(
    title: 'Transport',
    amount: 200,
    category: 'Transport',
    date: DateTime(2026, 12, 6),
    isExpense: true,
  ),
  Transaction(
    title: 'Restaurant',
    amount: 300,
    category: 'Food',
    date: DateTime(2026, 12, 7),
    isExpense: true,
  ),
];
