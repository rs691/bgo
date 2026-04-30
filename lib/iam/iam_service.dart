import 'package:firebase_in_app_messaging/firebase_in_app_messaging.dart';

class IamService {
  static final IamService _instance = IamService._internal();
  factory IamService() => _instance;
  IamService._internal();

  final FirebaseInAppMessaging _iam = FirebaseInAppMessaging.instance;

  Future<void> triggerEvent(String eventName) async {
    await _iam.triggerEvent(eventName);
  }

  Future<void> setMessagesSuppressed(bool suppress) async {
    await _iam.setMessagesSuppressed(suppress);
  }
}
