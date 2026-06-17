import 'package:firebase_core/firebase_core.dart';
import 'dart:io' show Platform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (Platform.isAndroid) {
      return android;
    }
    if (Platform.isIOS) {
      return ios;
    }
    return web;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDyByqh1cn1Jb5XhFhyiBcXX_Adf4Vscdg',
    appId: '1:702884999381:web:REPLACE_WITH_WEB_APP_ID',
    messagingSenderId: '702884999381',
    projectId: 'lingobreez',
    storageBucket: 'lingobreez.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDyByqh1cn1Jb5XhFhyiBcXX_Adf4Vscdg',
    appId: '1:702884999381:android:60266e9e23b8bef4fab25c',
    messagingSenderId: '702884999381',
    projectId: 'lingobreez',
    storageBucket: 'lingobreez.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDyByqh1cn1Jb5XhFhyiBcXX_Adf4Vscdg',
    appId: 'REPLACE_WITH_IOS_APP_ID',
    messagingSenderId: '702884999381',
    projectId: 'lingobreez',
    storageBucket: 'lingobreez.firebasestorage.app',
    iosBundleId: 'com.example.lingobreez',
  );
}