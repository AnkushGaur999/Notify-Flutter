import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// A service class for handling local notifications.
class NotificationService {
  /// A singleton instance of the [NotificationService].
  static NotificationService INSTANCE = NotificationService._private();

  /// The plugin for displaying local notifications.
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// A private constructor for the singleton class.
  NotificationService._private();

  /// Initializes the notification plugin.
  Future<void> initPlugin() async {
    // Request notification permissions.
    bool? isEnable = await _requestPermissions();

    // If permissions are not granted, do not proceed.
    if (isEnable != true) return;

    // Initialization settings for Android.
    final androidInitialize = AndroidInitializationSettings(
      "@mipmap/ic_launcher",
    );
    // Initialization settings for iOS.
    final iOSInitialize = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    // Combine the initialization settings.
    final initializationSettings = InitializationSettings(
      android: androidInitialize,
      iOS: iOSInitialize,
    );

    // Initialize the plugin with the settings.
    await _notificationsPlugin.initialize(initializationSettings);
    // Create a notification channel for Android.
    _createChannel();
  }

  /// Creates a notification channel for Android.
  Future<void> _createChannel() async {
    // Define the notification channel.
    final notificationChannel = AndroidNotificationChannel(
      "101",
      "Test",
      description: "This is test channel",
      importance: Importance.high,
      showBadge: true,
    );

    // Create the notification channel.
    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(notificationChannel);
  }

  /// Shows a notification.
  ///
  /// [id] is the notification ID.
  /// [title] is the notification title.
  /// [body] is the notification body.
  Future<void> showNotification(int id, String title, String body) async {
    // Notification details for Android.
    final androidNotificationDetails = AndroidNotificationDetails(
      "101",
      "Test",
      channelDescription: "This is test channel",
      playSound: true,
      priority: Priority.max,
    );

    // Notification details for iOS.
    final iOSNotificationDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    // Combine the notification details.
    final notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iOSNotificationDetails,
    );

    // Show the notification.
    await _notificationsPlugin.show(id, title, body, notificationDetails);
  }

  /// Requests notification permissions for the platform.
  Future<bool?> _requestPermissions() async {
    if (Platform.isIOS) {
      // Request permissions for iOS.
      return await _notificationsPlugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: true, sound: true);
    } else if (Platform.isAndroid) {
      // Request permissions for Android.
      final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
          _notificationsPlugin
              .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin
              >();
      return await androidImplementation?.requestNotificationsPermission();
    }

    return false;
  }
}
