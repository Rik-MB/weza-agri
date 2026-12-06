import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBoIy67P4kMEAR68kwIY2gzIrlUYsIKfY8",
            authDomain: "wezaagri.firebaseapp.com",
            projectId: "wezaagri",
            storageBucket: "wezaagri.firebasestorage.app",
            messagingSenderId: "1076260180901",
            appId: "1:1076260180901:web:043f57ddfb0159439b0e4c"));
  } else {
    await Firebase.initializeApp();
  }
}
