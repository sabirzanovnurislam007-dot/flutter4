import 'package:flutter/material.dart';
import 'feedback_form.dart'; // импортируем форму

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Обратная связь"),
        centerTitle: true,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "НАПИШИТЕ НАМ",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Пожалуйста, введите ваше имя и отправьте форму.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),

            // Stateful часть
            FeedbackForm(),
          ],
        ),
      ),
    );
  }
}