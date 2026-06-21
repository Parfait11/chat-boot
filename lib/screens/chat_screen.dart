import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import '../controllers/chat_controller.dart';
import '../controllers/auth_controller.dart';
import 'history_screen.dart';
import 'login_screen.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatController chatController = Get.put(ChatController());
  final AuthController authController = Get.find();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (chatController.conversations.isEmpty) {
        chatController.createNewConversation();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(
              chatController.currentConversation.value?.title ?? 'ChatBot AI',
              style: const TextStyle(color: Colors.white),
            )),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Get.to(() => HistoryScreen()),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authController.logout();
              Get.offAll(() => LoginScreen());
            },
          ),
        ],
      ),
      body: Obx(() {
        return Column(
          children: [
            if (chatController.isLoading.value) const LinearProgressIndicator(),
            Expanded(
              child: DashChat(
                currentUser: ChatUser(
                  id: authController.userId.value.isNotEmpty
                      ? authController.userId.value
                      : 'user_${DateTime.now().millisecondsSinceEpoch}',
                  firstName: authController.username.value.isNotEmpty
                      ? authController.username.value
                      : 'Utilisateur',
                ),
                
                messages: chatController.messages.isEmpty
                    ? []
                    : chatController.messages.reversed.map((msg) {
                        return ChatMessage(
                          user: ChatUser(
                            id: msg.isUser
                                ? (authController.userId.value.isNotEmpty
                                    ? authController.userId.value
                                    : 'user')
                                : 'assistant',
                            firstName: msg.isUser
                                ? (authController.username.value.isNotEmpty
                                    ? authController.username.value
                                    : 'Vous')
                                : 'ChatBot',
                          ),
                          createdAt: msg.timestamp,
                          text: msg.content,
                        );
                      }).toList(),
                onSend: (ChatMessage message) {
                  if (message.text.trim().isNotEmpty) {
                    chatController.sendMessage(message.text);
                  }
                },
                inputOptions: InputOptions(
                  inputDecoration: InputDecoration(
                    hintText: 'Écrivez votre message...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    suffixIcon: Obx(() => chatController.isLoading.value
                        ? const Padding(
                            padding: EdgeInsets.all(12),
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            ),
                          )
                        : const SizedBox.shrink()),
                  ),
                  sendButtonBuilder: (onSend) {
                    return IconButton(
                      icon: const Icon(Icons.send_rounded),
                      color: Theme.of(context).primaryColor,
                      onPressed: onSend,
                    );
                  },
                  alwaysShowSend: true,
                ),
                typingUsers: chatController.isTyping.value
                    ? [ChatUser(id: 'assistant', firstName: 'ChatBot')]
                    : [],
                messageOptions: const MessageOptions(
                  showTime: true,
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}