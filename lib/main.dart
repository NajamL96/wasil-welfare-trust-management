import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:wasil_trust_management_system/root_app.dart';

import 'environment.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
      options:const FirebaseOptions(
          apiKey: "AIzaSyDlopcLaJphB_kY4O2wGN3v4ZbliUSC5NU",
          authDomain: "wasilwelfaretrustdemo.firebaseapp.com",
          projectId: "wasilwelfaretrustdemo",
          storageBucket: "wasilwelfaretrustdemo.appspot.com",
          messagingSenderId: "266017243939",
          appId: "1:266017243939:web:9ff74ed0f5475334128296",
          measurementId: "G-V8BG6JGJY9")
  );



  Environment.init(
    apiBaseUrl: 'https://example.com',
  );

  runApp(const RootApp());
}
