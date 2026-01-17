import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class QuestionSummary extends StatelessWidget{
  const QuestionSummary(this.summaryData,{super.key});
    final List<Map<String, Object>> summaryData;
  @override
  Widget build (BuildContext context){
   
   return SizedBox(
    height: 500,
     child: SingleChildScrollView(
       child: Column (
        children: summaryData.map(
          (data){
            return Row (children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 60),
                child: Text(((data ['question_index'] as int) +1).toString(),
                style:GoogleFonts.acme(
                  color: Colors.white, 
                fontSize:20, 
                fontWeight: FontWeight.bold ),),
              ),
               Expanded(
                 child: Column(children: [
                  Text (data['question']as String, 
                  style:GoogleFonts.acme(
                    color: Colors.white, 
                    fontSize:20,
                    fontWeight: FontWeight.bold ),),
                  const SizedBox(height: 5,),
                  Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text ('Your Answer :',
                        style:GoogleFonts.abhayaLibre(
                          color: const Color.fromARGB(255, 255, 255, 255), 
                          fontSize:20, fontWeight: FontWeight.bold ),),
                        Text ((data['user_answer']as String),
                        style:GoogleFonts.abhayaLibre(
                          color: const Color.fromARGB(255, 255, 255, 255),
                           fontSize:20, 
                           fontWeight: FontWeight.bold, ), ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Correct Answer :',
                        style:GoogleFonts.abhayaLibre(
                          color: const Color.fromARGB(255, 255, 255, 255), 
                          fontSize:20,
                           fontWeight: FontWeight.bold ),),
                        Text (data['chosen_answer']as String,
                        style:GoogleFonts.abhayaLibre(
                          color: const Color.fromARGB(255, 1, 251, 14), 
                          fontSize:20,
                           fontWeight: FontWeight.bold ), ),
                      ],
                    ),
                  ),
                 ]),
               ),
            ],);
          },
        ).toList(),
       ),
     ),
   );
  }

}