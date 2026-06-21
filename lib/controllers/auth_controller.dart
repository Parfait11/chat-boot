import 'package:chatbot_app/controllers/chat_controller.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  final RxBool isLoggedIn = false.obs;
  final RxString username = ''.obs;
  final RxString userId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final savedUsername = prefs.getString('username');
    final savedUserId = prefs.getString('userId');
    
    if (savedUsername != null && savedUserId != null) {
      username.value = savedUsername;
      userId.value = savedUserId;
      isLoggedIn.value = true;
    }
  }

  Future<bool> login(String name) async {
    if (name.trim().isEmpty) return false;
    
    final prefs = await SharedPreferences.getInstance();
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    
    await prefs.setString('username', name.trim());
    await prefs.setString('userId', id);
    
    username.value = name.trim();
    userId.value = id;
    isLoggedIn.value = true;
    
    return true;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
    await prefs.remove('userId');
    
    isLoggedIn.value = false;
    username.value = '';
    userId.value = '';
    
    Get.delete<ChatController>(force: true);
  }
}