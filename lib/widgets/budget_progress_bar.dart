import 'package:flutter/material.dart';
import 'package:spendwise_project/theme/app_colors.dart';

class BudgetProgressBar extends StatelessWidget {
  final double progress;

  const BudgetProgressBar({
    super.key, 
    required this.progress
    });

  @override
  Widget build(BuildContext context) {
    final clampedProgress=progress.clamp(0.0, 1.0);

    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child:LinearProgressIndicator(
        value:clampedProgress,
        minHeight: 10,
        backgroundColor:const Color(0xFFE5E4F2),
        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.brimaryBlue),
      )
    );
  }
}