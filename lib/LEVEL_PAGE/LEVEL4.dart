
import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:color_matching/LEVEL_PAGE/LEVEL5.dart';
import 'package:color_matching/LEVEL_PAGE/LEVEL_LIST.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'LEVEL 2.dart';

class level4 extends StatefulWidget {
  const level4({super.key});

  @override
  State<level4> createState() => _level4State();
}

class _level4State extends State<level4> {

  String question = "Which two colors do mix to make Dark Red,Navy Blue and Teal color?";

  String name = 'Select two colors to mix';

  Color mixedColor = Colors.white;

  List<Color> selectedColors = [];

  int currentStep = 1;

  final player = AudioPlayer();



  int timeLeft = 30;
  Timer? timer;
  bool gameWon = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    timeLeft = 30;
    timer = Timer.periodic(Duration(seconds: 1), (Timer t) {
      if (timeLeft > 0) {
        setState(() {
          timeLeft--;
        });
      } else {
        t.cancel();
        TimeoutDialog();
      }
    });
  }

  void mixColors() {
    if (selectedColors.length == 2) {
      if (currentStep == 1) {
        if (selectedColors.contains(Colors.red) && selectedColors.contains(Colors.black)) {
          name = '🎉 Correct! Now mix for Navy Blue';
          mixedColor = Colors.red.shade900;
          currentStep = 2;
          player.play(AssetSource('win.mp3'));
        } else {
          showWrongDialog();
          name = '❌ Wrong Mix!';
          mixedColor = Colors.grey;
          player.play(AssetSource('lost.mp3'));

        }
      } else if (currentStep == 2) {
        if (selectedColors.contains(Colors.blue) && selectedColors.contains(Colors.black)) {
          name = '🎉 Correct! Now mix for Teal color';
          mixedColor = Colors.blue.shade900;
          currentStep = 3;
          player.play(AssetSource('win.mp3'));
        } else {
          showWrongDialog();
          name = '❌ Wrong Mix!';
          mixedColor = Colors.grey;
          player.play(AssetSource('lost.mp3'));

        }
      } else if (currentStep == 3) {
        if (selectedColors.contains(Colors.blue) && selectedColors.contains(Colors.green)) {
          gameWon = true;
          GameWonShowDialog();
          player.play(AssetSource('win.mp3'));
          mixedColor = Colors.teal;
          timer?.cancel();
        } else {
          showWrongDialog();
          name = '❌ Wrong Mix!';
          mixedColor = Colors.grey;
          player.play(AssetSource('lost.mp3'));

        }
      }
      selectedColors.clear();
    }
  }

  //unlockNextLevel
  Future<void> unlockNextLevel(int newLevel) async {
    final prefs = await SharedPreferences.getInstance();
    int currentMax = prefs.getInt('unlockedLevel') ?? 1;

    if (newLevel > currentMax) {
      await prefs.setInt('unlockedLevel', newLevel);
    }
  }


  void selectColor(Color color) {
    if (gameWon) return; // ✅ Disable color selection after win

    if (selectedColors.length < 2) {
      selectedColors.add(color);
      setState(() {
        mixColors();
      });
    }
  }

  void restartGame() {
    setState(() {
      mixedColor = Colors.white;
      selectedColors.clear();
      name = 'Select two colors to mix';
      gameWon = false;
      timeLeft = 30;
      timer?.cancel();
      startTimer();
    });
  }

  void GameWonShowDialog(){
    if(gameWon){
      timer?.cancel();
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('🎉 You Win!'),
          content: Text('You win game and game continue click Next!',textAlign:TextAlign.center ,),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                IconButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => level_list(),));
                  }, icon: Icon(
                  Icons.home,
                  size: 40,
                  color: Colors.black,
                ),
                ),

                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    restartGame();
                  }, icon: Icon(
                  Icons.restart_alt,
                  size: 40,
                  color: Colors.black,
                ),
                ),

                IconButton(
                  onPressed: () async {
                    await unlockNextLevel(5);
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => level5(),));
                  }, icon: Icon(
                  Icons.navigate_next,
                  size: 40,
                  color: Colors.black,
                ),
                ),
              ],
            ),

          ],
        ),
      );

    }
  }

  void showWrongDialog() {
    timer?.cancel();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('❌ Wrong Mix!'),
        content: Text('You selected the wrong color combination. Try again!',textAlign:TextAlign.center ,),
        actions: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              IconButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => level_list(),));
                }, icon: Icon(
                Icons.home,
                size: 40,
                color: Colors.black,
              ),
              ),

              IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  restartGame();
                }, icon: Icon(
                Icons.restart_alt,
                size: 40,
                color: Colors.black,
              ),
              ),

            ],
          ),

        ],
      ),
    );
  }

  void TimeoutDialog() {
    timer?.cancel();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Time Out❌!'),
        content: Text('Your Time is Over. Try again!'),
        actions: [
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                restartGame();
              },
              child: Text('Restart'),
            ),
          ),
        ],
      ),
    );
  }


  @override
  void dispose() {
    timer?.cancel();
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3A1C71), Color(0xFFD76D77), Color(0xFFFFAF7B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const SizedBox(height: 20),

              Text(
                "🎨 Color Mix Challenge 🎨",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.yellow.shade100,
                  shadows: [
                    Shadow(color: Colors.black54, offset: Offset(2, 2), blurRadius: 4)
                  ],
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Text(
                question,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Text(
                '⏳ Time Left: $timeLeft sec',
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.orangeAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                name,
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              Container(
                height: 160,
                width: 160,
                decoration: BoxDecoration(
                  color: mixedColor,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.white, width: 5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 12,
                      offset: Offset(4, 6),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    'Mixed Color',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  animatedColorButton(Colors.red),
                  animatedColorButton(Colors.blue),
                  animatedColorButton(Colors.yellow),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  animatedColorButton(Colors.green),
                  animatedColorButton(Colors.white),
                  animatedColorButton(Colors.black),

                ],
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[800],
        title: const Text("Level 4", style: TextStyle(fontSize: 22)),
        elevation: 0,
      ),
    );
  }
  Widget animatedColorButton(Color color) {
    return GestureDetector(
      onTap: () {
        selectColor(color);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 75,
        width: 75,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black45,
              blurRadius: 6,
              offset: Offset(2, 4),
            ),
          ],
          border: Border.all(color: Colors.white, width: 3),
        ),
      ),
    );
  }
}



