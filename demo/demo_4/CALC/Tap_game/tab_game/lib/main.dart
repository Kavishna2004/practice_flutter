import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: MainPage()
  ));
}

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Main Page"),
      ),
      body: MaterialButton(
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(
            builder: (context) => SecondPage("Hello World!", "hiiiii")));
        },
        color: Colors.blue,
        child: Text("Go to second page"),
        ));
  }
}

class SecondPage extends StatefulWidget{
  String label = "";
  String valueTwo = "";

  SecondPage(this.label, this.valueTwo);

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
     return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text("Second page"),
      ),
      body: Center(
        child: Column(
          children: [
            Text(widget.label),
            Text(widget.valueTwo ),

            MaterialButton(
              color: Colors.green,
              onPressed: (){
                Navigator.pop(context);
              },
              child: Text("Go Back (POP)"),)
          ],
        ), 
      ),
     );
  }
}
