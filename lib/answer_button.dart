import 'package:flutter/material.dart';
class AnswerButton extends StatelessWidget {
const AnswerButton({super.key,required this.answerText,required this.onTap});
  final String answerText; 
  final void Function() onTap; 
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: ElevatedButton(
                onPressed: 
                onTap,
                style: ElevatedButton.styleFrom(
                  minimumSize: Size.fromHeight(60),
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 20,
      
                  ),
                  backgroundColor: const Color.fromARGB(255, 51, 23, 96),
                  foregroundColor: Colors.white,// text color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                 
                  ),
                 
          
                ),
                child: Text (answerText, textAlign:TextAlign.center,),
              ),
    );
  }
    
}