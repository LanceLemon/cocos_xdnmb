import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GuessInput extends StatelessWidget {
  GuessInput({super.key, required this.onSubmitGuess});

  final void Function(String) onSubmitGuess;
  final TextEditingController _textEditingController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  void _onSubmit() {
    onSubmitGuess(_textEditingController.text);
    _textEditingController.clear();
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    // You'll build the UI in the next steps.
    return Row(
      children: [
        Expanded(child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            maxLength: 5,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(35))
              )
            ),
            controller: _textEditingController,
            autofocus: true,
            focusNode: _focusNode,
            onSubmitted: (_) { // NEW
              _onSubmit();
            }
          ),
        ),),
        IconButton(
          padding: EdgeInsets.zero,
          icon: Icon(Icons.arrow_circle_up),
          onPressed: (){
           _onSubmit();
          },
        ),

      ],
    ); // Placeholder
  }
}
