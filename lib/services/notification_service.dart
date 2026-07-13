import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  // Instance Local Notification
  static final FlutterLocalNotificationsPlugin _notification =
      FlutterLocalNotificationsPlugin();

  // Inisialisasi Notification
  static Future<void> initialize() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(android: androidSettings);

    await _notification.initialize(initializationSettings);
  }

  // Menampilkan Notification
  static Future<void> showNotification({
    required String title,
    required String body,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'sipus_channel',
          'SIPus Notification',
          channelDescription:
              'Notifikasi untuk informasi nomor antrian SIPus Antri',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await _notification.show(
      0,
      title,
      body,
      notificationDetails,
      payload: 'sipus_antri',
    );
  }
}
