
import 'package:flutter/material.dart';
import 'package:spendwise_project/widgets/bottom_nav_bar.dart';
import 'package:spendwise_project/widgets/budget_progress_bar.dart';
import 'package:spendwise_project/widgets/budget_summary_card.dart';
import 'package:spendwise_project/widgets/screen_title.dart';

class DashboardView extends StatefulWidget {
 
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int selectedIndex=0;
   final double monthlyBudget=1000;
  final double spent=325;
  @override
  Widget build(BuildContext context) {
  final double remaining=monthlyBudget-spent;
  final double progress=monthlyBudget==0?0:spent/monthlyBudget;
    return Scaffold(
      backgroundColor: Colors.white,
     body: SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20,),
              // Text(
              //   'Dashboard',
              //   style: TextStyle(
              //     fontSize: 30,
              //     color:Colors.black,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
              ScreenTitle(title: 'Dashboard'),
              const SizedBox(height: 10,),
        
              BudgetSummaryCard(
                monthlyBudget: monthlyBudget, 
                spent: spent, 
                remaining: remaining,
                ),
                const SizedBox(height: 19,),
                BudgetProgressBar(progress: progress),

                SizedBox(height: 10,),

                Text(
                  'Recent expenses',
                  style: TextStyle(
                    color:Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                )
            ],
          ),
          ),
      ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex=index;
          });
        },),
    );
    
  }
}