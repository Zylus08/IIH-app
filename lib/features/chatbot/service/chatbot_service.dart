import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import 'package:india_israel_hack_app/core/services/api_key_service.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';

class ChatbotService {
  static const _apiUrl = 'https://openrouter.ai/api/v1/chat/completions';
  static const _defaultModel = 'z-ai/glm-4.5-air:free';
  
  final ApiKeyService _apiKeyService = ApiKeyService();
  String? _instructions;
  String? _eventInfo;
  String? _model;

  Future<void> loadPromptFiles() async {
    // Try loading from chatbot folder first, then fallback to core/assets
    try {
      _instructions = await rootBundle.loadString('lib/core/assets/chatbot/instructions.txt');
    } catch (_) {
      _instructions = await rootBundle.loadString('lib/core/assets/instructions.txt');
    }
    try {
      _eventInfo = await rootBundle.loadString('lib/core/assets/chatbot/event_info.txt');
    } catch (_) {
      _eventInfo = await rootBundle.loadString('lib/core/assets/event_info.txt');
    }
    await _fetchModelFromRemoteConfig();
  }

  Future<void> _fetchModelFromRemoteConfig() async {
    try {
      final remoteConfig = FirebaseRemoteConfig.instance;
      await remoteConfig.setDefaults({'chatbot_model': _defaultModel});
      await remoteConfig.fetchAndActivate();
      _model = remoteConfig.getString('chatbot_model');
      if (_model == null || _model!.isEmpty) {
        _model = _defaultModel;
      }
    } catch (e) {
      _model = _defaultModel;
    }
  }

  String buildSystemPrompt() {
    return '''### Instructions\n${_instructions ?? ''}\n\n### Event Information\n${_eventInfo ?? ''}''';
  }

  Future<String> sendMessage(String userQuestion) async {
    final systemPrompt = buildSystemPrompt();
    final modelToUse = _model ?? _defaultModel;
    final body = jsonEncode({
      'model': modelToUse,
      'messages': [
        {'role': 'system', 'content': systemPrompt},
        {'role': 'user', 'content': userQuestion},
      ],
      'max_tokens': 512,
      'temperature': 0.7,
    });
    final response = await http.post(
      Uri.parse(_apiUrl),
      headers: {
        'Authorization': 'Bearer ${_apiKeyService.getApiKey()}',
        'Content-Type': 'application/json',
        'HTTP-Referer': 'https://your-app-domain.com',
      },
      body: body,
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final answer = data['choices']?[0]?['message']?['content'] ?? 'No answer.';
      return answer.trim();
    } else {
      return 'Sorry, there was an error connecting to the AI service.';
    }
  }
} 