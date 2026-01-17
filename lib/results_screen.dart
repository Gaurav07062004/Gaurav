import 'package:adv_basics/data/questions.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/questions_summary.dart';
import 'package:google_fonts/google_fonts.dart';


class ResultsScreen extends StatelessWidget{

const ResultsScreen ({super.key, required this.chosenAnswer, required this.onRestart});
final List<String>chosenAnswer;
final VoidCallback onRestart;
List<Map<String, Object>> get summaryData{
  final List<Map<String, Object>> summary = [];
  for (var i=0; i< chosenAnswer.length; i++){
    summary.add({
      'question_index': i,
      'question': questions[i].text,
      'chosen_answer':questions[i].answers[0],
      'user_answer': chosenAnswer[i],
    });
  }

  return summary;

}
  @override
  Widget build (BuildContext context){
    final numTotalQuestions = questions.length;
    final numCorrectQuestions = summaryData.where((data){
      return data['chosen_answer'] == data['user_answer'];
    }).length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
      child: Column(
        
        children:[
         Padding(
           padding: const EdgeInsets.only(left: 16),
           child: Text ('You have answered $numCorrectQuestions out of $numTotalQuestions questions correctly!', 
           style:GoogleFonts.acme(
            color: Colors.white, 
            fontSize:24,
             fontWeight: FontWeight.bold ),),
         ),
         const SizedBox(height: 30),
          QuestionSummary(summaryData),  
         const SizedBox(height: 30),
          TextButton(onPressed:onRestart, 
          child: Text('Restart Quiz!'))
        ],
      ),
    )
    );
}
}