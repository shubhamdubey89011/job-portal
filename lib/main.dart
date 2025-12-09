import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/app_bindings/app_bindings.dart';
import 'package:new_learning_project/firebase_options.dart';
import 'package:new_learning_project/utils/color_constants.dart';
import 'package:new_learning_project/utils/string_constants.dart';
import 'package:new_learning_project/utils/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:new_learning_project/routing/route_constants.dart';
import 'package:new_learning_project/routing/routing_config.dart';
import 'package:new_learning_project/notification_services/notification_service.dart';

@pragma('vm:entry-point')
Future<void> _firebaseBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("📩 Background message received: ${message.messageId}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = StripeConstantKeys.publishableKeys;

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundHandler);

  final prefs = await SharedPreferences.getInstance();
  final userId = prefs.getString('userId');
  final role = prefs.getString('role');
  print("🔹 userID: $userId, role: $role");

  if (userId != null && userId.isNotEmpty) {
    final notificationService = Get.put(NotificationService());
    await notificationService.init();

    FirebaseMessaging.onMessageOpenedApp.listen(
      notificationService.handleMessage,
    );

    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      Future.microtask(() => notificationService.handleMessage(initialMessage));
    }

    print("🔔 Notification Service initialized for logged-in user: $userId");
  } else {
    print("🚫 User not logged in — skipping notification initialization");
  }

  const String initialRoute = PathName.splash;

  runApp(RootApp(initialRoute: initialRoute));
}

class RootApp extends StatelessWidget {
  final String initialRoute;

  const RootApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Job Portal',
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.transparent,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
          extensions: const [
            AppGradientTheme(
              backgroundGradient: LinearGradient(
                colors: ColorConstants.linearGradientColor5,
              ),
            ),
          ],
        ),
        initialRoute: initialRoute,
        getPages: AppRoutes.appRoutes(),
        initialBinding: AppBindings(),
      ),
    );
  }
}
