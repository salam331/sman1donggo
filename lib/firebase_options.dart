import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyB26vr4QHcrLSR6-6cPwzzJDZumaIoGmow',
    appId: '1:1098200405375:web:4436efe6fdbf3183d81941',
    messagingSenderId: '1098200405375',
    projectId: 'sman1donggo',
    authDomain: 'sman1donggo.firebaseapp.com',
    storageBucket: 'sman1donggo.appspot.com',
    measurementId: 'G-2KJR06T7WW',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDmZhYIEJGqP_FtOkn7ABQaA6joP5GhLTg',
    appId: '1:1098200405375:android:e9383ea0b21b8f09d81941',
    messagingSenderId: '1098200405375',
    projectId: 'sman1donggo-4147f',
    storageBucket: 'sman1donggo-4147f.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyADQ1rm3cYOiMU7V2fB17Rm0C53SMZRq-A',
    appId: '1:1098200405375:ios:3ab09cd3dbad4283d81941',
    messagingSenderId: '1098200405375',
    projectId: 'sman1donggo',
    storageBucket: 'sman1donggo.appspot.com',
    iosClientId:
        '1098200405375-as6phs9vklht8bfjau94nqgjci69ngoh.apps.googleusercontent.com',
    iosBundleId: 'umm.sman1donggo',
  );
}
