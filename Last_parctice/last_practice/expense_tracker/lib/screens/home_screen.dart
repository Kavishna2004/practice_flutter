import 'package:expense_tracker/models/expense_model.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //floatingActionButtonLocation: FloatingActionButtonLocation.centerTop,// + button location ah kaattoradhu
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newExpense = await Navigator.pushNamed(context, "/add-expense") as ExpenseModel;
          print("NEW EXPENSE: ${newExpense.title},  ${newExpense.amount},  ${newExpense.date}");
        },
        backgroundColor: Colors.indigoAccent ,
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title:Text("Expense Tracker"),),
      body:Column(children: 
      [ExpenseCard(
        title: "Groceries", 
        date :"Feb 17th,2026", 
        amount: 250.00)//ExpenseCard(),ExpenseCard(),ExpenseCard()
      ],),
    ); 
  } 
}

class ExpenseCard extends StatelessWidget {
  final String title;
  final String date;
  final double amount;

  const ExpenseCard({required this.title, required this.date, required this.amount, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(30),
      elevation: 5,
      child:Padding(  
        padding: EdgeInsetsGeometry.all(12),
        child:Row( 
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min, 
              children: [
                Text(
                  title, 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                ),
                SizedBox(height: 5,),
                Text(
                  date, 
                  style: TextStyle(fontSize: 16, color: Colors.red[700])
                ),
            ]),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(5),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Text(
                "\$ ${amount.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),  
         ],
       ),
     ),
    );
  }
}