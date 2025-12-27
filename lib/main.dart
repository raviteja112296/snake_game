
import 'package:flutter/material.dart';
import 'package:snake_game/game_screen.dart';

void main() {
  runApp(const SnakeGame());
}

class SnakeGame extends StatelessWidget {
  const SnakeGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
  fontFamily: 'PressStart2P',
  scaffoldBackgroundColor: Colors.black,
),

      debugShowCheckedModeBanner: false,
      home: const GameScreen(),
    );
  }
}

