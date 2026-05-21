import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
    );

    await plugin.initialize(settings);
  }

  static Future<void> showDeleteNotification(String spellName) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'favorite_spell_channel',
      'Favorite Spell Notification',
      channelDescription: 'Notification when favorite spell is removed',
      importance: Importance.high,
      priority: Priority.high,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    await plugin.show(
      1,
      'Delete notification - now',
      'You deleted $spellName from your fav list!',
      details,
    );
  }
}
