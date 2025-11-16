# App Icon Setup

The app logo (`quickcart.jpg`) has been integrated throughout the app UI. To set it as the Android app icon, run:

## Generate App Icons

```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

This will automatically generate all required icon sizes for Android from `quickcart.jpg`.

## What's Been Done

✅ Logo added to:
- Welcome screen (first slide)
- Login screen
- Signup screen  
- Home screen (app bar)

✅ Logo widget created (`lib/widgets/app_logo.dart`)
- Reusable component
- Customizable size
- Optional text display

✅ Icon generation configured (`flutter_launcher_icons.yaml`)
- Android icons will be generated from `quickcart.jpg`
- Adaptive icon background color: #6366F1 (indigo)

## After Generating Icons

After running the icon generation command, rebuild your app:

```bash
flutter clean
flutter pub get
flutter build apk --release
```

The app icon will now appear on the device home screen!

