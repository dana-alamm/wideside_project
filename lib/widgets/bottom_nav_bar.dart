import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spendwise_project/Cubit/expenses_cubit.dart';
import 'package:spendwise_project/Cubit/expenses_state.dart';
import 'package:spendwise_project/theme/app_colors.dart';
import 'package:spendwise_project/views/add_expenses_view.dart';
import 'package:spendwise_project/views/dashboard_view.dart';
import 'package:spendwise_project/views/settings_view.dart';
import 'package:spendwise_project/views/transactions_view.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>onTap;
  const BottomNavBar({super.key, required this.currentIndex,  required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpensesCubit,ExpensesState>(
      builder: (context, state) {
        final isDark=state.isDarkMode;
        final barColor=isDark?AppColors.darkBackground:AppColors.lightBackground;
        final borderColor=isDark 
           ? AppColors.darkBorder
           :AppColors.lightBorder;

     
      return Container(
        height: 95,
       decoration: BoxDecoration(
        color:barColor,
        border: Border(
          top:BorderSide(color:borderColor,width:1),
        ),
      
       ),
       child: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          canvasColor: Colors.transparent,
        ), 
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            if(index==currentIndex)return;
            if(index==0){
              Navigator.pushAndRemoveUntil(
                context, 
                MaterialPageRoute(builder: (context)=>DashboardView()), 
                (route)=>false);
            }
            else if(index==1){
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context)=>TransactionsView()), 
                (route)=>false);
            }
            else if(index==2){
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context)=>AddExpensesView()), 
                );
                return;
            }
            else if(index==3){
              Navigator.pushAndRemoveUntil(
                context, 
                MaterialPageRoute(builder: (context)=>SettingsView()), 
                (route)=>false);
            }
          },
          elevation: 0,
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.brimaryBlue,
          unselectedItemColor: Colors.grey,
          iconSize: 24,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          items:[
            BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.payment),label:'Expenses'),
            BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined,),label:'Add ' ),
            BottomNavigationBarItem(icon: Icon(Icons.settings),label: 'Settings'),
          ]
          )
        ),
      );
      },
    );
  }
}