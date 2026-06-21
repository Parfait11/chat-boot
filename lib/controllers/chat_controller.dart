import 'dart:convert';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:logger/logger.dart';
import '../models/chat_message.dart';
import '../models/conversation.dart';
import '../services/openai_service.dart';

class ChatController extends GetxController {
  final OpenAIService _openAIService = OpenAIService();
  final Logger _logger = Logger();
  
  late Box<ChatMessage> _messageBox;
  late Box<Conversation> _conversationBox;
  
  final RxList<ChatMessage> messages = <ChatMessage>[].obs;
  final RxList<Conversation> conversations = <Conversation>[].obs;
  final Rx<Conversation?> currentConversation = Rx<Conversation?>(null);
  final RxBool isLoading = false.obs;
  final RxBool isTyping = false.obs;
  
  String get currentConversationId => currentConversation.value?.id ?? '';

  @override
  void onInit() async {
    super.onInit();
    await _initHive();
    await loadConversations();
  }

  Future<void> _initHive() async {
    _messageBox = await Hive.openBox<ChatMessage>('messages');
    _conversationBox = await Hive.openBox<Conversation>('conversations');
  }

  Future<void> loadConversations() async {
    conversations.value = _conversationBox.values.toList();
    conversations.sort((a, b) => b.lastUpdated.compareTo(a.lastUpdated));
  }

  Future<void> createNewConversation() async {
    final conversation = Conversation(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Nouvelle conversation',
      createdAt: DateTime.now(),
      lastUpdated: DateTime.now(),
      messageIds: [],
    );

    await _conversationBox.put(conversation.id, conversation);
    conversations.insert(0, conversation);
    currentConversation.value = conversation;
    messages.clear();
  }

  Future<void> loadConversation(String conversationId) async {
    final conversation = _conversationBox.get(conversationId);
    if (conversation != null) {
      currentConversation.value = conversation;
      
      final loadedMessages = <ChatMessage>[];
      for (final messageId in conversation.messageIds) {
        final message = _messageBox.get(messageId);
        if (message != null) {
          loadedMessages.add(message);
        }
      }
      messages.value = loadedMessages;
    }
  }

  Future<void> sendMessage(String content) async {
    if (content.trim().isEmpty) return;
    
    if (currentConversation.value == null) {
      await createNewConversation();
    }
    
    final userMessage = ChatMessage.user(
      content.trim(),
      conversationId: currentConversationId,
    );
    
    await _saveMessage(userMessage);
    messages.add(userMessage);
    
    isLoading.value = true;
    isTyping.value = true;
    
    try {
      final history = messages.map((msg) => msg).toList();
      
      final response = await _openAIService.sendMessage(
        messages: history,
        temperature: 0.8,
        maxTokens: 1000,
      );
      
      final assistantContent = response.firstMessage;
      
      if (assistantContent.isNotEmpty) {
        final assistantMessage = ChatMessage.assistant(
          assistantContent,
          conversationId: currentConversationId,
        );
        
        await _saveMessage(assistantMessage);
        messages.add(assistantMessage);
        
        await _updateConversationTitleIfNeeded();
      }
      
    } catch (e) {
      _logger.e('Erreur d\'envoi de message: $e');
      
      final errorMessage = ChatMessage.assistant(
        'Désolé, une erreur est survenue. Veuillez réessayer.',
        conversationId: currentConversationId,
      );
      await _saveMessage(errorMessage);
      messages.add(errorMessage);
      
    } finally {
      isLoading.value = false;
      isTyping.value = false;
      
     
      await _updateConversationDate();
    }
  }

  Future<void> _saveMessage(ChatMessage message) async {
    await _messageBox.put(message.id, message);
    
    final conversation = currentConversation.value;
    if (conversation != null) {
      final updatedConversation = conversation.copyWith(
        messageIds: [...conversation.messageIds, message.id],
      );
      await _conversationBox.put(updatedConversation.id, updatedConversation);
      currentConversation.value = updatedConversation;
      _updateConversationInList(updatedConversation);
    }
  }

  Future<void> _updateConversationTitleIfNeeded() async {
    final conversation = currentConversation.value;
    if (conversation != null && conversation.title == 'Nouvelle conversation') {
      final firstMessage = messages.firstOrNull?.content ?? '';
      if (firstMessage.isNotEmpty) {
        final title = await _openAIService.generateConversationTitle(firstMessage);
        final updated = conversation.copyWith(title: title);
        await _conversationBox.put(updated.id, updated);
        currentConversation.value = updated;
        _updateConversationInList(updated);
      }
    }
  }

  Future<void> _updateConversationDate() async {
    final conversation = currentConversation.value;
    if (conversation != null) {
      final updated = conversation.copyWith(
        lastUpdated: DateTime.now(),
      );
      await _conversationBox.put(updated.id, updated);
      currentConversation.value = updated;
      _updateConversationInList(updated);
    }
  }

  void _updateConversationInList(Conversation updated) {
    final index = conversations.indexWhere((c) => c.id == updated.id);
    if (index != -1) {
      conversations[index] = updated;
      conversations.sort((a, b) => b.lastUpdated.compareTo(a.lastUpdated));
    }
  }

  Future<void> deleteConversation(String conversationId) async {
    final conversation = _conversationBox.get(conversationId);
    if (conversation != null) {

      for (final messageId in conversation.messageIds) {
        await _messageBox.delete(messageId);
      }
      
      await _conversationBox.delete(conversationId);
      
      conversations.removeWhere((c) => c.id == conversationId);
      
      if (currentConversation.value?.id == conversationId) {
        currentConversation.value = null;
        messages.clear();
      }
    }
  }

  Future<void> clearAllData() async {
    await _messageBox.clear();
    await _conversationBox.clear();
    conversations.clear();
    messages.clear();
    currentConversation.value = null;
  }

  @override
  void onClose() {
    _messageBox.close();
    _conversationBox.close();
    super.onClose();
  }
}