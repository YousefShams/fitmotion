# FitMotion

An AI fitness coach in your pocket. FitMotion uses your phone's camera and on-device pose detection to watch you exercise, count your reps, score your form, and tell you out loud how to fix it, in real time.

Built with Flutter for Android and iOS.

## Features

- **Real-time form feedback**: pose detection tracks your body while you move and spoken corrections help you fix your posture on the spot.
- **Yoga and fitness**: practice individual yoga poses and fitness exercises, including an agility game.
- **Rep counting and accuracy**: every session ends with your reps and an accuracy score.
- **Daily journey**: a suggested daily workout based on your goals and past progress.
- **Plans and challenges**: follow 4-week challenge plans, build your own, or browse plans shared by the community.
- **Progress tracking**: charts for exercise history, accuracy and weight over time, plus a coach report.
- **Leaderboards**: see how you rank against other users.
- **Reminders**: scheduled notifications to keep you on track.
- **Goals-based onboarding**: choose fat loss, muscle building or staying fit, and set a weekly goal.

## Tech stack

| Area | Tools |
| --- | --- |
| Framework | Flutter (Dart 3) |
| State management | `bloc` / `flutter_bloc` (Cubits) |
| Pose detection | Google ML Kit (`google_mlkit_pose_detection`) with `camera` |
| Backend | Firebase Auth, Cloud Firestore, Storage, Crashlytics, Analytics |
| Local storage | Hive |
| Voice and audio | `flutter_tts`, `audioplayers` |
| Charts and UI | Syncfusion charts and gauges, Lottie, `percent_indicator` |

## Project structure

```
lib/
├── data/          # Exercise/plan data, local (Hive) and remote (Firebase) APIs
├── model/         # Data models (plans, exercises, angles, landmarks, users)
├── repository/    # Business logic: pose calculators, auth, coaches, notifications
├── view/          # Screens and their widgets
├── view_model/    # Cubits and states for each screen
└── shared/        # Reusable components, constants, enums, routes, styles
```

## Getting started

**Prerequisites**

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `>=3.0.0 <4.0.0`)
- Android Studio or Xcode, depending on your target platform
- A physical device is recommended, since camera-based pose detection works best on real hardware

**Run it**

```bash
git clone https://github.com/YousefShams/fitmotion.git
cd fitmotion
flutter pub get
flutter run
```

**Firebase**

The app relies on Firebase. To run it against your own project, create a Firebase project and replace the config files:

- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`
- `lib/firebase_options.dart` (generate with `flutterfire configure`)

## Version

`1.0.0+6`
