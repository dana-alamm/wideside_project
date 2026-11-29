import 'package:flutter/material.dart';
import 'package:spendwise_project/theme/app_colors.dart';

class BudgetSummaryCard extends StatelessWidget {
  final double monthlyBudget;
  final double spent;
  final double remaining;
  const BudgetSummaryCard({
    super.key, 
    required this.monthlyBudget, 
    required this.spent,
     required this.remaining});

  @override
  Widget build(BuildContext context) {
    return Container(
     width:double.infinity,
     padding: const EdgeInsets.all(20),
     decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color:AppColors.brimaryBlue,
     ),
     child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Monthly budget',
          style: TextStyle(
            color:Colors.white,
            fontSize: 20,

          ),
          
        ),
       // const SizedBox(height: 7,),
        Text(
          //'1,000 JOD',
          '${monthlyBudget.toStringAsFixed(0)} JOD',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color:Colors.white,
            fontSize: 50,
          ),
        ),
        Text(
          '${spent.toStringAsFixed(0)} spent / ${remaining.toStringAsFixed(0)} remaining',
          style: const TextStyle(color:Colors.white,fontSize: 20),
        )

      ],
     ),
    );
  }
}