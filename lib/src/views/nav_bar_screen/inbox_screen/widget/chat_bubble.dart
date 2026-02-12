import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';

class ChatBubble extends StatelessWidget {
  final bool isMe;
  final String message;
  final String time;

  const ChatBubble({
    super.key,
    required this.isMe,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment:
          isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 👤 AVATAR (LEFT)
            if (!isMe) _avatar(),

            /// 💬 MESSAGE
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              padding: const EdgeInsets.all(12),
              constraints: const BoxConstraints(maxWidth: 260),
              decoration: BoxDecoration(
                color: isMe
                    ? Colors.white.withOpacity(0.08)
                    : Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: CustomTextWidget(
                text: message,
                fontSize: 13,
                color: isMe ? Colors.white : Colors.black,
              ),
            ),

            /// 👤 AVATAR (RIGHT)
            if (isMe) _avatar(),
          ],
        ),

        /// ⏰ TIME
        Padding(
          padding: EdgeInsets.only(
            left: isMe ? 0 : 42,
            right: isMe ? 42 : 0,
            bottom: 14,
          ),
          child: CustomTextWidget(
            text: time,
            fontSize: 10,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _avatar() {
    return CircleAvatar(
      radius: 14,
      backgroundImage: AssetImage(AppImages.userImage3),
    );
  }
}
