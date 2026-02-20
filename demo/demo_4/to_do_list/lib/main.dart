import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  String displayText = "No Text Data";

  List<String> taskList = [
    "Task 01",
    "Task 02",
    "Task 03",
    "Task 04",
    "Task 05"
  ];

  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Todo list App"),
          backgroundColor: Colors.blue,
          centerTitle: false,
        ),
        body: Column(
          children: [

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    child:TextField(
                      controller: textEditingController ,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text("Enter a task"),
                      ),
                    )
                  ),
                ),
                MaterialButton(
                  color:Colors.white, 
                  height: 50,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)
                  ),
                  onPressed:() {
                    setState(() {
                      //displayText = textEditingController.text;
                      taskList.add(textEditingController.text);
                      textEditingController.clear();
                    });
                  },
                 child: Text("Add"),
            )
            ],
          ),

          
          Flexible(
            child: ListView.builder(
              itemCount: taskList.length,
              itemBuilder: (context, index){
                return Row(
              children: [
                Expanded(
                  child: Container(
                    padding:EdgeInsets.all(10) ,
                    child: Text(taskList[index]),
                  ),
                ),
                MaterialButton(
                  child: Icon(Icons.delete,
                  color: Colors.red,),
                  onPressed: (){
                    setState(() {
                      taskList.removeAt(index);
                    });
                    
                  }
                )
              ]);
              },
            ),
          ),
            
          ],
        ),
        ),
      );
  }
}
