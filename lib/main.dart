import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spendwise_project/Cubit/expenses_cubit.dart';
import 'package:spendwise_project/Cubit/expenses_state.dart';
import 'package:spendwise_project/theme/app_colors.dart';
import 'package:spendwise_project/views/dashboard_view.dart';

void main() {
  runApp(
    BlocProvider<ExpensesCubit>(
      create: (context) => ExpensesCubit(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpensesCubit, ExpensesState>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'SpendWise',
         theme: ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.brimaryBlue,
    brightness: Brightness.light,
  ),
  scaffoldBackgroundColor: AppColors.lightBackground,
),
darkTheme: ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.brimaryBlue,
    brightness: Brightness.dark,
  ),
  scaffoldBackgroundColor: AppColors.darkBackground,
),
themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: const DashboardView(),
        );
      },
    );
  }
}