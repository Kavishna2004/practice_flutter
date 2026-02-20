import 'package:flutter/material.dart';


void main(){
  runApp(const MainApp());
}

class MainApp extends StatelessWidget{
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
      return MaterialApp(
         home: Scaffold( 
          body: Center(
            child: Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.blue,
              ),
              alignment: Alignment.center,
              child: Container(
                height: 130,
                width: 130,
                decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(20),
                 color: Colors.red,
              ),
              alignment: Alignment.center,
              child:Text("Hello World!") ,
              ),
            ),
          ),
        )

      );
  }
}

 