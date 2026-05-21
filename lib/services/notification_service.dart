import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {

  NotificationService._();

  static final NotificationService
      instance =
          NotificationService._();

  final FlutterLocalNotificationsPlugin
      notifications =
          FlutterLocalNotificationsPlugin();

  Future<void> init() async {

      const AndroidInitializationSettings
      androidSettings =
          AndroidInitializationSettings(
            '@mipmap/ic_launcher',
          );

  const InitializationSettings settings =
      InitializationSettings(
        android: androidSettings,
      );

  await notifications.initialize(settings);

  await notifications
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.requestNotificationsPermission();
  }

  Future<void> show({
    required String title,
    required String body,
  }) async {

    await notifications.show(
      0,

      title,

      body,

      const NotificationDetails(
        android: AndroidNotificationDetails(
          'main_channel',
          'Main Channel',

          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
    );
  }
}