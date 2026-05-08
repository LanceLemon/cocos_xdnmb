import 'package:flutter/cupertino.dart';

import 'Input.dart';
import 'Tile.dart';
import 'game.dart';

class GamePage extends StatefulWidget {
  GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final Game _game = Game();

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 5.0,
        children: [
          for ( var guess in _game.guesses)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var letter in guess)
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 2.5, vertical: 2.5),
                    child: Tile(letter.char, letter.type),
                  )
              ],
            ),
          GuessInput(onSubmitGuess: (String guess){
            setState(() {
              _game.guess(guess);
            });
          })
        ],
      ),
    );
  }
}