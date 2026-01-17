import'package:flutter/material.dart';
import 'package:adv_basics/start_screen.dart';
import 'package:adv_basics/questions_screen.dart';
import 'package:adv_basics/data/questions.dart';
import 'package:adv_basics/results_screen.dart';
 class Quiz extends StatefulWidget{
  const Quiz ({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
 }
  class _QuizState extends State<Quiz>{
    List<String>selectedAnswers = []; 
    var activeScreen = 'start-screen';
 
    void  switchScreen(){
      setState((){
        activeScreen = 'question-screen';
      });
    }
    void chooseAnswer (String answer){
      selectedAnswers.add(answer);
      if (selectedAnswers.length == questions.length){
        setState(() {
     
          activeScreen =  'results-screen';
        });
    }
    }
    void restartQuiz (){
      setState((){
        selectedAnswers =[];
        activeScreen = 'question-screen';
      });
    }
    @override
    Widget build (context){
      Widget screenWidget = StartScreen(switchScreen);
      if (activeScreen == 'question-screen'){
        screenWidget = QuestionScreen(
          onSelectAnswer:chooseAnswer,

          );
      }
      if (activeScreen == 'results-screen'){
        screenWidget = ResultsScreen(chosenAnswer: selectedAnswers, onRestart: restartQuiz,);
      }
      return  MaterialApp(
      home: Scaffold(
 
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 25, 1, 66),
                const Color.fromARGB(255, 146, 76, 226),
                const Color.fromARGB(255, 151, 160, 213),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child :screenWidget,
        ),
      ),
    );
    }
  }