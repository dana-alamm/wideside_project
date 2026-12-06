
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spendwise_project/Cubit/expenses_cubit.dart';
import 'package:spendwise_project/Cubit/expenses_state.dart';
import 'package:spendwise_project/theme/app_colors.dart';

class SearchInputField extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  const SearchInputField({
    super.key,
    required this.controller,
    this.onChanged,
  });

  @override
  State<SearchInputField> createState() => _SearchInputFieldState();
}

class _SearchInputFieldState extends State<SearchInputField> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_rebuild);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_rebuild);
    super.dispose();
  }// to avoid memory leak 

  void _rebuild() => setState(() {});

  @override
  Widget build(BuildContext context) {
   

    return BlocBuilder<ExpensesCubit,ExpensesState>(
      builder: (context, state) {
        
      final isDark=state.isDarkMode;
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color:isDark?AppColors.darkCard:   const Color(0xFFF8F7FC),
          borderRadius: BorderRadius.circular(14),
         // border: Border.all(color: const Color(0xFFEAE7F5)),
         border: Border.all(color:AppColors.brimaryBlue),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
             Text(
              'Search expenses',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isDark?AppColors.darkText:   Colors.black45,
              ),
            ),
            TextField(
              controller: widget.controller,
              onChanged: widget.onChanged,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
              decoration: InputDecoration(
                hintText: 'Search by title...',
                hintStyle: const TextStyle(
                  color:AppColors.brimaryBlue,
                  fontSize: 14,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 4),
                suffixIconConstraints: const BoxConstraints(maxHeight: 24),
                suffixIcon: widget.controller.text.isNotEmpty
                    ? GestureDetector(
                        onTap: () {
                          widget.controller.clear();
                          if (widget.onChanged != null) {
                            widget.onChanged!('');
                          }
                        },
                        child: const Icon(
                          Icons.cancel,
                          color: Colors.black38,
                          size: 18,
                        ),
                      )
                    : const Icon(
                        Icons.search,
                        color: AppColors.brimaryBlue,
                        size: 20,
                      ),
              ),
            ),
          ],
        ),
      );
      },
    );
  }
}