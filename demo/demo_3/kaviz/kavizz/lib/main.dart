import 'package:flutter/material.dart';

void main() {
  runApp(SecondApp());
}

class SecondApp extends StatefulWidget{
  @override
  SecondAppState createState(){
    return SecondAppState();
  }
}

class SecondAppState extends State<SecondApp>{
  @override
  Widget build(BuildContext context) {
    return(
      MaterialApp(home: Scaffold(
        body: Text("Hellw World!"),
      ),)
     );
  }
}