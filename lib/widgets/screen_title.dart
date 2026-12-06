import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spendwise_project/Cubit/expenses_cubit.dart';
import 'package:spendwise_project/Cubit/expenses_state.dart';
import 'package:spendwise_project/theme/app_colors.dart';

class ScreenTitle extends StatelessWidget {
  final String title;
  const ScreenTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpensesCubit,ExpensesState>(
      builder: (context, state) {
        final isDark=state.isDarkMode;
      
      return Text(
        title,
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color:isDark?AppColors.darkText:Colors.black,
        ),
      );

      },
    );
  }
}