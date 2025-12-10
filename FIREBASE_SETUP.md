# Firebase Setup Guide

This guide will help you complete the Firebase setup for the Scott Mobile App.

## What's Already Done

The following has already been configured in your project:

1. **Flutter Dependencies**: Firebase packages added to `pubspec.yaml`
   - `firebase_core: ^4.1.1`
   - `firebase_auth: ^6.1.0`

2. **Main.dart**: Firebase initialization added
   - `Firebase.initializeApp()` is called before app starts

3. **Android Configuration**:
   - Google Services plugin added to `android/settings.gradle.kts`
   - Google Services plugin applied in `android/app/build.gradle.kts`
   - Minimum SDK set to 21 (required for Firebase)

4. **Controller Setup**:
   - `RegistrationController` already uses `FirebaseAuth` for phone authentication

## Steps to Complete Firebase Setup

### 1. Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" or select an existing project
3. Follow the setup wizard to create your project
4. Enable Google Analytics if desired (optional)

### 2. Install Firebase CLI

```bash
# Install Firebase CLI globally
npm install -g firebase-tools

# Login to Firebase
firebase login

# Install FlutterFire CLI
dart pub global activate flutterfire_cli
```

### 3. Configure Firebase for Your Flutter App

Run the following command in your project root:

```bash
flutterfire configure
```

This will:
- Create a `firebase_options.dart` file in your `lib/` directory
- Register your app with Firebase
- Download configuration files for Android and iOS
- Add `google-services.json` to `android/app/`
- Add `GoogleService-Info.plist` to `ios/Runner/`

**Select the following during configuration:**
- Select your Firebase project
- Choose platforms: Android, iOS (and others if needed)
- Use the default package name: `com.rietail.uniformfactory`

### 4. Update main.dart to Use Firebase Options

After running `flutterfire configure`, update your [main.dart](lib/main.dart) to import the generated options:

```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with generated options
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await GetStorage.init();
  // ... rest of your code
}
```

### 5. Enable Firebase Authentication

1. Go to Firebase Console > Your Project
2. Navigate to **Build** > **Authentication**
3. Click "Get Started"
4. Enable the following sign-in methods:
   - **Phone** (for phone authentication used in RegistrationController)
   - **Email/Password** (if you plan to use it)

#### Configure Phone Authentication

For phone authentication to work:

1. **Add Test Phone Numbers** (for development):
   - Go to Authentication > Sign-in method > Phone
   - Scroll down to "Phone numbers for testing"
   - Add test phone numbers with verification codes

2. **Configure SHA-1 Certificate** (for Android):
   ```bash
   # Get debug SHA-1
   cd android
   ./gradlew signingReport

   # Copy the SHA-1 from the debug keystore
   # Add it to Firebase Console > Project Settings > Your Android App
   ```

3. **Enable App Verification** (for production):
   - Enable reCAPTCHA verification in Firebase Console
   - Configure App Check for additional security

### 6. iOS Additional Setup (if deploying to iOS)

1. **Update iOS Deployment Target**:
   - Open `ios/Podfile` (if it doesn't exist, run `flutter pub get` first)
   - Ensure platform is iOS 13.0 or higher:
     ```ruby
     platform :ios, '13.0'
     ```

2. **Install CocoaPods**:
   ```bash
   cd ios
   pod install
   ```

3. **Configure APNs** (for Phone Authentication):
   - Go to Apple Developer Portal
   - Enable Push Notifications for your app
   - Upload APNs certificate to Firebase Console

### 7. Test Firebase Connection

Run this command to verify Firebase setup:

```bash
flutter run
```

The app should start without Firebase initialization errors.

### 8. Verify Phone Authentication

The phone authentication flow is already implemented in:
- [lib/controllers/registration_controller.dart](lib/controllers/registration_controller.dart)

Test the registration flow:
1. Run the app
2. Navigate to registration
3. Enter a phone number
4. Verify you receive the OTP

## Common Issues and Solutions

### Issue: "google-services.json not found"

**Solution**: Run `flutterfire configure` to generate the configuration files.

### Issue: "Default FirebaseApp is not initialized"

**Solution**: Ensure `Firebase.initializeApp()` is called in `main()` before `runApp()`.

### Issue: Phone Authentication not working on Android

**Solution**:
1. Add SHA-1 certificate to Firebase Console
2. Download updated `google-services.json`
3. Rebuild the app

### Issue: Firebase plugins not found

**Solution**:
```bash
flutter clean
flutter pub get
cd ios && pod install
cd .. && flutter run
```

### Issue: Gradle build fails

**Solution**: Ensure you have the latest Google Services plugin version in `android/settings.gradle.kts`.

## Security Best Practices

1. **Never commit sensitive files**:
   - Firebase private keys
   - Service account JSON files
   - Local configuration with secrets

2. **Enable App Check**: Protect your Firebase resources from abuse
   - Go to Firebase Console > Build > App Check
   - Register your app
   - Add App Check verification

3. **Set up Security Rules**: Configure Firestore/Storage security rules in Firebase Console

4. **Use Environment Variables**: For sensitive configuration, use environment variables instead of hardcoding

## Next Steps

After completing this setup:

1. Test the registration flow with phone authentication
2. Configure additional Firebase services:
   - Firestore (if you need a database)
   - Cloud Storage (for file uploads)
   - Cloud Functions (for backend logic)
   - Analytics (for tracking)
   - Crashlytics (for error reporting)

## Documentation

- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Firebase Console](https://console.firebase.google.com/)
- [Firebase Authentication Docs](https://firebase.google.com/docs/auth)
- [FlutterFire CLI](https://firebase.flutter.dev/docs/cli/)

## Support

If you encounter issues:
1. Check the [FlutterFire GitHub Issues](https://github.com/firebase/flutterfire/issues)
2. Review Firebase Console for error logs
3. Check Flutter Doctor: `flutter doctor -v`
