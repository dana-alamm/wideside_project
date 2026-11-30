import 'package:flutter/material.dart';

class ExpnenseCard extends StatelessWidget {
  final String title;
  final double amount;
  final VoidCallback? onTap;

  const ExpnenseCard({
    super.key, 
    required this.title, 
    required this.amount, 
    this.onTap});

  @override
  Widget build(BuildContext context) {
    final formattedAmount=amount==amount.roundToDouble()
    ? '${amount.toInt()} JOD'
    : '${amount.toStringAsFixed(2)} JOD';


    return GestureDetector( 
      onTap:onTap,
      child:Container(
        width:double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18,vertical: 14),
        decoration: BoxDecoration(
          color:const Color(0xFFF6F5FA),
          borderRadius: BorderRadius.circular(18),
        ),
        child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style:const TextStyle(
                fontSize:15,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            const  SizedBox(height: 4,),
            Text(
              formattedAmount,
              style:const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1F1B3A),
              )
            )
          ],
        )
      )

    );
  }
}