import 'package:firebase_messaging/firebase_messaging.dart';

class FireBase {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  getToken() async {
    return await messaging.getToken();
  }

  getRefreshToken() async {
    messaging.onTokenRefresh.listen((String newToken) {

    });
  }
}
