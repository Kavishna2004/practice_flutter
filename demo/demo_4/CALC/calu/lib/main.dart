 import 'package:flutter/material.dart';

void main() {
  runApp( MainApp());
}

class MainApp extends StatefulWidget {
  MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  double size = 0; 

  String inputValue ="";
  String calculateValue = "";
  String operator = "";

  @override
  Widget build(BuildContext context) {
    size : MediaQuery.of(context).size.width/5;

    return  MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            Container(
              alignment: Alignment.bottomRight,
              child:Text(
                inputValue, 
                style: TextStyle(color: Colors.white, fontSize: 90),
                ),
            ),
            Column(
              
              children: [
                Row(
                  children: [
                    caluButton("7", Colors.white38),
                    caluButton("8", Colors.white38),
                    caluButton("9",Colors.white38),
                    caluButton("/",Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    caluButton("4", Colors.white38),
                    caluButton("5", Colors.white38),
                    caluButton("6",Colors.white38),
                    caluButton("*",Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    caluButton("1", Colors.white38),
                    caluButton("2", Colors.white38),
                    caluButton("3",Colors.white38),
                    caluButton("-",Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    caluButton("0", Colors.white38),
                    caluButton(".", Colors.white38),
                    caluButton("=",Colors.white38),
                    caluButton("+",Colors.orange),
                  ],
                ),
              ],
            ),
            caluButton("Clear",Colors.black)
          ],
        ),
        ),
    );
  }

  Widget caluButton(String text, Color bgColor){
    return InkWell(
      onTap: (){
        if (text == "Clear"){
          setState(() {
             inputValue = "";
             calculateValue = "";
             operator = "";
          });
        } else if (text == "*" || text == "-" || text == "+" || text == "/"){
          setState(() {
            calculateValue = inputValue;
            inputValue = "";

            operator = text;
          });
        }else if ( text == "+" ) {
          setState(() {
            double calc = double.parse(calculateValue); 
            double input = double.parse(inputValue);

            if (operator == "+"){
              inputValue = (calc + input).toString();
            }else if (operator == "-"){
              inputValue = (calc - input).toString();
            }else if (operator == "*"){
              inputValue = (calc * input).toString();
            }else if (operator == "/"){
              inputValue = (calc / input).toString();
            }
          });
          

        }else {
          setState(() {
            inputValue = inputValue +  text;
          });
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(100),
        ),
        margin: EdgeInsets.all(10),
        height: size, 
        width: size,
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 30)
        ),
      ),
    );            
  }
}
