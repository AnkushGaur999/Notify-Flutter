# Notify

## How to Implement Local Notifications

Here are the steps to implement local notifications in your Flutter application.

### 1. Add Dependency

Add the `flutter_local_notifications` dependency to your `pubspec.yaml` file:

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_local_notifications: ^19.5.0 # Check for the latest version
```

### 2. Create a Notification Service

Create a file at `lib/notification_service.dart`. This class will be a singleton to manage all notification-related logic. It should handle initializing the plugin, requesting permissions, and showing notifications.

You can use the `notification_service.dart` file included in this project as a complete example.

### 3. Initialize and Use the Service

**Initialize the service:**

In your `lib/main.dart` file, you need to initialize your `NotificationService` before the app runs.

```dart
void main() async {
  // Ensure that plugin services are initialized
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize the notification service.
  await NotificationService.INSTANCE.initPlugin();
  runApp(const MyApp());
}
```

**Show a notification:**

To show a notification, call the `showNotification` method from your service. For example, to show a notification when a button is pressed:

```dart
ElevatedButton(
  onPressed: () {
    NotificationService.INSTANCE.showNotification(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      "Test Title",
      "This is a test notification.",
    );
  },
  child: Text("Send Notification"),
)
```

### 4. Android Configuration

Add the following permission to your `android/app/src/main/AndroidManifest.xml` file, inside the `<manifest>` tag:

```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
```

### 5. iOS Configuration

For iOS, you need to request permission in your `ios/Runner/AppDelegate.swift`. Ensure the following code is present to handle foreground notifications.

```swift
import UIKit
import Flutter

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    }
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```
