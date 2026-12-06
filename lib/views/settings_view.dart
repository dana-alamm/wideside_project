import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:spendwise_project/Cubit/expenses_cubit.dart'; 
import 'package:spendwise_project/Cubit/expenses_state.dart';
import 'package:spendwise_project/theme/app_colors.dart'; 
import 'package:spendwise_project/widgets/bottom_nav_bar.dart';
import 'package:spendwise_project/widgets/screen_title.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  int selectedIndex = 3;

  String _formatBudget(double budget) {
    final isWhole = budget % 1 == 0;
    final valueText = isWhole ? budget.toInt().toString() : budget.toString();
    return '$valueText JOD';
  }

  Future<void> _editBudgetDialog(double currentBudget) async {
    final controller = TextEditingController(
      text: currentBudget % 1 == 0
          ? currentBudget.toInt().toString()
          : currentBudget.toString(),
    );

    final updated = await showDialog<double>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Monthly budget'),
          content: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              suffixText: 'JOD',
              hintText: 'Enter budget',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final parsed = double.tryParse(controller.text.trim());
                if (parsed != null && parsed > 0) {
                  Navigator.pop(context, parsed);
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    if (updated != null && mounted) {
      context.read<ExpensesCubit>().updateMonthlyBudget(updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpensesCubit,ExpensesState>(
       builder: (context, state) {
         
       final isDark=state.isDarkMode;
      return Scaffold(
        backgroundColor:isDark?AppColors.darkBackground:AppColors.lightBackground,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: BlocBuilder<ExpensesCubit, ExpensesState>( 
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      ScreenTitle(title: 'Settings'),
                      const SizedBox(height: 20),
                      _SettingsCard(
                        label: 'Monthly budget',
                        value: _formatBudget(state.monthlyBudget), 
                        onTap: () => _editBudgetDialog(state.monthlyBudget), 
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color:isDark?AppColors.darkCard:   const Color(0xFFF9F8FC),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: const Color(0xFFECEAF4)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                 Text(
                                  'Appearance',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: isDark?AppColors.darkText: Color(0xFF4A446B),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  state.isDarkMode ? 'Dark mode' : 'Light mode',
                                  style:  TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: isDark?AppColors.darkText:  Color(0xFF1F1B3A),
                                  ),
                                ),
                              ],
                            ),
                            CupertinoSwitch( 
                              value: state.isDarkMode,
                              onChanged: (value) {
                                context.read<ExpensesCubit>().toggleDarkMode(value);
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'SpendWise / Version 1.0',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF3F3B5C),
                        ),
                      ),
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

class _SettingsCard extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback? onTap;
  const _SettingsCard({
    super.key,
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpensesCubit,ExpensesState>(
      builder: (context, state) {
        final isDark=state.isDarkMode;
      
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
           // color: const Color(0xFFF9F8FC),
           color:isDark?AppColors.darkCard:AppColors.lightCard,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFECEAF4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style:  TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color:isDark?Colors.white:   Color(0xFF4A446B),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style:  TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: isDark?Colors.white:   Color(0xFF1F1B3A),
                ),
              ),
            ],
          ),
        ),
      );
      },
    );
  }
}