import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spendwise_project/Cubit/expenses_state.dart';
import 'package:spendwise_project/models/expense_model.dart';

class ExpensesCubit extends Cubit<ExpensesState>{
  ExpensesCubit():super(const ExpensesState());

  void addExpense(ExpenseModel expense){
    final updateExpenses=List<ExpenseModel>.from(state.expenses)
     ..add(expense);
    emit(state.copyWith(expenses: updateExpenses));

  }

void removeExpense(String id){
  final updateExpenses=
     state.expenses.where((item)=> item.id !=id).toList();
  emit(state.copyWith(expenses: updateExpenses));

}

void updateMonthlyBudget(double newBudget){
  if (newBudget <= 0) return;
    emit(state.copyWith(monthlyBudget: newBudget));
}
void toggleDarkMode(bool value){
  emit(state.copyWith(isDarkMode: value));
}
}