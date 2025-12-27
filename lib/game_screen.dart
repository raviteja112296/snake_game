import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

enum Direction { up, down, left, right }

class _GameScreenState extends State<GameScreen> {
  bool isPaused = false;

  static const Color neonGreen = Color(0xFF00FF9C);
  static const Color neonPink = Color(0xFFFF2E63);
static const Color neonBlue = Color(0xFF08D9D6);
static const Color neonPurple = Color(0xFF6A00FF);

  static const int rowCount = 20;
  static const int colCount = 20;
  Widget controlButton(IconData icon, VoidCallback onPressed) {
  return GestureDetector(
    onTap: onPressed,
    child: Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: neonPurple, width: 2),
        boxShadow: [
          BoxShadow(
            color: neonPurple.withOpacity(0.8),
            blurRadius: 12,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Icon(
        icon,
        color: neonPurple,
        size: 36,
      ),
    ),
  );
}
void pauseGame() {
  timer?.cancel();
  setState(() {
    isPaused = true;
  });
}

void resumeGame() {
  timer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
    if (isPaused) return;

    moveSnake();
  });

  setState(() {
    isPaused = false;
  });
}


  List<int> snake = [45, 65, 85];
  int food = 100;
  Direction direction = Direction.down;
  Timer? timer;
  int score = 0;

  @override
  void initState() {
    super.initState();
    startGame();
  }

  void startGame() {
    snake = [45, 65, 85];
    direction = Direction.down;
    score = 0;
    generateFood();

    timer?.cancel();
    timer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
      moveSnake();
    });
  }

  void moveSnake() {
    setState(() {
      int newHead;

      switch (direction) {
        case Direction.down:
          newHead = snake.last + colCount;
          break;
        case Direction.up:
          newHead = snake.last - colCount;
          break;
        case Direction.left:
          newHead = snake.last - 1;
          break;
        case Direction.right:
          newHead = snake.last + 1;
          break;
      }

      // Game over conditions
      if (snake.contains(newHead) ||
          newHead < 0 ||
          newHead >= rowCount * colCount ||
          (direction == Direction.left && newHead % colCount == colCount - 1) ||
          (direction == Direction.right && newHead % colCount == 0)) {
        gameOver();
        return;
      }

      snake.add(newHead);

      if (newHead == food) {
        score += 10;
        generateFood();
      } else {
        snake.removeAt(0);
      }
    });
  }

  void generateFood() {
    final random = Random();
    food = random.nextInt(rowCount * colCount);
    while (snake.contains(food)) {
      food = random.nextInt(rowCount * colCount);
    }
  }

  void gameOver() {
    timer?.cancel();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text("Game Over"),
        content: Text("Your Score: $score"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              startGame();
            },
            child: const Text("Restart"),
          ),
        ],
      ),
    );
  }

  void changeDirection(Direction newDirection) {
    if ((direction == Direction.up && newDirection == Direction.down) ||
        (direction == Direction.down && newDirection == Direction.up) ||
        (direction == Direction.left && newDirection == Direction.right) ||
        (direction == Direction.right && newDirection == Direction.left)) {
      return;
    }
    direction = newDirection;
  }
Widget pauseButton() {
  return GestureDetector(
    onTap: () {
      if (isPaused) {
        resumeGame();
      } else {
        pauseGame();
      }
    },
    child: Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: neonBlue, width: 2),
        boxShadow: [
          BoxShadow(
            color: neonBlue.withOpacity(0.8),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Icon(
        isPaused ? Icons.play_arrow : Icons.pause,
        color: neonBlue,
        size: 30,
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
  backgroundColor: Colors.black,
  elevation: 0,
  title: Text(
    "SNAKESCORE: $score",
    style: const TextStyle(
      color: neonGreen,
      letterSpacing: 2,
      fontWeight: FontWeight.bold,
    ),
  ),
  centerTitle: true,
  actions: [
    Padding(
      padding: const EdgeInsets.only(right: 12),
      child: pauseButton(),
    ),
  ],
),

      body: Column(
  children: [
    // Game Grid
    Expanded(
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: rowCount * colCount,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: colCount,
        ),
        itemBuilder: (context, index) {
          if (snake.contains(index)) {
  return Container(
    margin: const EdgeInsets.all(1),
    decoration: BoxDecoration(
      color: neonGreen,
      boxShadow: [
        BoxShadow(
          color: neonGreen.withOpacity(0.8),
          blurRadius: 8,
          spreadRadius: 1,
        ),
      ],
      borderRadius: BorderRadius.circular(6),
    ),
  );
} else if (index == food) {
  return Container(
    margin: const EdgeInsets.all(1),
    decoration: BoxDecoration(
      color: neonPink,
      boxShadow: [
        BoxShadow(
          color: neonPink.withOpacity(0.9),
          blurRadius: 10,
          spreadRadius: 2,
        ),
      ],
      borderRadius: BorderRadius.circular(6),
    ),
  );
}
 else {
            return Container(
  margin: const EdgeInsets.all(1),
  decoration: BoxDecoration(
    color: Colors.black,
    border: Border.all(
      color: neonBlue.withOpacity(0.15),
    ),
  ),
);

          }
        },
      ),
    ),
if (isPaused)
  Container(
    color: Colors.black.withOpacity(0.7),
    child: const Center(
      child: Text(
        "PAUSED",
        style: TextStyle(
          fontSize: 28,
          color: neonPink,
          letterSpacing: 4,
        ),
      ),
    ),
  ),

    // 🎮 On-screen Controls
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          controlButton(Icons.keyboard_arrow_up, () {
            changeDirection(Direction.up);
          }),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              controlButton(Icons.keyboard_arrow_left, () {
                changeDirection(Direction.left);
              }),
              const SizedBox(width: 20),
              controlButton(Icons.keyboard_arrow_right, () {
                changeDirection(Direction.right);
              }),
            ],
          ),
          const SizedBox(height: 10),
          controlButton(Icons.keyboard_arrow_down, () {
            changeDirection(Direction.down);
          }),
        ],
      ),
    ),
  ],
),

    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }
}
