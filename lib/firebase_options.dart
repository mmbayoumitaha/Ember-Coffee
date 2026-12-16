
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
        return macos;
      case TargetPlatform.windows:
        return windows;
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
    apiKey: 'AIzaSyAwjph-oqkeVSz0ENZdLO5EnHU06xBTYe0',
    appId: '1:377531598700:web:3b0ad00d059322aefc9549',
    messagingSenderId: '377531598700',
    projectId: 'ember-coffee',
    authDomain: 'ember-coffee.firebaseapp.com',
    storageBucket: 'ember-coffee.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAcwYkPKAVF-lvqnR4oVPaaIL08J3hYQek',
    appId: '1:377531598700:android:63a6cbda7b14a994fc9549',
    messagingSenderId: '377531598700',
    projectId: 'ember-coffee',
    storageBucket: 'ember-coffee.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDtxRYpcusqAJGmMyxeduCEGHhDhBitv8M',
    appId: '1:377531598700:ios:bdded7ed0ca7dd13fc9549',
    messagingSenderId: '377531598700',
    projectId: 'ember-coffee',
    storageBucket: 'ember-coffee.firebasestorage.app',
    androidClientId: '377531598700-ktkifrfu4lo0p4a55jvvc78l547n967v.apps.googleusercontent.com',
    iosClientId: '377531598700-s5rq74ke8bld3l7ilkp5kkkjqru3vm72.apps.googleusercontent.com',
    iosBundleId: 'com.example.emberCoffee',
  );
  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDtxRYpcusqAJGmMyxeduCEGHhDhBitv8M',
    appId: '1:377531598700:ios:bdded7ed0ca7dd13fc9549',
    messagingSenderId: '377531598700',
    projectId: 'ember-coffee',
    storageBucket: 'ember-coffee.firebasestorage.app',
    androidClientId: '377531598700-ktkifrfu4lo0p4a55jvvc78l547n967v.apps.googleusercontent.com',
    iosClientId: '377531598700-s5rq74ke8bld3l7ilkp5kkkjqru3vm72.apps.googleusercontent.com',
    iosBundleId: 'com.example.emberCoffee',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAwjph-oqkeVSz0ENZdLO5EnHU06xBTYe0',
    appId: '1:377531598700:web:75c930dc7d135044fc9549',
    messagingSenderId: '377531598700',
    projectId: 'ember-coffee',
    authDomain: 'ember-coffee.firebaseapp.com',
    storageBucket: 'ember-coffee.firebasestorage.app',
  );
}
