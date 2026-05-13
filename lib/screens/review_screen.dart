import 'package:flutter/material.dart';
import '../data/question_data.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Review Answers',
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: questions.length,

        itemBuilder: (context, index) {

          final question = questions[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(18),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),

              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  'Q${index + 1}. ${question.question}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ...List.generate(
                  question.options.length,
                      (optionIndex) {

                    bool isCorrect =
                        optionIndex == question.answerIndex;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        color: isCorrect
                            ? Colors.green.shade100
                            : Colors.grey.shade200,

                        borderRadius: BorderRadius.circular(14),

                        border: Border.all(
                          color: isCorrect
                              ? Colors.green
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),

                      child: Row(
                        children: [

                          Icon(
                            isCorrect
                                ? Icons.check_circle
                                : Icons.circle_outlined,

                            color: isCorrect
                                ? Colors.green
                                : Colors.grey,
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Text(
                              question.options[optionIndex],
                              style: TextStyle(
                                fontSize: 16,
                                color: isCorrect
                                    ? Colors.green.shade900
                                    : Colors.black87,
                                fontWeight: isCorrect
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}