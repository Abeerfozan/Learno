import 'package:flutter/material.dart';
import '../models/enums.dart';

enum ChatMode { voice, text }

class ChatMessage {
  final String text;
  final bool isUser;

  ChatMessage({
    required this.text,
    required this.isUser,
  });
}

class ChatScreen extends StatefulWidget {
  final Grade grade;
  final Subject subject;
  final String topic;

  const ChatScreen({
    super.key,
    required this.grade,
    required this.subject,
    required this.topic,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  ChatMode mode = ChatMode.voice;
  final TextEditingController _textController = TextEditingController();

  final List<ChatMessage> messages = [];

  double micOffsetY = -50;

  final List<String> autoReplies = [
    'Please be patient, the app is under development. 🌟',
    'Learno is working hard to be smarter soon! 🦊',
    'We are preparing a fun learning experience. ⏳',
    'Smart chat is coming in the next phase. 🚀',
    'Thanks for waiting, learning will be fun! 😊',
  ];

  void _sendFakeReply(String userText) {
    setState(() {
      messages.add(ChatMessage(text: userText, isUser: true));
      _textController.clear();
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() {
        messages.add(
          ChatMessage(
            text: autoReplies[
            DateTime.now().millisecondsSinceEpoch % autoReplies.length],
            isUser: false,
          ),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final maxBubbleWidth = MediaQuery.of(context).size.width * 0.7;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: Colors.white, size: 26),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Learno Chat',
          style: TextStyle(
            fontFamily: 'Recoleta',
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFFFF8D00),
        elevation: 1,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/chat_background.png',
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_gradeText()} · ${_subjectText()} · ${widget.topic}',
                      style: const TextStyle(
                        fontFamily: 'Recoleta',
                        fontSize: 13,
                        color: Color(0xFF44200B),
                      ),
                    ),
                  ),

                  const SizedBox(height: 1),

                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        mode = mode == ChatMode.voice
                            ? ChatMode.text
                            : ChatMode.voice;
                      });
                    },
                    icon: Icon(
                      mode == ChatMode.voice ? Icons.edit : Icons.mic,
                      color: Colors.white,
                    ),
                    label: Text(
                      mode == ChatMode.voice
                          ? 'Switch to Text Chat'
                          : 'Switch to Voice Chat',
                      style: const TextStyle(
                        fontFamily: 'Recoleta',
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 1),

                  Expanded(
                    child: mode == ChatMode.voice
                        ? _buildVoiceUI()
                        : _buildTextUI(maxBubbleWidth),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVoiceUI() {
    return Center(
      child: Transform.translate(
        offset: Offset(0, micOffsetY),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFF8D00),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF8D00).withOpacity(0.35),
                    blurRadius: 20,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: const Icon(
                Icons.mic,
                size: 60,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Press and talk to Learno！',
              style: TextStyle(
                fontFamily: 'Recoleta',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF44200B),
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'I am listening 👂',
              style: TextStyle(
                fontFamily: 'Recoleta',
                fontSize: 18,
                color: Color(0xFF44200B),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextUI(double maxBubbleWidth) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final msg = messages[index];

              if (msg.isUser) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints:
                    BoxConstraints(maxWidth: maxBubbleWidth),
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 13),
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFB876),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        msg.text,
                        softWrap: true,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF44200B),
                        ),
                      ),
                    ),
                  ),
                );
              }

              return Align(
                alignment: Alignment.centerRight,
                child: ConstrainedBox(
                  constraints:
                  BoxConstraints(maxWidth: maxBubbleWidth),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 15),
                        padding: const EdgeInsets.symmetric(
                            vertical: 15, horizontal: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFEDDC),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Text(
                          msg.text,
                          softWrap: true,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF44200B),
                          ),
                        ),
                      ),
                      Positioned(
                        top: -5,
                        left: 3,
                        child: Image.asset(
                          'assets/images/learno_responce.png',
                          width: 36,
                          height: 36,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 8),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _textController,
                  decoration: const InputDecoration(
                    hintText: ' Type your message to Learno!',
                    border: InputBorder.none,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send,
                    color: Color(0xFFFF8D00)),
                onPressed: () {
                  final text = _textController.text.trim();
                  if (text.isNotEmpty) {
                    _sendFakeReply(text);
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _gradeText() {
    switch (widget.grade) {
      case Grade.kindergarten:
        return 'Kindergarten';
      case Grade.first:
        return 'First Grade';
      case Grade.second:
        return 'Second Grade';
      case Grade.third:
        return 'Third Grade';
      case Grade.fourth:
        return 'Fourth Grade';
    }
  }

  String _subjectText() {
    switch (widget.subject) {
      case Subject.math:
        return 'Math';
      case Subject.science:
        return 'Science';
      case Subject.english:
        return 'English';
      case Subject.arabic:
        return 'Arabic';
      case Subject.stories:
        return 'Stories';
    }
  }
}
