import 'package:flutter/material.dart';

void main() {
  runApp(SecondApp());
}

// class MainApp extends StatelessWidget {

//   String displaytext = "Kaviz"; 
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text("Change Hi to Bye"),),
//         body: Column(
//           children: [
//             Text(displaytext),
//             MaterialButton(
//               onPressed:(){
//                 print(displaytext);
//                 displaytext = "Bye!";
//                 print(displaytext);
//               },
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// class SecondApp extends StatefulWidget{
//   @override
//   State<StatefulWidget>createState(){
//     return SecondAppState();
//   }
// }

// class SecondAppState extends State<SecondApp>{
//   String displaytext = "Kaviz";

//   @override
//   Widget build (BuildContext context){
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text("Change Hi to Bye"),),
//         body: Column(
//           children: [
//             Text(displaytext),
//             MaterialButton(
//               onPressed: (){
//                 setState(() {
//                   displaytext = "Bye";
//                 });
//               },
//               child:Text("Click")
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

class SecondApp extends StatefulWidget{
  @override
  State<StatefulWidget>createState(){
    return SecondAppState();
  }
}

class SecondAppState extends State<SecondApp>{

  List<String> fr = ["Apple", "Mango", "Orange"];

  @override
  Widget build (BuildContext context){
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("ListView Builder"),),
        body: ListView.builder(
          itemCount: fr.length,
          itemBuilder: (context,index){
            return Text(fr[index]);
          }
          )
        ),
      );
    
  }
}
