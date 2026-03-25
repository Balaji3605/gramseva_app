import 'package:flutter/material.dart';

class ChatbotScreen extends StatefulWidget {
  @override
  _ChatbotScreenState createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  TextEditingController controller = TextEditingController();
  List<String> messages = [];

  String getResponse(String input) {
    input = input.toLowerCase();

    if (input.contains("fever") || input.contains("జ్వరం")) {
      return "మీకు జ్వరం ఉంది. నీళ్లు తాగండి మరియు డాక్టర్‌ను సంప్రదించండి.";
    }
    if (input.contains("headache")) {
      return "తలనొప్పి ఉంది. విశ్రాంతి తీసుకోండి.";
    }
    return "దయచేసి మరింత వివరంగా చెప్పండి.";
  }

  void sendMessage() {
    if (controller.text.trim().isEmpty) return;

    String text = controller.text;

    setState(() {
      messages.add("You: $text");
      messages.add("Bot: ${getResponse(text)}");
    });

    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("సహాయకుడు"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: messages.map((m) => ListTile(title: Text(m))).toList(),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: "మెసేజ్ టైప్ చేయండి",
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.send),
                onPressed: sendMessage,
              )
            ],
          )
        ],
      ),
    );
  }
}