import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: MainPage(),
  ));
}

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.blueAccent,
            height: MediaQuery.of(context).size.height/2,
            width:  double.infinity,
            child:Center(
              child: MaterialButton(
              onPressed: (){
                Navigator.push(context,
                 MaterialPageRoute(builder:(context)=> GamePage()));
              },
              child: Text("Start"),
              color: Colors.white,
              shape: CircleBorder(),
              minWidth: 100,
              height: 100,
              ),
            )
            
          ),

          Container(
            color: Colors.redAccent,
            height:  MediaQuery.of(context).size.height/2,
            width: double.infinity,
            child: Center(
              child: MaterialButton(
              onPressed: (){ 
                Navigator.push(context,
                 MaterialPageRoute(builder:(context)=> GamePage()));
              },
              child: Text("Start"),
              color: Colors.white,
              shape: CircleBorder(),
              minWidth: 100,
              height: 100,
              ),
            )
          )
        ],
      ),
    );
  }
 
}

class GamePage extends StatefulWidget{

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  double blueCardHeight = 0;
  double redCardHeight = 0;

  int playerAScore = 0;
  int playerBScore = 0;
  
  bool initialized = false;

  @override
  Widget build(BuildContext context) {

    if (initialized == false){
      blueCardHeight = MediaQuery.of(context).size.height /2;
      redCardHeight = MediaQuery.of(context).size.height /2;

      initialized = true;
    }
    
    return Scaffold(
      body: Column(
        children: [
          MaterialButton(
            //Score ah increse panra button
            onPressed: (){
              print(blueCardHeight);

              setState((){
                blueCardHeight = blueCardHeight +30;
                redCardHeight = redCardHeight - 30;

                playerBScore = playerBScore + 5;
              });

              //over flow ah poradha error adikkamal fixed panradhu..
              double screenHeight = MediaQuery.of(context).size.height;
              double winningHeight =  MediaQuery.of(context).size.height - 60;

              print(redCardHeight);
              print(winningHeight);

              if (blueCardHeight > winningHeight){
                Navigator.push(context,
                 MaterialPageRoute(builder: (context) => ResultPage(playerBScore, "B")));
              }

            },
            padding: EdgeInsets.zero,
            child: Container(
              width: double.infinity,
              height: blueCardHeight,
              color: Colors.blueAccent,
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Player B",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),),
                    Text(
                      playerBScore.toString(),
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    
                ],
              ),
            ),
          ),
          MaterialButton(
            //score ah increse panra button
            onPressed: (){
              print(redCardHeight);

              setState((){
                redCardHeight = redCardHeight +30;
                blueCardHeight = blueCardHeight - 30;

                playerAScore = playerAScore + 5;
              });

              //over flow ah poradha error adikkamal fixed panradhu..
              double winningHeight = MediaQuery.of(context).size.height - 60;

              print(blueCardHeight);
              print(winningHeight);

              if (blueCardHeight > winningHeight){
                Navigator.push(context,
                 MaterialPageRoute(builder: (context) => ResultPage(playerAScore, "A")));
              }

            },
            padding: EdgeInsets.zero,
            child: Container(
              width: double.infinity,
              height: redCardHeight,
              color: Colors.redAccent,
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [Expanded(
                    child: Text(
                      "Player A",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),),
                    Text(
                    playerAScore.toString(),
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          )
        ],
        
      ),
    );
  }
}

class ResultPage extends StatelessWidget{

  int score = 0;
  String player = "";

  //consector
  ResultPage(this.score, this.player);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: player == "A" ? Colors.redAccent : Colors.blueAccent ,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              score.toString(), 
              style: TextStyle(fontSize: 60,fontWeight: FontWeight.bold),
            ),
            Text(
              player == "A" ? "PLAYER A WON" : "PLAYER B WON" ,
              style: TextStyle(fontSize: 35),
            ),
            MaterialButton(
              onPressed: (){
                Navigator.pop(context);
                Navigator.pop(context);
              },
              color: Colors.white,
              child: Text("Restart Game"),
            )
          ],
        ),
      ),
    );
  }
}
