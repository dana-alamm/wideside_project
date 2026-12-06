import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spendwise_project/Cubit/expenses_cubit.dart';
import 'package:spendwise_project/Cubit/expenses_state.dart';
import 'package:spendwise_project/models/expense_model.dart';
import 'package:spendwise_project/theme/app_colors.dart';
import 'package:spendwise_project/widgets/bottom_nav_bar.dart';
import 'package:spendwise_project/widgets/screen_title.dart';

class AddExpensesView extends StatefulWidget {
  const AddExpensesView({super.key});

  @override
  State<AddExpensesView> createState() => _AddExpensesViewState();
}

class _AddExpensesViewState extends State<AddExpensesView> {
  int selectedIndex=2;
  final _formKey=GlobalKey<FormState>();

  final _titleController=TextEditingController();
  final _amountController=TextEditingController();
  final _notesController=TextEditingController();

  final List<String> _categories=const[
    'Shopping',
    'Food',
    'Transport',
    'Others'
  ];
  String _selectedCategory='Food';
  DateTime _selectedDate=DateTime.now();

  String get _formattedDateLabel{
    final now=DateTime.now();
    final isToday=
       _selectedDate.year==now.year &&
       _selectedDate.month==now.month &&
       _selectedDate.day==now.day;

    if (isToday) return 'Today';
    final day=_selectedDate.day.toString().padLeft(2,'0');
    final month = _selectedDate.month.toString().padLeft(2, '0');
    return '$day/$month/${_selectedDate.year}';


  }

  Future<void>_pickDate()async{
    final picked=await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020), 
      lastDate: DateTime(2100)
      );
      if(picked!=null){
        setState(() {
          _selectedDate=picked;
        });
      }

  }
  void _saveExpense() {
    final isValid = _formKey.currentState?.validate() ?? false;
  if (!isValid) return;
   

    final title = _titleController.text.trim();
    final amount = double.parse(_amountController.text.trim());

    final newExpense = ExpenseModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      category: _selectedCategory,
      amount: amount,
    );

    final isAdded= context.read<ExpensesCubit>().addExpense(newExpense);

    if(!isAdded){
      final remaining=context.read<ExpensesCubit>().state.monthlyBudget;
      final FormattedRemainng=remaining==remaining.roundToDouble()
       ?'${remaining.toInt()}JOD' 
       : '${remaining.toStringAsFixed(2)} JOD';

       ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Exceeds remaining Budget! You only have $FormattedRemainng left',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape:RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          )
          )
       );
      return;
    }

   

  // Navigator.pop(context,newExpense);
  if(Navigator.canPop(context)){
    Navigator.pop(context);
  }else{
    _titleController.clear();
    _amountController.clear();
    _notesController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Expense added')),
    );
  }
  }
  @override
  void dispose(){
    _titleController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpensesCubit,ExpensesState>(
      builder: (context, state) {
        final isDark=state.isDarkMode;
        final textColor=isDark?AppColors.darkText:AppColors.lightText;
        final subTextColor=
           isDark?Colors.white:AppColors.lightSubText;
        final cardColor=isDark?AppColors.darkCard:AppColors.lightCard;
        final borderColor=
           isDark?AppColors.darkBorder:AppColors.lightBorder;
      
      return Scaffold(
        backgroundColor: isDark?AppColors.darkBackground:AppColors.lightBackground,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child:Form(
                key:_formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20,),
                    ScreenTitle(title: 'Add expense'),
                    const SizedBox(height: 20,),
                   
                   _FieldContainer(
                    label: 'Title', 
                    
                    cardColor: cardColor, 
                    borderColor: borderColor, 
                    labelColor: subTextColor,
                    child: TextFormField(
                      controller: _titleController,
                      style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: textColor,
                          ),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            hintText: 'e.g. Groceries',
                          ),
                          validator: (value) {
                            if(value==null || value.trim().isEmpty){
                              return 'Please enter a title';
                            }
                            return null;
                          },
                    ),
                    ),
                    const SizedBox(height: 12,),
                
                    _FieldContainer(
                      label: 'Amount (JOD)', 
                       cardColor: cardColor, 
                       borderColor: borderColor, 
                       labelColor: subTextColor,
                      child: TextFormField(
                        controller: _amountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        style:  TextStyle(
                          fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color:textColor,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          hintText: '0',
                        ),
                        validator: (value) {
                          if(value==null||value.trim().isEmpty){
                            return 'Please enter an amount';
                          }
                          final parsed=double.tryParse(value.trim());
                          if(parsed==null ||parsed<=0){
                            return 'Enter valid positive amount';
                          }
                          return null;
                        },
                      )
                      ),
                      const SizedBox(height: 12,),
                
                      _FieldContainer(
                        label: 'Category', 
                         cardColor: cardColor, 
                         borderColor: borderColor, 
                         labelColor: subTextColor,
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value:_selectedCategory,
                            isExpanded: true,
                            isDense: true,
                            icon: const Icon(Icons.keyboard_arrow_down),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color:textColor,
                            ),
                            items:_categories.map((category){
                            return DropdownMenuItem(
                              value:category,
                              child: Text(category),
                              );
                            }).toList(),
                            onChanged:(value) {
                              if(value!=null){
                                setState(() {
                                  _selectedCategory=value;
                                });
                              }
                            },
                          )
                          )
                        ),
                        const SizedBox(height: 12,),
                        _FieldContainer(
                        label: 'Date',
                        onTap: _pickDate,
                         cardColor: cardColor, borderColor: borderColor, labelColor: subTextColor,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _formattedDateLabel,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: textColor,
                              ),
                            ),
                            const Icon(
                              Icons.calendar_today_outlined,
                              size: 18,
                              color: Color(0xFF4A446B),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      _FieldContainer(
                        label: 'Notes (optional)',
                         cardColor: cardColor, borderColor: borderColor, labelColor: subTextColor,
                        child: TextFormField(
                          controller: _notesController,
                          maxLines: 2,
                          style:  TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: textColor,
                          ),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child:ElevatedButton(
                          onPressed: _saveExpense, 
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.brimaryBlue,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Save expense',
                            style:TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            )
                          ),
                          )
                      )
                  ],
                ),
              )
            ),
          )
          ),
          bottomNavigationBar: BottomNavBar(
            currentIndex: selectedIndex,
            onTap: (index) {
              setState(() {
                selectedIndex=index;
              });
            },),
      );
      },
    );
  }
}
class _FieldContainer extends StatelessWidget {
  final String label;
  final Widget child;
  final VoidCallback? onTap;
  final Color cardColor;
  final Color borderColor;
  final Color labelColor;

  const _FieldContainer({
    super.key, 
    required this.label,
   required this.child, 
   this.onTap,
    required this.cardColor, 
    required this.borderColor, 
    required this.labelColor,
   });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpensesCubit,ExpensesState>(
      builder: (context, state) {
        final isDark=state.isDarkMode;
      
      return GestureDetector(
      onTap: onTap,
      child: Container(
        width:double.infinity,
        padding:const EdgeInsets.symmetric(horizontal: 16,vertical: 12),
        decoration: BoxDecoration(
          //color:isDark?AppColors.darkCard:AppColors.lightCard,
          color:cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color:borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
               // color: isDark?AppColors.darkSubText   : Color(0xFF4A446B),
               color:labelColor,
              ),
            ),
            const SizedBox(height: 4,),
            child,
          ],
        ),
      ),
      );
      },
    );
  }
}