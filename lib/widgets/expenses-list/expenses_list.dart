import 'package:expenses_track_app/widgets/expenses-list/expenses_item.dart';
import 'package:flutter/material.dart';
import 'package:expenses_track_app/models/model.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({
    super.key,
    required this.expenses,
    required this.onRemoveExpense,
  });

  final List<Expense> expenses;

  final void Function(Expense expense) onRemoveExpense;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (ctx, index) => Dismissible(
        background: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Theme.of(context).colorScheme.error,
          ),
          child: Center(
            child: Text(
              'Deleting',
              style: TextStyle(
                  color: Theme.of(context).colorScheme.onError, fontSize: 20),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        onDismissed: (direction) {
          onRemoveExpense(expenses[index]);
        },
        key: ValueKey(expenses[index]),
        child: ExpenseItem(expenses[index]),
      ),
    );
  }
}
