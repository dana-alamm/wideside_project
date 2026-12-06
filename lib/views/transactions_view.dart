import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spendwise_project/Cubit/expenses_cubit.dart';
import 'package:spendwise_project/Cubit/expenses_state.dart';
import 'package:spendwise_project/models/expense_model.dart';
import 'package:spendwise_project/theme/app_colors.dart';
import 'package:spendwise_project/widgets/bottom_nav_bar.dart';
import 'package:spendwise_project/widgets/expnense_card.dart';
import 'package:spendwise_project/widgets/screen_title.dart';
import 'package:spendwise_project/widgets/search_input_field.dart';

class TransactionsView extends StatefulWidget {
  const TransactionsView({super.key});

  @override
  State<TransactionsView> createState() => _TransactionsViewState();
}

class _TransactionsViewState extends State<TransactionsView> {
  int selectedIndex = 1;
  final TextEditingController _searchController = TextEditingController();
  final List<String> categories = ['All', 'Shopping', 'Food', 'Transport','Others'];
  String _selectedCategory = 'All';

  
  List<ExpenseModel> _filteredExpenses(List<ExpenseModel> expenses){
    final query=_searchController.text.trim().toLowerCase();

    return expenses.where((expense){
      final matchesCategory=
         _selectedCategory=='All'||expense.category==_selectedCategory;

     final matchesQuery=
        query.isEmpty||expense.title.toLowerCase().contains(query);
      
    return matchesQuery && matchesCategory;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered=_filteredExpenses;
    return BlocBuilder<ExpensesCubit,ExpensesState>(
      builder: (context, state) {
        final isDark=state.isDarkMode;
        final filtered = _filteredExpenses(state.expenses);
      
      return Scaffold(
        backgroundColor: isDark?AppColors.darkBackground:AppColors.lightBackground,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              
              child: BlocBuilder<ExpensesCubit,ExpensesState>(
                builder: (context, state) {
                  final filtered = _filteredExpenses(state.expenses);
                  return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    ScreenTitle(title: 'Transactions'),
                
                    const SizedBox(height: 20),
                    SearchInputField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 15,),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child:Row(
                        children: categories.map((category){
                        final isSelected=_selectedCategory==category;
                        return Padding(
                          padding: EdgeInsets.all(10),
                          child:GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedCategory=category;
                              });
                            },
                             child:Text(
                              category,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: isSelected?FontWeight.w700:FontWeight.w500,
                                color:isSelected
                                ?AppColors.brimaryBlue
                                :isDark?AppColors.darkText:Colors.black,
                              ),
                             )
                          )
                          );
                        }).toList(),
                
                        
                      ),
                    
                    ),
                    const SizedBox(height: 20,),
                    if(filtered.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top:30),
                      child:Center(
                        child:Text(
                          'No expenses found',
                          style:TextStyle(color:isDark?AppColors.darkText:
                          Colors.black45,fontSize: 15),
                
                        ),
                      ),
                
                      )
                      else
                        ...filtered.map((expense){
                          return Padding(
                            padding: const EdgeInsets.only(bottom:12),
                            child:ExpnenseCard(
                              title: expense.title, 
                              amount: expense.amount
                              ),
                            );
                        }),
                        
                  ],
                );
                },
                
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomNavBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
        ),
      );
      },
    );
  }
}
