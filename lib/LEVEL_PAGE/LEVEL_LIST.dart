import 'package:color_matching/LEVEL_PAGE/LEVEL10.dart';
import 'package:color_matching/LEVEL_PAGE/LEVEL3.dart';
import 'package:color_matching/LEVEL_PAGE/LEVEL4.dart';
import 'package:color_matching/LEVEL_PAGE/LEVEL5.dart';
import 'package:color_matching/LEVEL_PAGE/LEVEL6.dart';
import 'package:color_matching/LEVEL_PAGE/LEVEL7.dart';
import 'package:color_matching/LEVEL_PAGE/LEVEL8.dart';
import 'package:color_matching/LEVEL_PAGE/LEVEL9.dart';
import 'package:flutter/material.dart';
import 'package:color_matching/LEVEL_PAGE/LEVEL%201.dart';
import 'package:color_matching/LEVEL_PAGE/LEVEL%202.dart';
import 'package:shared_preferences/shared_preferences.dart';

class level_list  extends StatefulWidget {
  level_list ({super.key});

  @override
  State<level_list> createState() => _level_listState();
}

class _level_listState extends State<level_list> {
   int maxUnlockedLevel = 1;

   @override
   void initState() {
     super.initState();
     loadUnlockedLevel();
   }

   // level unlock
   Future<void> loadUnlockedLevel() async {
     final prefs = await SharedPreferences.getInstance();
     setState(() {
       maxUnlockedLevel = prefs.getInt('unlockedLevel') ?? 1;
     });
   }


   void navigateToLevel(BuildContext context, int level) {

    if (level == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => level1_page()),
      );
    } else if (level == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => level2()),
      );
    }  else if (level == 3) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => level3()),
      );
    }  else if (level == 4) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => level4()),
      );
    }  else if (level == 5) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => level5()),
      );
    }  else if (level == 6) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => level6()),
      );
    }  else if (level == 7) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => level7()),
      );
    }  else if (level == 8) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => level8()),
      );
    }  else if (level == 9) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => level9()),
      );
    }  else if (level == 10) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => level10()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Level $level coming soon!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1D2671), Color(0xFFC33764)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                "🎮 Select Your Level",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 30),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      for (int row = 0; row < 4; row++) _buildButtonRow(context, row),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Build each row of buttons
  Widget _buildButtonRow(BuildContext context, int row) {
    int startLevel = row * 3 + 1;
    List<int> levels = List.generate(3, (index) => startLevel + index);
    if (startLevel > 10) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (int level in levels)
            if (level <= 10)
              _buildAnimatedButton(context, level),
        ],
      ),
    );
  }

  // Animated button widget with lock check
  Widget _buildAnimatedButton(BuildContext context, int level) {
    bool isUnlocked = level <= maxUnlockedLevel;

    return GestureDetector(
      onTap: () {
        if (isUnlocked) {
          _onButtonTap(context, level);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("🔒 Level $level is locked!")),
          );
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        height: 75,
        width: 75,
        decoration: BoxDecoration(
          color: isUnlocked ? Colors.white.withOpacity(0.9) : Colors.grey[400],
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(3, 5),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: isUnlocked
            ? Text(
          "L$level",
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        )
            : const Icon(
          Icons.lock,
          size: 30,
          color: Colors.white,
        ),
      ),
    );
  }

  void _onButtonTap(BuildContext context, int level) {
    navigateToLevel(context, level);
  }
}
