import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class FcmService extends ChangeNotifier {
  static final FcmService _instance = FcmService._internal();
  factory FcmService() => _instance;
  FcmService._internal();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  
  String? _token;
  String? get token => _token;

  String? _lastMessagePayload;
  String? get lastMessagePayload => _lastMessagePayload;

  bool _isSubscribedToTestTopic = false;
  bool get isSubscribedToTestTopic => _isSubscribedToTestTopic;

  Future<void> initialize() async {
    // Request permission (needed for Android 13+ and iOS)
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    
    debugPrint('User granted permission: ${settings.authorizationStatus}');

    // Get the token
    _token = await _messaging.getToken();
    debugPrint('FCM Token: $_token');
    notifyListeners();

    // Listen to foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Got a message whilst in the foreground!');
      debugPrint('Message data: ${message.data}');

      if (message.notification != null) {
        debugPrint('Message also contained a notification: ${message.notification}');
      }
      
      _lastMessagePayload = message.data.toString();
      notifyListeners();
    });

    // Check if app was opened from a background message
    RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      _lastMessagePayload = 'Initial: ${initialMessage.data}';
      notifyListeners();
    }
  }

  Future<void> toggleTestTopic() async {
    if (_isSubscribedToTestTopic) {
      await _messaging.unsubscribeFromTopic('test_topic');
      _isSubscribedToTestTopic = false;
    } else {
      await _messaging.subscribeToTopic('test_topic');
      _isSubscribedToTestTopic = true;
    }
    notifyListeners();
  }
}
