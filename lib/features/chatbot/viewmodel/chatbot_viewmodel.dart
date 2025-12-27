import 'package:flutter/material.dart';
import '../model/chat_message.dart';
import '../service/chatbot_service.dart';

class ChatbotViewModel extends ChangeNotifier {
  final List<ChatMessage> _messages = [];
  final ChatbotService _service = ChatbotService();
  bool _loading = false;
  bool get loading => _loading;
  List<ChatMessage> get messages => List.unmodifiable(_messages);

  ChatbotViewModel() {
    _init();
  }

  Future<void> _init() async {
    await _service.loadPromptFiles();
    // Add initial bot message
    _messages.add(ChatMessage(
      text: "Hi there! I'm here to help with any questions you have about the hackathon.\nWhat's on your mind?",
      sender: ChatSender.bot,
    ));
    notifyListeners();
  }

  Future<void> sendUserMessage(String text) async {
    if (text.trim().isEmpty) return;
    _messages.add(ChatMessage(text: text, sender: ChatSender.user));
    _loading = true;
    notifyListeners();
    final reply = await _service.sendMessage(text);
    _messages.add(ChatMessage(text: reply, sender: ChatSender.bot));
    _loading = false;
    notifyListeners();
  }
} 