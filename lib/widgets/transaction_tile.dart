import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/transaction.dart';

class TransactionTile extends StatelessWidget {
  final Transaction transaction;

  const TransactionTile({
    super.key,
    required this.transaction,
  });

  // Get icon based on transaction title and category
  IconData getCategoryIcon(String title, String category) {
    switch (title.toLowerCase()) {
      case 'coffee':
        return Icons.coffee_rounded;

      case 'groceries':
        return Icons.shopping_cart_rounded;

      case 'restaurant':
        return Icons.restaurant_rounded;

      case 'shopping':
        return Icons.shopping_bag_rounded;

      case 'transport':
        return Icons.directions_bus_rounded;

      case 'monthly salary':
      case 'freelance work':
        return Icons.account_balance_wallet_rounded;
    }

    // Default icon based on category
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.restaurant_rounded;

      case 'shopping':
        return Icons.shopping_bag_rounded;

      case 'transport':
        return Icons.directions_bus_rounded;

      case 'income':
        return Icons.account_balance_wallet_rounded;

      case 'savings':
        return Icons.savings_rounded;

      default:
        return Icons.category_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isExpense = transaction.isExpense;
    final color = isExpense ? Colors.red : Colors.green;
    final amountPrefix = isExpense ? '-' : '+';

    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 2,
    );

    final formattedDate = DateFormat('MMM d').format(
      transaction.date,
    );

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Icon(
          getCategoryIcon(
            transaction.title,
            transaction.category,
          ),
          color: color,
        ),
      ),
      title: Text(transaction.title),
      subtitle: Text(
        '${transaction.category} • $formattedDate',
      ),
      trailing: Text(
        '$amountPrefix${formatter.format(transaction.amount)}',
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
