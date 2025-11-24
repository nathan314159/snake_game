import 'dart:async';

import 'package:flutter/material.dart';
import 'package:snake_game/food_pixel.dart';
import 'blank_pixel.dart';
import 'snake_pixel.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

enum snake_Direction { UP, DOWN, LEFT, RIGHT }

class _HomePageState extends State<HomePage> {
  // grid dimension
  int rowSize = 10;
  int totalNumberOfSquares = 100;

  // Snake Position
  List<int> snakePos = [0, 1, 2];

  var currentDirrection = snake_Direction.RIGHT;

  // Food position
  int foodPos = 56;

  // start the game
  void startGame() {
    Timer.periodic(Duration(milliseconds: 200), (timer) {
      setState(() {
        moveSnake();
      });
    });
  }

  void moveSnake() {
    switch (currentDirrection) {
      case snake_Direction.RIGHT:
      if(snakePos.last % rowSize == 9){
        snakePos.add(snakePos.last + 1 - rowSize);
      } else
        {
          snakePos.add(snakePos.last + 1);
          snakePos.removeAt(0);
        }
        break;
      case snake_Direction.LEFT:
      if (snakePos.last % rowSize == 0){
        snakePos.add(snakePos.last - 1 + rowSize);
      }
        {
          snakePos.add(snakePos.last - 1);
          snakePos.removeAt(0);
        }
        break;
      case snake_Direction.UP:
        {
          snakePos.add(snakePos.last - rowSize);
          snakePos.removeAt(0);
        }
        break;
      case snake_Direction.DOWN:
        {
          snakePos.add(snakePos.last + rowSize);
          snakePos.removeAt(0);
        }
        break;

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(child: Container()),

          Expanded(
            flex: 3,
            child: GestureDetector(
              onVerticalDragUpdate: (details) {
                if (details.delta.dy > 0 && currentDirrection != snake_Direction.UP) {
                  currentDirrection = snake_Direction.DOWN;
                } else if (details.delta.dy < 0 && currentDirrection != snake_Direction.DOWN) {
                  currentDirrection = snake_Direction.UP;
                }
              },

              onHorizontalDragUpdate: (details) {
                if (details.delta.dx > 0 && currentDirrection != snake_Direction.LEFT) {
                  currentDirrection = snake_Direction.RIGHT;
                  
                } else if (details.delta.dx < 0 && currentDirrection != snake_Direction.RIGHT) {
                  currentDirrection = snake_Direction.LEFT;
                }
              },
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: rowSize,
                ),
                itemCount: totalNumberOfSquares,
                itemBuilder: (BuildContext context, int index) {
                  if (snakePos.contains(index)) {
                    return const SnakePixel();
                  } else if (foodPos == index) {
                    return const FoodPixel();
                  } else {
                    return const BlankPixel();
                  }
                },
              ),
            ),
          ),
          Expanded(
            // child: Container(
            child: Center(
              child: MaterialButton(
                color: Colors.amber,
                onPressed: startGame,
                child: Text("Play"),
              ),
            ),
            // ),
          ),
        ],
      ),
    );
  }
}
