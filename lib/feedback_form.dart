import 'package:flutter/material.dart';

class FeedbackForm extends StatefulWidget {
  const FeedbackForm({super.key});

  @override
  State<FeedbackForm> createState() => _FeedbackFormState();
}

class _FeedbackFormState extends State<FeedbackForm> {
  String name = "";
  bool isSent = false;
  final TextEditingController controller = TextEditingController();

  void sendForm() {
    if (name.trim().isEmpty) return; // проверка на пустое имя

    setState(() {
      isSent = true;
    });

    controller.clear(); // очистка поля
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: "Введите имя",
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            name = value;
          },
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: sendForm,
          child: const Text("Отправить"),
        ),
        const SizedBox(height: 12),

        if (isSent)
          Text(
            "Отправлено! Спасибо, $name",
            style: const TextStyle(
              fontSize: 16,
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
      ],
    );
  }
}