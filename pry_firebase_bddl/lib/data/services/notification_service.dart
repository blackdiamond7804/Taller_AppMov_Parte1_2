import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<String?> obtenerToken() async {
    final FirebaseMessaging _messaging = FirebaseMessaging.instance;
    
    Future<String?> obtenerToken() async {
      await _messaging.requestPermission();
      return await _messaging.getToken();
    }
  }

}