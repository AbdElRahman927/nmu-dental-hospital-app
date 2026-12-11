import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';
import 'package:dentist_hospital_system/screens/chat_bot/controller/chat_controller.dart';
import 'package:dentist_hospital_system/screens/chat_bot/screens/ai_chat_screen.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

/// Round floating button that opens the AI assistant for [role].
class AiChatButton extends StatelessWidget {
  const AiChatButton({super.key, required this.role, required this.userName});

  final UserRole role;
  final String userName;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (_) => AiChatScreen(
                  role: role,
                  userName: userName,
                  controller: ChatController(),
                ),
          ),
        );
      },
      backgroundColor: AppColors.primary,
      shape: const CircleBorder(),
      foregroundColor: Colors.white,
      elevation: 5,
      child: const Icon(Icons.chat_bubble_outline),
    );
  }
}
