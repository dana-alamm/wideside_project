import 'dart:async';

import 'package:flutter/material.dart';
import 'package:spendwise_project/widgets/screen_title.dart';
import 'package:spendwise_project/widgets/search_input_field.dart';

class TransactionsView extends StatefulWidget {
  const TransactionsView({super.key});

  @override
  State<TransactionsView> createState() => _TransactionsViewState();
}

class _TransactionsViewState extends State<TransactionsView> {
  final TextEditingController _searchController=TextEditingController();
  @override
  void dispose(){
    _searchController.dispose();
  super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.white,
     body: SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20,),
             ScreenTitle(title: 'Transactions'),

            const SizedBox(height: 20,),
    SearchInputField(
  controller: _searchController,
  onChanged: (value) {
    setState(() {});
  },
),
            ],
          ),
        ),
      )
      ),
    );
  }
}