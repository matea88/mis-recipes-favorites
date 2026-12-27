import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

// The daily reminder is sent from the Firebase console (Messaging)
class NotificationService {
  static const _vapidKey =
      'BNBpw_fuRTJBh7dGI0-Zv0p8gjWpVmvkybt36uZBLJAHnlWOaD4eS-6XVMp_LXc6nlUVsoUfwEdZKgj9IScHF_E';

  Future<void> init() async {
    try {
      final settings = await FirebaseMessaging.instance.requestPermission();
      if (kIsWeb &&
          settings.authorizationStatus == AuthorizationStatus.authorized) {
        // Has to be set before register()
        FirebaseMessaging.instance.onRegistered.listen((installationId) {
          debugPrint('Registered for notifications: $installationId');
        });
        await FirebaseMessaging.instance.register(vapidKey: _vapidKey);
      }
    } catch (e) {
      debugPrint('Notifications are not available: $e');
    }
  }
}
