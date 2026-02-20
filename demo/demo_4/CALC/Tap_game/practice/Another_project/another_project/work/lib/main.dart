import 'package:flutter/material.dart';

void main() {
  runApp (MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int num = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home : Scaffold(
        appBar: AppBar(
          title: Text("Smart App"),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("$num"),
              MaterialButton(onPressed: (){
                setState(() {
                  num = num + 1;
                });
              },
              child: Text('press me'),
              color: Colors.blue,),
              CustomerContainer(),
              CustomerContainer(),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomerContainer extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      height: 100,
      width: 100,
      child: Center(
        child: Text("Hello"),
      ),
    );
  }

} 