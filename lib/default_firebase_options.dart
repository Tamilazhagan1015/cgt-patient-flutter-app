import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'Could not locate configuration file: GoogleService-Info.plist. Ensure the file is added to your project.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'Firebase does not support Windows natively.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'Firebase does not currently support Linux.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyChryybskX8rk9-L1vOnVYWF6mzeyc7pNE',
    appId: '1:957923321068:android:7e3d8cddeeeffd66a071c9',
    messagingSenderId: '957923321068',
    projectId: 'cgt-aesthetics-d4f6d',
    storageBucket: 'cgt-aesthetics-d4f6d.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBrWTDpKXfl-KAzFN0iXnDBsQk7s0UkcKQ',
    appId: '1:957923321068:ios:852beea11134e279a071c9',
    messagingSenderId: '957923321068',
    projectId: 'cgt-aesthetics-d4f6d',
    storageBucket: 'cgt-aesthetics-d4f6d.firebasestorage.app',
    iosBundleId: 'com.ios.cgtAesthetics',
  );
}
