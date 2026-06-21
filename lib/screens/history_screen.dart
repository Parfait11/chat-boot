import 'package:chatbot_app/models/conversation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/chat_controller.dart';

class HistoryScreen extends StatelessWidget {
  final ChatController chatController = Get.find();

  HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historique des conversations'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: _showClearAllDialog,
          ),
        ],
      ),
      body: Obx(() {
        if (chatController.conversations.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.history,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'Aucune conversation',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Commencez à discuter avec votre assistant',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    Get.back();
                    chatController.createNewConversation();
                  },
                  child: const Text('Nouvelle conversation'),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: chatController.conversations.length,
          itemBuilder: (context, index) {
            final conversation = chatController.conversations[index];
            final isSelected = chatController.currentConversation.value?.id == conversation.id;
            
            return Card(
              elevation: isSelected ? 4 : 1,
              color: isSelected ? Theme.of(context).primaryColor.withOpacity(0.1) : Colors.white,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: isSelected
                      ? Theme.of(context).primaryColor
                      : Colors.grey[300],
                  child: Icon(
                    Icons.chat_bubble_outline,
                    color: isSelected ? Colors.white : Colors.grey[600],
                    size: 20,
                  ),
                ),
                title: Text(
                  conversation.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                subtitle: Text(
                  '${conversation.messageIds.length} messages • ${DateFormat('dd/MM/yyyy HH:mm').format(conversation.lastUpdated)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                trailing: PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'delete') {
                      _confirmDelete(conversation.id);
                    } else if (value == 'rename') {
                      _showRenameDialog(conversation);
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'rename',
                      child: Row(
                        children: [
                          Icon(Icons.edit, size: 20),
                          SizedBox(width: 8),
                          Text('Renommer'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, size: 20, color: Colors.red),
                          SizedBox(width: 8),
                          Text('Supprimer', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                ),
                onTap: () {
                  chatController.loadConversation(conversation.id);
                  Get.back();
                },
              ),
            );
          },
        );
      }),
    );
  }

  void _confirmDelete(String conversationId) {
    Get.dialog(
      AlertDialog(
        title: const Text('Supprimer la conversation'),
        content: const Text(
          'Voulez-vous vraiment supprimer cette conversation ? Cette action est irréversible.'
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              chatController.deleteConversation(conversationId);
              Get.back();
              Get.snackbar(
                'Conversation supprimée',
                'La conversation a été supprimée avec succès',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                colorText: Colors.white,
              );
            },
            child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showRenameDialog(Conversation conversation) {
    final controller = TextEditingController(text: conversation.title);
    
    Get.dialog(
      AlertDialog(
        title: const Text('Renommer la conversation'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Entrez un nouveau titre',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              final newTitle = controller.text.trim();
              if (newTitle.isNotEmpty) {
                final updated = conversation.copyWith(title: newTitle);
                // Mettre à jour dans la liste
                // Note: Ajouter cette fonctionnalité au controller
                Get.back();
                Get.snackbar(
                  'Titre modifié',
                  'Le titre a été mis à jour',
                  snackPosition: SnackPosition.BOTTOM,
                );
              }
            },
            child: const Text('Renommer'),
          ),
        ],
      ),
    );
  }

  void _showClearAllDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Supprimer tout'),
        content: const Text(
          'Voulez-vous vraiment supprimer toutes les conversations ? Cette action est irréversible.'
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              chatController.clearAllData();
              Get.back();
              Get.snackbar(
                'Données supprimées',
                'Toutes les conversations ont été supprimées',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                colorText: Colors.white,
              );
            },
            child: const Text('Tout supprimer', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}