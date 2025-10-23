import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBbie_NfyxJ-nqAYA6IJI7GhdtUAPTyeyc",
            authDomain: "route-price-bd.firebaseapp.com",
            projectId: "route-price-bd",
            storageBucket: "route-price-bd.firebasestorage.app",
            messagingSenderId: "796820559340",
            appId: "1:796820559340:web:456c0bdeb451884292dcc9",
            measurementId: "G-VSG207R6KG"));
  } else {
    await Firebase.initializeApp();
  }
}
