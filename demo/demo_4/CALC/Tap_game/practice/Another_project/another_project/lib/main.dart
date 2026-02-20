import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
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
       home: Scaffold(
        appBar: AppBar(
          title: Text("Smart App") ,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("$num"),
              MaterialButton(
                onPressed: (){
                  setState(() {
                    num = num + 1;
                  });
                },
                child: Text("Press me"),
                color: Colors.blue,
                )
            ],
            ),
        )
     ),
    );
      
  }
}

class CustomerContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      child: Text("Hello"),
      color: Colors.green,
    );
  }
}
