import 'package:firebase_remote_config/firebase_remote_config.dart';

class ApiKeyService {
  static final ApiKeyService _instance = ApiKeyService._internal();
  factory ApiKeyService() => _instance;
  ApiKeyService._internal();

  static const String _apiKeyParam = 'openrouter_api_key';

  /// Get the API key from Firebase Remote Config
  /// This provides a secure way to store and retrieve API keys
  String getApiKey() {
    final remoteConfig = FirebaseRemoteConfig.instance;
    final apiKey = remoteConfig.getString(_apiKeyParam);
    if (apiKey.isEmpty) {
      throw Exception('API key not found in Remote Config');
    }
    return apiKey;
  }

  /// Refresh the Remote Config values
  Future<void> refreshConfig() async {
    try {
      final remoteConfig = FirebaseRemoteConfig.instance;
      await remoteConfig.fetchAndActivate();
    } catch (e) {
      // Handle error silently or log it
    }
  }
} 