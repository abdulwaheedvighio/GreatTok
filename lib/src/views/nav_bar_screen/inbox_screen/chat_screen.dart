import 'package:flutter/material.dart';
import 'package:great_oak/src/models/chat_model.dart';
import 'package:great_oak/src/views/nav_bar_screen/inbox_screen/widget/chat_bubble.dart';
import 'package:great_oak/src/widget/custom_app_bar.dart';
import 'package:iconsax/iconsax.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<ChatMessage> _messages = [
    ChatMessage(
      message: "Hi, your content is beautiful",
      time: "09:00",
      isMe: false,
    ),
  ];

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    final message = ChatMessage(
      message: _controller.text.trim(),
      time: _currentTime(),
      isMe: true,
    );

    setState(() {
      _messages.add(message);
    });

    _controller.clear();

    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  String _currentTime() {
    final now = TimeOfDay.now();
    return "${now.hour}:${now.minute.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: CustomAppBar(title: "Stevano Clirover"),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return ChatBubble(
                  isMe: msg.isMe,
                  message: msg.message,
                  time: msg.time,
                );
              },
            ),
          ),
          _chatInputField(),
        ],
      ),
    );
  }

  /// 🔹 APP BAR
  PreferredSizeWidget _chatAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.black,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Iconsax.arrow_circle_left, size: 25),
        onPressed: () => Navigator.pop(context),
      ),
      title: const CustomTextWidget(
        text: "Stevano Clirover",
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      centerTitle: true,
    );
  }

  /// 🔹 CHAT INPUT (FUNCTIONAL)
  Widget _chatInputField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(1.5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryPink,
                    AppColors.primaryBlue,
                  ],
                ),
              ),
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.emoji_emotions_outlined,
                        size: 20, color: Colors.white),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: "Type something...",
                          hintStyle: TextStyle(color: Colors.white70),
                          border: InputBorder.none,
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                    const Icon(Icons.attachment_sharp,
                        size: 20, color: Colors.white),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),

          /// SEND BUTTON
          GestureDetector(
            onTap: _sendMessage,
            child: Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryPink,
                    AppColors.primaryBlue,
                  ],
                ),
              ),
              child: const Icon(Icons.send, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
