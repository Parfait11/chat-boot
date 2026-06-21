import '../models/chat_message.dart';
import '../models/chat_response.dart';
import 'mock_openai_service.dart';

class OpenAIService {
  static final OpenAIService _instance = OpenAIService._internal();
  factory OpenAIService() => _instance;
  OpenAIService._internal();

  final MockOpenAIService _mockService = MockOpenAIService();

  Future<ChatResponse> sendMessage({
    required List<ChatMessage> messages,
    double temperature = 0.7,
    int maxTokens = 1000,
  }) async {
    
    return _mockService.sendMessage(
      messages: messages,
      temperature: temperature,
      maxTokens: maxTokens,
    );
  }

  Future<String> generateConversationTitle(String firstMessage) async {
    return _mockService.generateConversationTitle(firstMessage);
  }
}