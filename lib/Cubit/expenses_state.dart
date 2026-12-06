import 'package:spendwise_project/models/expense_model.dart';

class ExpensesState {
  final List<ExpenseModel>expenses;
  final double monthlyBudget;
  final bool isDarkMode;

  const ExpensesState({
  this.expenses=const[],
  this.monthlyBudget=1000,
  this.isDarkMode=false,
  });

  double get totalSpent{
    double sum=0;
    for(final item in expenses){
      sum+=item.amount;
    }
    return sum;
  }

  double get remainingBudget=>monthlyBudget-totalSpent;

  double get spentRatio{
    if(monthlyBudget<=0)return 0;
    return (totalSpent/monthlyBudget).clamp(0.0, 1.0);

  }
  
  ExpensesState copyWith({
    List<ExpenseModel>?expenses,
    double? monthlyBudget,
    bool?isDarkMode,
  }){
    return ExpensesState(
      expenses: expenses ?? this.expenses,
      monthlyBudget: monthlyBudget ?? this.monthlyBudget,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }
}