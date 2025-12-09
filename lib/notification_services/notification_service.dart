/*
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/bottom_navigation_bar/views/bottom_navigation_bar_view.dart';
import '../employee_or_user/profile/viewmodel/profile_controller.dart';

class NotificationService {
  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  final profileController = Get.find<ProfileController>();

  /// Subscribe user to topic based on their role
  Future<void> subscribeToUserRoleTopic() async {
    final role = profileController.selectedJobRole.value;
    if (role.isNotEmpty) {
      final validTopic = role.toLowerCase().replaceAll(
        RegExp(r'[^a-z0-9_-]'),
        '_',
      );
      await messaging.subscribeToTopic(validTopic);
      print("✅ Subscribed to topic: $validTopic");
    }
  }

  Future<void> init() async {
    await messaging.requestPermission();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    await _flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (response) {
        handleMessageFromLocal(response);
      },
    );

    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      await showNotification(message);
      handleMessage(message);
    });

    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);

    await subscribeToUserRoleTopic();
  }

  Future<String> getDeviceToken() async {
    String? token = await messaging.getToken();
    print("📱 FCM Token => $token");
    return token ?? '';
  }

  Future<void> showNotification(RemoteMessage message) async {
    final channel = AndroidNotificationChannel(
      message.notification?.android?.channelId ?? "default_channel",
      message.notification?.android?.channelId ?? "Default",
      importance: Importance.max,
      playSound: true,
      showBadge: true,
    );

    final androidDetails = AndroidNotificationDetails(
      channel.id,
      channel.name,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _flutterLocalNotificationsPlugin.show(
      0,
      message.notification?.title ?? '',
      message.notification?.body ?? '',
      notificationDetails,
    );
  }

  Future<void> handleMessage(RemoteMessage message) async {
    print("🔔 Notification tapped: ${message.data}");
    Future.microtask(() {
      Get.to(() => BottomNavBar());
    });
  }

  void handleMessageFromLocal(NotificationResponse response) {
    Future.microtask(() {
      Get.to(() => BottomNavBar());
    });
  }
}
*/


import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/bottom_navigation_bar/views/bottom_navigation_bar_view.dart';
import '../employee_or_user/profile/viewmodel/profile_controller.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  final RxBool _isInitialized = false.obs;
  bool _permissionRequestInProgress = false;

  final profileController = Get.isRegistered<ProfileController>()
      ? Get.find<ProfileController>()
      : Get.put(ProfileController(), permanent: true);

  /// Initialize notification services (safe to call multiple times)
  Future<void> init() async {
    if (_isInitialized.value) {
      print(" NotificationService already initialized — skipping duplicate init.");
      return;
    }

    print(" Initializing NotificationService...");

    await _requestPermissionSafe();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    await _flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (response) {
        handleMessageFromLocal(response);
      },
    );

    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Handle messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      await showNotification(message);
      handleMessage(message);
    });

    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);

    await subscribeToUserRoleTopic();

    _isInitialized.value = true;
    print(" NotificationService initialized successfully.");
  }

  ///  Request permissions safely (only once)
  Future<void> _requestPermissionSafe() async {
    if (_permissionRequestInProgress) {
      print(" Permission request already in progress — skipping...");
      return;
    }

    _permissionRequestInProgress = true;
    try {
      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        print(' User granted permission');
      } else if (settings.authorizationStatus ==
          AuthorizationStatus.provisional) {
        print('User granted provisional permission');
      } else {
        print(' User denied notification permission');
      }
    } catch (e) {
      print(" Error while requesting permission: $e");
    } finally {
      _permissionRequestInProgress = false;
    }
  }

  /// Subscribe to user’s topic based on their role
  Future<void> subscribeToUserRoleTopic() async {
    final role = profileController.selectedJobRole.value.trim();
    if (role.isNotEmpty) {
      final validTopic = role.toLowerCase().replaceAll(RegExp(r'[^a-z0-9_-]'), '_');
      await messaging.subscribeToTopic(validTopic);
      print("✅ Subscribed to topic: $validTopic");
    } else {
      print("⚠️ No role found — skipping topic subscription.");
    }
  }

  /// 📱 Get FCM token
  Future<String> getDeviceToken() async {
    final token = await messaging.getToken();
    print("📱 FCM Token => $token");
    return token ?? '';
  }

  /// 🔔 Show local notification
  Future<void> showNotification(RemoteMessage message) async {
    final channel = AndroidNotificationChannel(
      message.notification?.android?.channelId ?? "default_channel",
      message.notification?.android?.channelId ?? "Default",
      importance: Importance.max,
      playSound: true,
      showBadge: true,
    );

    final androidDetails = AndroidNotificationDetails(
      channel.id,
      channel.name,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _flutterLocalNotificationsPlugin.show(
      0,
      message.notification?.title ?? '',
      message.notification?.body ?? '',
      notificationDetails,
    );
  }

  /// 📬 Handle background / tapped notification
  Future<void> handleMessage(RemoteMessage message) async {
    print("📨 Notification tapped: ${message.data}");
    Future.microtask(() {
      Get.to(() => BottomNavBar());
    });
  }

  /// 📬 Handle local tap
  void handleMessageFromLocal(NotificationResponse response) {
    Future.microtask(() {
      Get.to(() => BottomNavBar());
    });
  }
}
