import 'package:flutter/material.dart';
import 'screens/add_expense_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ExpenseApp());
}

class ExpenseApp extends StatelessWidget{
  //ExpenseApp ({Key? key}) : super (key: key); // Old version
  const ExpenseApp ({super.key});//New Version (StatelessWidgetn ku ExpenseApp da ket pass aaguradhu) 
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "/" : (context) => HomeScreen(),
        "/add-expense" : (context) => AddExpenseScreen()
      },
    );
  } 
}


  

