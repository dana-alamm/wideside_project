import 'package:flutter/material.dart';
import 'package:spendwise_project/theme/app_colors.dart';
import 'package:spendwise_project/views/dashboard_view.dart';
import 'package:spendwise_project/views/transactions_view.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>onTap;
  const BottomNavBar({super.key, required this.currentIndex,  required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 95,
     decoration: BoxDecoration(
      color:Colors.white,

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
        },
        elevation: 0,
        backgroundColor: Colors.transparent,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.brimaryBlue,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items:[
          BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.payment),label:'Expenses'),
          BottomNavigationBarItem(icon: Icon(Icons.settings),label: 'Settings'),
        ]
        )
      ),
    );
  }
}